import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';

import 'weather_snapshot.dart';

typedef WeatherCoordinates = ({double latitude, double longitude});
typedef LocationResolver = Future<WeatherCoordinates?> Function();

/// Live weather from Open-Meteo (no API key needed).
///
/// Prefers the device's current GPS coordinates via [Geolocator], and falls
/// back to the user's profile city when location permission is denied or the
/// device location is unavailable. Results are cached for [cacheTtl] so the
/// screens can share one request. Every failure returns null: the UI shows an
/// honest "weather unavailable" state instead of invented numbers.
class WeatherRepository {
  WeatherRepository({
    this.cacheTtl = const Duration(minutes: 15),
    HttpClient Function()? clientFactory,
    LocationResolver? locationResolver,
  })  : _clientFactory = clientFactory ?? HttpClient.new,
        _locationResolver = locationResolver ?? _defaultLocationResolver;

  final Duration cacheTtl;
  final HttpClient Function() _clientFactory;
  final LocationResolver _locationResolver;

  final Map<String, _CachedWeather> _cache = {};

  Future<WeatherSnapshot?> fetchForCurrentLocation({
    String fallbackCity = '',
  }) async {
    final coords = await _locationResolver();
    if (coords != null) {
      final snapshot = await fetchForCoordinates(
        coords.latitude,
        coords.longitude,
      );
      if (snapshot != null) return snapshot;
    }
    return fetchForCity(fallbackCity);
  }

  Future<WeatherSnapshot?> fetchForCoordinates(
    double latitude,
    double longitude,
  ) async {
    final key =
        'coords:${latitude.toStringAsFixed(2)},${longitude.toStringAsFixed(2)}';
    final cached = _cached(key);
    if (cached != null) return cached;

    try {
      final label = await _reverseGeocode(latitude, longitude);
      return await _fetchForecast(
        latitude: latitude,
        longitude: longitude,
        placeName: label,
        cacheKey: key,
      );
    } catch (_) {
      return null;
    }
  }

  Future<WeatherSnapshot?> fetchForCity(String city) async {
    final place = city.trim();
    if (place.isEmpty) return null;

    final key = place.toLowerCase();
    final cached = _cached(key);
    if (cached != null) return cached;

    try {
      var results = await _geocode(place);
      // "City, Country" sometimes misses; the city alone usually hits.
      if (results.isEmpty && place.contains(',')) {
        results = await _geocode(place.split(',').first.trim());
      }
      if (results.isEmpty) return null;
      final first = results.first as Map<String, dynamic>;
      final latitude = (first['latitude'] as num?)?.toDouble();
      final longitude = (first['longitude'] as num?)?.toDouble();
      if (latitude == null || longitude == null) return null;

      final label = _placeLabel(first, place);
      return await _fetchForecast(
        latitude: latitude,
        longitude: longitude,
        placeName: label,
        cacheKey: key,
      );
    } catch (_) {
      return null;
    }
  }

  WeatherSnapshot? _cached(String key) {
    final cached = _cache[key];
    if (cached != null &&
        DateTime.now().difference(cached.fetchedAt) < cacheTtl) {
      return cached.snapshot;
    }
    return null;
  }

  Future<WeatherSnapshot?> _fetchForecast({
    required double latitude,
    required double longitude,
    required String placeName,
    required String cacheKey,
  }) async {
    final forecast = await _getJson(
      Uri.https('api.open-meteo.com', '/v1/forecast', {
        'latitude': latitude.toString(),
        'longitude': longitude.toString(),
        'current':
            'temperature_2m,apparent_temperature,relative_humidity_2m,'
                'weather_code,wind_speed_10m,is_day',
        'hourly': 'precipitation_probability',
        'forecast_days': '1',
        'timezone': 'auto',
      }),
    );
    final current = forecast?['current'];
    if (current is! Map<String, dynamic>) return null;

    final snapshot = WeatherSnapshot(
      placeName: placeName,
      temperatureC: (current['temperature_2m'] as num?)?.toDouble() ?? 0,
      feelsLikeC: (current['apparent_temperature'] as num?)?.toDouble() ?? 0,
      weatherCode: (current['weather_code'] as num?)?.toInt() ?? 0,
      humidityPercent: (current['relative_humidity_2m'] as num?)?.toInt() ?? 0,
      windKph: (current['wind_speed_10m'] as num?)?.toDouble() ?? 0,
      rainChancePercent: forecast == null ? 0 : _rainChance(forecast),
      isDay: ((current['is_day'] as num?)?.toInt() ?? 1) == 1,
      fetchedAt: DateTime.now(),
    );

    _cache[cacheKey] = _CachedWeather(snapshot, snapshot.fetchedAt);
    return snapshot;
  }

  Future<String> _reverseGeocode(double latitude, double longitude) async {
    try {
      final geo = await _getJson(
        Uri.https('api.bigdatacloud.net', '/data/reverse-geocode-client', {
          'latitude': latitude.toString(),
          'longitude': longitude.toString(),
          'localityLanguage': 'en',
        }),
      );
      if (geo == null) return 'Current Location';
      final city = ((geo['city'] as String?)?.trim().isNotEmpty == true
              ? geo['city'] as String
              : (geo['locality'] as String?)?.trim().isNotEmpty == true
                  ? geo['locality'] as String
                  : (geo['principalSubdivision'] as String?) ?? '')
          .trim();
      final country = ((geo['countryName'] as String?) ?? '').trim();
      if (city.isNotEmpty && country.isNotEmpty) return '$city, $country';
      if (city.isNotEmpty) return city;
      if (country.isNotEmpty) return country;
    } catch (_) {}
    return 'Current Location';
  }

  static Future<WeatherCoordinates?> _defaultLocationResolver() async {
    if (!kIsWeb && Platform.environment.containsKey('FLUTTER_TEST')) {
      return null;
    }
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) return null;

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return null;
      }

      try {
        final position = await Geolocator.getCurrentPosition(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.low,
            timeLimit: Duration(seconds: 10),
          ),
        );
        return (latitude: position.latitude, longitude: position.longitude);
      } catch (_) {
        final lastKnown = await Geolocator.getLastKnownPosition();
        if (lastKnown != null) {
          return (latitude: lastKnown.latitude, longitude: lastKnown.longitude);
        }
        return null;
      }
    } catch (_) {
      return null;
    }
  }

  void clearCache() => _cache.clear();

  Future<List<dynamic>> _geocode(String place) async {
    final geo = await _getJson(
      Uri.https('geocoding-api.open-meteo.com', '/v1/search', {
        'name': place,
        'count': '1',
        'language': 'en',
        'format': 'json',
      }),
    );
    final results = geo?['results'];
    return results is List ? results : const [];
  }

  String _placeLabel(Map<String, dynamic> place, String fallback) {
    final name = (place['name'] as String?)?.trim();
    final country = (place['country'] as String?)?.trim();
    if (name == null || name.isEmpty) return fallback;
    if (country == null || country.isEmpty) return name;
    return '$name, $country';
  }

  int _rainChance(Map<String, dynamic> forecast) {
    final hourly = forecast['hourly'];
    if (hourly is! Map<String, dynamic>) return 0;
    final values = hourly['precipitation_probability'];
    if (values is! List) return 0;
    var max = 0;
    for (final value in values.take(12)) {
      if (value is num && value.toInt() > max) max = value.toInt();
    }
    return max;
  }

  Future<Map<String, dynamic>?> _getJson(Uri uri) async {
    final client = _clientFactory();
    client.connectionTimeout = const Duration(seconds: 8);
    try {
      final request = await client.getUrl(uri);
      final response = await request.close().timeout(const Duration(seconds: 12));
      if (response.statusCode != HttpStatus.ok) return null;
      final body = await response.transform(utf8.decoder).join();
      final decoded = jsonDecode(body);
      return decoded is Map<String, dynamic> ? decoded : null;
    } finally {
      client.close(force: true);
    }
  }
}

class _CachedWeather {
  const _CachedWeather(this.snapshot, this.fetchedAt);
  final WeatherSnapshot snapshot;
  final DateTime fetchedAt;
}
