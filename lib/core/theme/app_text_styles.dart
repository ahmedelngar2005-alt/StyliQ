import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static const String serif = 'PlayfairDisplay';
  static const String sans = 'Manrope';
  static const String arabic = 'Cairo';

  /// Arabic glyphs fall back to Cairo on every style.
  static const List<String> fallback = [arabic];

  static const TextStyle displayLarge = TextStyle(
    fontFamily: serif, fontWeight: FontWeight.w600,
    fontSize: 34, height: 1.15, color: AppColors.ink, fontFamilyFallback: fallback,
  );
  static const TextStyle displayMedium = TextStyle(
    fontFamily: serif, fontWeight: FontWeight.w600,
    fontSize: 28, height: 1.2, color: AppColors.ink, fontFamilyFallback: fallback,
  );
  static const TextStyle headlineSerif = TextStyle(
    fontFamily: serif, fontWeight: FontWeight.w600,
    fontSize: 22, height: 1.25, color: AppColors.ink, fontFamilyFallback: fallback,
  );
  static const TextStyle wordmark = TextStyle(
    fontFamily: serif, fontWeight: FontWeight.w700,
    fontSize: 20, letterSpacing: 3.5, color: AppColors.ink, fontFamilyFallback: fallback,
  );
  static const TextStyle body = TextStyle(
    fontFamily: sans, fontWeight: FontWeight.w400,
    fontSize: 14, height: 1.5, color: AppColors.body, fontFamilyFallback: fallback,
  );
  static const TextStyle bodyStrong = TextStyle(
    fontFamily: sans, fontWeight: FontWeight.w600,
    fontSize: 14, height: 1.4, color: AppColors.ink, fontFamilyFallback: fallback,
  );
  static const TextStyle label = TextStyle(
    fontFamily: sans, fontWeight: FontWeight.w600,
    fontSize: 13, color: AppColors.ink, fontFamilyFallback: fallback,
  );
  static const TextStyle caps = TextStyle(
    fontFamily: sans, fontWeight: FontWeight.w700,
    fontSize: 11, letterSpacing: 1.6, color: AppColors.bronze, fontFamilyFallback: fallback,
  );
  static const TextStyle button = TextStyle(
    fontFamily: sans, fontWeight: FontWeight.w600,
    fontSize: 15, letterSpacing: 0.2, color: AppColors.white, fontFamilyFallback: fallback,
  );
  static const TextStyle link = TextStyle(
    fontFamily: sans, fontWeight: FontWeight.w700,
    fontSize: 14, color: AppColors.ink,
    decoration: TextDecoration.underline, fontFamilyFallback: fallback,
  );
}
