import 'package:ai_app/app/design_system/app_color_scheme.dart';
import 'package:ai_app/app/design_system/app_spacing.dart';
import 'package:flutter/material.dart';

abstract final class AppTheme {
  static ThemeData get light => _build(.light, AppColorScheme.light);
  static ThemeData get dark => _build(.dark, AppColorScheme.dark);

  static ThemeData _build(Brightness brightness, AppColorScheme scheme) {
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      fontFamily: 'Intel',
      extensions: [scheme],
      scaffoldBackgroundColor: scheme.backgroundPage,
      canvasColor: scheme.backgroundPage,
      cardColor: scheme.backgroundCard,
      dialogTheme: .new(backgroundColor: scheme.backgroundPage),
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.backgroundCard,
        systemOverlayStyle: .new(
          statusBarBrightness: brightness,
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: brightness == .dark ? .light : .dark,
        ),
      ),
      textTheme: _textTheme(scheme.textPrimary),
      floatingActionButtonTheme: .new(
        backgroundColor: scheme.interactivePrimary,
        foregroundColor: scheme.onInteractivePrimary,
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: .circular(AppSpacing.md),
          borderSide: BorderSide(color: scheme.backgroundCard),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: .circular(AppSpacing.md),
          borderSide: BorderSide(color: scheme.interactivePrimary),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: .circular(AppSpacing.md),
          borderSide: BorderSide(color: scheme.backgroundCard),
        ),
        outlineBorder: BorderSide(color: scheme.backgroundCard),
        filled: true,
        fillColor: scheme.backgroundPage,
      ),
    );
  }

  static TextTheme _textTheme(Color color) {
    final style = TextStyle(color: color);

    return TextTheme(
      displayLarge: style,
      displayMedium: style,
      displaySmall: style,
      headlineLarge: style,
      headlineMedium: style,
      headlineSmall: style,
      titleLarge: style,
      titleMedium: style,
      titleSmall: style,
      bodyLarge: style,
      bodyMedium: style,
      bodySmall: style,
      labelLarge: style,
      labelMedium: style,
      labelSmall: style,
    );
  }
}
