import 'package:flutter/material.dart';

/// Raw color palette. Widgets should not use these directly; read the
/// semantic tokens from `AppColorScheme` via `context.colors` instead.
abstract final class AppColors {
  static const white = Color(0xFFFFFFFF);
  static const black = Color(0xFF000000);

  // Primary: deep plum purple.
  static const purple50 = Color(0xFFF6F3FB);
  static const purple100 = Color(0xFFECE5F7);
  static const purple200 = Color(0xFFD9CBEF);
  static const purple300 = Color(0xFFBEA6E2);
  static const purple400 = Color(0xFF9E7BD0);
  static const purple500 = Color(0xFF7E55BA);
  static const purple600 = Color(0xFF663D9E);
  static const purple700 = Color(0xFF532F82);
  static const purple800 = Color(0xFF42266A);
  static const purple900 = Color(0xFF321C52);
  static const purple950 = Color(0xFF1E1033);

  // Neutrals, slightly tinted towards the primary hue.
  static const neutral50 = Color(0xFFFAF9FC);
  static const neutral100 = Color(0xFFF3F1F7);
  static const neutral200 = Color(0xFFE6E3EC);
  static const neutral300 = Color(0xFFD2CEDB);
  static const neutral400 = Color(0xFFA9A3B6);
  static const neutral500 = Color(0xFF7E788C);
  static const neutral600 = Color(0xFF5E596B);
  static const neutral700 = Color(0xFF46424F);
  static const neutral800 = Color(0xFF2E2B35);
  static const neutral850 = Color(0xFF24212A);
  static const neutral900 = Color(0xFF1A1820);
  static const neutral950 = Color(0xFF121016);

  // Success.
  static const green50 = Color(0xFFEEF8F2);
  static const green400 = Color(0xFF4CC283);
  static const green700 = Color(0xFF186B43);
  static const green950 = Color(0xFF0A2418);

  // Warning.
  static const amber50 = Color(0xFFFFF8EB);
  static const amber400 = Color(0xFFF5B847);
  static const amber700 = Color(0xFF8F5A0A);
  static const amber950 = Color(0xFF2E1D05);

  // Error.
  static const red50 = Color(0xFFFEF2F2);
  static const red400 = Color(0xFFF07A7A);
  static const red700 = Color(0xFFA12B2B);
  static const red950 = Color(0xFF350F0F);

  // Info.
  static const blue50 = Color(0xFFEFF5FF);
  static const blue400 = Color(0xFF6A9EF5);
  static const blue700 = Color(0xFF244DA8);
  static const blue950 = Color(0xFF0D1B3A);

  // Accents (categories, tags)
  static const orange400 = Color(0xFFF2924A);
  static const pink400 = Color(0xFFE87AAE);
  static const teal400 = Color(0xFF4DB8AC);

  // Scrims.
  static const scrimLight = Color(0x66121016);
  static const scrimDark = Color(0xB3000000);
}
