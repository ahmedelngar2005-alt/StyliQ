import 'package:flutter/material.dart';

/// Design tokens sampled from the StyliQ Figma captures.
class AppColors {
  AppColors._();

  static const Color ivory = Color(0xFFF8F7F0);      // app background
  static const Color cream = Color(0xFFF7EFE6);      // cards / warm surfaces
  static const Color creamDeep = Color(0xFFF1E9E0);  // inset surfaces
  static const Color border = Color(0xFFE9E1D7);     // hairlines, field borders
  static const Color ink = Color(0xFF000000);        // CTAs, headings
  static const Color inkSoft = Color(0xFF1C1B18);    // rich near-black
  static const Color body = Color(0xFF55534D);       // body text
  static const Color hint = Color(0xFFA0A098);       // placeholders
  static const Color grayText = Color(0xFF707070);   // secondary text
  static const Color camel = Color(0xFFD5BD9D);      // camel accent
  static const Color camelLight = Color(0xFFFBDCAF); // light camel fills (guest CTA, chips)
  static const Color bronze = Color(0xFF715939);     // accent text on light fills
  static const Color white = Color(0xFFFFFFFF);
  static const Color error = Color(0xFFB3261E);
}
