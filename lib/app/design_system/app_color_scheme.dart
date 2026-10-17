import 'package:flutter/material.dart';

@immutable
class AppColorScheme extends ThemeExtension<AppColorScheme> {
  const AppColorScheme({
    required this.backgroundPage,
    required this.backgroundCard,
    required this.textPrimary,
    required this.textSecondary,
    required this.interactivePrimary,
    required this.onInteractivePrimary,
    required this.statusSuccessBg,
  });

  final Color backgroundPage;
  final Color backgroundCard;
  final Color textPrimary;
  final Color textSecondary;
  final Color interactivePrimary;
  final Color onInteractivePrimary;
  final Color statusSuccessBg;

  static const AppColorScheme light = .new(
    backgroundPage: Color.fromARGB(255, 229, 229, 229),
    backgroundCard: Color.fromARGB(255, 197, 197, 197),
    textPrimary: Color.fromARGB(255, 37, 37, 37),
    textSecondary: Color.fromARGB(255, 81, 81, 81),
    interactivePrimary: Color.fromARGB(255, 113, 42, 238),
    onInteractivePrimary: Color.fromARGB(255, 231, 231, 231),
    statusSuccessBg: Color.fromARGB(255, 34, 165, 14),
  );

  static const AppColorScheme dark = .new(
    backgroundPage: Color.fromARGB(255, 45, 45, 45),
    backgroundCard: Color.fromARGB(255, 78, 78, 78),
    textPrimary: Color.fromARGB(255, 239, 239, 239),
    textSecondary: Color.fromARGB(255, 195, 195, 195),
    interactivePrimary: Color.fromARGB(255, 181, 99, 236),
    onInteractivePrimary: Color.fromARGB(255, 60, 60, 60),
    statusSuccessBg: Color.fromARGB(255, 114, 227, 97),
  );

  @override
  ThemeExtension<AppColorScheme> copyWith({
    Color? backgroundPage,
    Color? backgroundCard,
    Color? textPrimary,
    Color? textSecondary,
    Color? interactivePrimary,
    Color? onInteractivePrimary,
    Color? statusSuccessBg,
  }) {
    return AppColorScheme(
      backgroundPage: backgroundPage ?? this.backgroundPage,
      backgroundCard: backgroundCard ?? this.backgroundCard,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      interactivePrimary: interactivePrimary ?? this.interactivePrimary,
      onInteractivePrimary: onInteractivePrimary ?? this.onInteractivePrimary,
      statusSuccessBg: statusSuccessBg ?? this.statusSuccessBg,
    );
  }

  @override
  AppColorScheme lerp(covariant AppColorScheme? other, double t) {
    if (other == null) return this;

    return AppColorScheme(
      backgroundPage: Color.lerp(backgroundPage, other.backgroundPage, t)!,
      backgroundCard: Color.lerp(backgroundCard, other.backgroundCard, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      interactivePrimary: Color.lerp(
        interactivePrimary,
        other.interactivePrimary,
        t,
      )!,
      onInteractivePrimary: Color.lerp(
        onInteractivePrimary,
        other.onInteractivePrimary,
        t,
      )!,
      statusSuccessBg: Color.lerp(statusSuccessBg, other.statusSuccessBg, t)!,
    );
  }
}

extension AppSchemeContext on BuildContext {
  AppColorScheme get colors {
    final ThemeData theme = Theme.of(this);

    return theme.extension<AppColorScheme>() ??
        switch (theme.brightness) {
          .light => AppColorScheme.light,
          .dark => AppColorScheme.dark,
        };
  }
}
