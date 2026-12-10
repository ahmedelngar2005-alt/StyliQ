import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:styliq/features/weather/cubit/weather_cubit.dart';
import 'package:styliq/features/weather/data/weather_repository.dart';

class _FakeHttpResponse extends Stream<List<int>> implements HttpClientResponse {
  _FakeHttpResponse(this._body, {this.statusCode = HttpStatus.ok});

  final String _body;
  @override
  final int statusCode;

  @override
  StreamSubscription<List<int>> listen(
    void Function(List<int> event)? onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) {
    return Stream<List<int>>.value(utf8.encode(_body)).listen(
      onData,
      onError: onError,
      onDone: onDone,
      cancelOnError: cancelOnError,
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeHttpRequest implements HttpClientRequest {
  _FakeHttpRequest(this._response);

  final HttpClientResponse _response;

  @override
  Future<HttpClientResponse> close() async => _response;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeHttpClient implements HttpClient {
  _FakeHttpClient(this._handler);

  final HttpClientResponse Function(Uri uri) _handler;

  @override
  Duration? connectionTimeout;

  @override
  Future<HttpClientRequest> getUrl(Uri url) async =>
      _FakeHttpRequest(_handler(url));

  @override
  void close({bool force = false}) {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

String _forecastJson({double temp = 24.5}) => jsonEncode({
      'current': {
        'temperature_2m': temp,
        'apparent_temperature': temp - 1,
        'relative_humidity_2m': 55,
        'weather_code': 0,
        'wind_speed_10m': 12.0,
        'is_day': 1,
      },
      'hourly': {
        'precipitation_probability': [10, 20, 5],
      },
    });

void main() {
  group('WeatherRepository & WeatherCubit device location', () {
    test('uses device coordinates when location resolves', () async {
      final requestedUris = <Uri>[];
      final repo = WeatherRepository(
        locationResolver: () async => (latitude: 30.04, longitude: 31.24),
        clientFactory: () => _FakeHttpClient((uri) {
          requestedUris.add(uri);
          if (uri.host == 'api.bigdatacloud.net') {
            return _FakeHttpResponse(jsonEncode({
              'city': 'Cairo',
              'countryName': 'Egypt',
            }));
          }
          if (uri.host == 'api.open-meteo.com') {
            return _FakeHttpResponse(_forecastJson(temp: 27.0));
          }
          return _FakeHttpResponse('{}', statusCode: HttpStatus.notFound);
        }),
      );

      final cubit = WeatherCubit(repo);
      await cubit.load('Paris, France');

      expect(cubit.state.status, WeatherStatus.ready);
      expect(cubit.state.snapshot?.placeName, 'Cairo, Egypt');
      expect(cubit.state.snapshot?.temperatureC, 27.0);
      expect(
        requestedUris.any(
          (u) =>
              u.host == 'api.open-meteo.com' &&
              u.queryParameters['latitude'] == '30.04' &&
              u.queryParameters['longitude'] == '31.24',
        ),
        isTrue,
      );
      expect(
        requestedUris.any((u) => u.host == 'geocoding-api.open-meteo.com'),
        isFalse,
      );
      await cubit.close();
    });

    test('falls back to profile city when location permission is denied or unavailable',
        () async {
      final repo = WeatherRepository(
        locationResolver: () async => null,
        clientFactory: () => _FakeHttpClient((uri) {
          if (uri.host == 'geocoding-api.open-meteo.com') {
            return _FakeHttpResponse(jsonEncode({
              'results': [
                {
                  'name': 'Alexandria',
                  'country': 'Egypt',
                  'latitude': 31.2,
                  'longitude': 29.9,
                },
              ],
            }));
          }
          if (uri.host == 'api.open-meteo.com') {
            return _FakeHttpResponse(_forecastJson(temp: 21.0));
          }
          return _FakeHttpResponse('{}', statusCode: HttpStatus.notFound);
        }),
      );

      final cubit = WeatherCubit(repo);
      await cubit.load('Alexandria, Egypt');

      expect(cubit.state.status, WeatherStatus.ready);
      expect(cubit.state.snapshot?.placeName, 'Alexandria, Egypt');
      expect(cubit.state.snapshot?.temperatureC, 21.0);
      await cubit.close();
    });

    test('emits unavailable without error when both location and fallback city are missing',
        () async {
      final repo = WeatherRepository(
        locationResolver: () async => null,
      );
      final cubit = WeatherCubit(repo);
      await cubit.load('');

      expect(cubit.state.status, WeatherStatus.unavailable);
      expect(cubit.state.snapshot, isNull);
      await cubit.close();
    });
  });
}
