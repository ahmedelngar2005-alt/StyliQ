import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_text_styles.dart';

class AppTheme {
  AppTheme._();

  /// Returns the ThemeData for a given theme index (matches ThemeGalleryScreen order).
  static ThemeData forIndex(int index) {
    switch (index) {
      case 1:
        return _pink;
      case 2:
        return _tinted(
          bg: const Color(0xFFEFF3EA),
          mid: const Color(0xFFA9BD9F),
          fg: const Color(0xFF3C4A36),
        );
      case 3:
        return _tinted(
          bg: const Color(0xFFF1EEF8),
          mid: const Color(0xFFC9BFE3),
          fg: const Color(0xFF4E4664),
        );
      case 4:
        return _tinted(
          bg: const Color(0xFFF9EFEA),
          mid: const Color(0xFFDDB0A4),
          fg: const Color(0xFF6B463E),
        );
      case 5:
        return _tinted(
          bg: const Color(0xFFEBF2F6),
          mid: const Color(0xFFA8C4D8),
          fg: const Color(0xFF2E4456),
        );
      case 7:
        return _tinted(
          bg: const Color(0xFFFFFFFF),
          mid: const Color(0xFFE4E2DC),
          fg: const Color(0xFF232323),
        );
      default:
        return light;
    }
  }

  static ThemeData _tinted({
    required Color bg,
    required Color mid,
    required Color fg,
  }) {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: bg,
      colorScheme: ColorScheme.fromSeed(
        seedColor: fg,
        brightness: Brightness.light,
        surface: bg,
        primary: fg,
        secondary: mid,
      ),
      cardColor: Colors.white,
      dividerColor: mid,
      textTheme: TextTheme(
        displayLarge: AppTextStyles.displayLarge.copyWith(color: fg),
        displayMedium: AppTextStyles.displayMedium.copyWith(color: fg),
        headlineSmall: AppTextStyles.headlineSerif.copyWith(color: fg),
        bodyMedium: AppTextStyles.body.copyWith(color: fg),
        bodyLarge: AppTextStyles.bodyStrong.copyWith(color: fg),
        labelLarge: AppTextStyles.label.copyWith(color: fg),
      ),
      splashFactory: InkSparkle.splashFactory,
    );
  }

  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.ivory,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.ink,
        brightness: Brightness.light,
        surface: AppColors.ivory,
        primary: AppColors.ink,
        secondary: AppColors.camel,
      ),
      textTheme: const TextTheme(
        displayLarge: AppTextStyles.displayLarge,
        displayMedium: AppTextStyles.displayMedium,
        headlineSmall: AppTextStyles.headlineSerif,
        bodyMedium: AppTextStyles.body,
        bodyLarge: AppTextStyles.bodyStrong,
        labelLarge: AppTextStyles.label,
      ),
      splashFactory: InkSparkle.splashFactory,
    );
  }

  static const _pinkBg   = Color(0xFFFCEAF1);
  static const _pinkMid  = Color(0xFFF8C8DC);
  static const _pinkFg   = Color(0xFF684653);
  static const _pinkAccent = Color(0xFFE88EAE);

  static ThemeData get _pink {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: _pinkBg,
      colorScheme: ColorScheme.fromSeed(
        seedColor: _pinkFg,
        brightness: Brightness.light,
        surface: _pinkBg,
        primary: _pinkFg,
        secondary: _pinkMid,
      ),
      cardColor: Colors.white,
      dividerColor: _pinkMid,
      textTheme: TextTheme(
        displayLarge: AppTextStyles.displayLarge.copyWith(color: _pinkFg),
        displayMedium: AppTextStyles.displayMedium.copyWith(color: _pinkFg),
        headlineSmall: AppTextStyles.headlineSerif.copyWith(color: _pinkFg),
        bodyMedium: AppTextStyles.body.copyWith(color: _pinkFg),
        bodyLarge: AppTextStyles.bodyStrong.copyWith(color: _pinkFg),
        labelLarge: AppTextStyles.label.copyWith(color: _pinkFg),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStatePropertyAll(_pinkFg),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStatePropertyAll(_pinkFg),
        trackColor: WidgetStatePropertyAll(_pinkAccent),
      ),
      splashFactory: InkSparkle.splashFactory,
    );
  }
}
