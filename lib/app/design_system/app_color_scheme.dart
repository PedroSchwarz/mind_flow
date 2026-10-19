import 'package:flutter/material.dart';
import 'package:mindflow/app/design_system/app_colors.dart';

@immutable
class AppColorScheme extends ThemeExtension<AppColorScheme> {
  const AppColorScheme({
    required this.backgroundPage,
    required this.backgroundCard,
    required this.backgroundElevated,
    required this.backgroundMuted,
    required this.backgroundInverse,
    required this.borderSubtle,
    required this.borderDefault,
    required this.borderStrong,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.textDisabled,
    required this.textInverse,
    required this.textBrand,
    required this.interactivePrimary,
    required this.interactivePrimaryHover,
    required this.interactivePrimaryPressed,
    required this.onInteractivePrimary,
    required this.interactiveSecondary,
    required this.onInteractiveSecondary,
    required this.interactiveDisabled,
    required this.onInteractiveDisabled,
    required this.statusSuccess,
    required this.statusSuccessBg,
    required this.statusWarning,
    required this.statusWarningBg,
    required this.statusError,
    required this.statusErrorBg,
    required this.statusInfo,
    required this.statusInfoBg,
    required this.overlay,
  });

  // Surfaces
  final Color backgroundPage;
  final Color backgroundCard;
  final Color backgroundElevated;
  final Color backgroundMuted;
  final Color backgroundInverse;

  // Borders and dividers
  final Color borderSubtle;
  final Color borderDefault;
  final Color borderStrong;

  // Text and icons
  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;
  final Color textDisabled;
  final Color textInverse;
  final Color textBrand;

  // Interactive elements
  final Color interactivePrimary;
  final Color interactivePrimaryHover;
  final Color interactivePrimaryPressed;
  final Color onInteractivePrimary;
  final Color interactiveSecondary;
  final Color onInteractiveSecondary;
  final Color interactiveDisabled;
  final Color onInteractiveDisabled;

  // Status: foreground (text/icons) and tinted background pairs
  final Color statusSuccess;
  final Color statusSuccessBg;
  final Color statusWarning;
  final Color statusWarningBg;
  final Color statusError;
  final Color statusErrorBg;
  final Color statusInfo;
  final Color statusInfoBg;

  // Scrim behind modals and sheets
  final Color overlay;

  static const AppColorScheme light = .new(
    backgroundPage: AppColors.neutral50,
    backgroundCard: AppColors.white,
    backgroundElevated: AppColors.white,
    backgroundMuted: AppColors.neutral100,
    backgroundInverse: AppColors.neutral900,
    borderSubtle: AppColors.neutral200,
    borderDefault: AppColors.neutral300,
    borderStrong: AppColors.neutral400,
    textPrimary: AppColors.neutral900,
    textSecondary: AppColors.neutral600,
    textTertiary: AppColors.neutral500,
    textDisabled: AppColors.neutral400,
    textInverse: AppColors.neutral50,
    textBrand: AppColors.purple700,
    interactivePrimary: AppColors.purple800,
    interactivePrimaryHover: AppColors.purple700,
    interactivePrimaryPressed: AppColors.purple900,
    onInteractivePrimary: AppColors.white,
    interactiveSecondary: AppColors.purple100,
    onInteractiveSecondary: AppColors.purple800,
    interactiveDisabled: AppColors.neutral200,
    onInteractiveDisabled: AppColors.neutral400,
    statusSuccess: AppColors.green700,
    statusSuccessBg: AppColors.green50,
    statusWarning: AppColors.amber700,
    statusWarningBg: AppColors.amber50,
    statusError: AppColors.red700,
    statusErrorBg: AppColors.red50,
    statusInfo: AppColors.blue700,
    statusInfoBg: AppColors.blue50,
    overlay: AppColors.scrimLight,
  );

  static const AppColorScheme dark = .new(
    backgroundPage: AppColors.neutral950,
    backgroundCard: AppColors.neutral900,
    backgroundElevated: AppColors.neutral850,
    backgroundMuted: AppColors.neutral800,
    backgroundInverse: AppColors.neutral100,
    borderSubtle: AppColors.neutral800,
    borderDefault: AppColors.neutral700,
    borderStrong: AppColors.neutral600,
    textPrimary: AppColors.neutral100,
    textSecondary: AppColors.neutral400,
    textTertiary: AppColors.neutral500,
    textDisabled: AppColors.neutral600,
    textInverse: AppColors.neutral900,
    textBrand: AppColors.purple300,
    interactivePrimary: AppColors.purple300,
    interactivePrimaryHover: AppColors.purple200,
    interactivePrimaryPressed: AppColors.purple400,
    onInteractivePrimary: AppColors.purple950,
    interactiveSecondary: AppColors.purple900,
    onInteractiveSecondary: AppColors.purple100,
    interactiveDisabled: AppColors.neutral800,
    onInteractiveDisabled: AppColors.neutral600,
    statusSuccess: AppColors.green400,
    statusSuccessBg: AppColors.green950,
    statusWarning: AppColors.amber400,
    statusWarningBg: AppColors.amber950,
    statusError: AppColors.red400,
    statusErrorBg: AppColors.red950,
    statusInfo: AppColors.blue400,
    statusInfoBg: AppColors.blue950,
    overlay: AppColors.scrimDark,
  );

  @override
  AppColorScheme copyWith({
    Color? backgroundPage,
    Color? backgroundCard,
    Color? backgroundElevated,
    Color? backgroundMuted,
    Color? backgroundInverse,
    Color? borderSubtle,
    Color? borderDefault,
    Color? borderStrong,
    Color? textPrimary,
    Color? textSecondary,
    Color? textTertiary,
    Color? textDisabled,
    Color? textInverse,
    Color? textBrand,
    Color? interactivePrimary,
    Color? interactivePrimaryHover,
    Color? interactivePrimaryPressed,
    Color? onInteractivePrimary,
    Color? interactiveSecondary,
    Color? onInteractiveSecondary,
    Color? interactiveDisabled,
    Color? onInteractiveDisabled,
    Color? statusSuccess,
    Color? statusSuccessBg,
    Color? statusWarning,
    Color? statusWarningBg,
    Color? statusError,
    Color? statusErrorBg,
    Color? statusInfo,
    Color? statusInfoBg,
    Color? overlay,
  }) {
    return AppColorScheme(
      backgroundPage: backgroundPage ?? this.backgroundPage,
      backgroundCard: backgroundCard ?? this.backgroundCard,
      backgroundElevated: backgroundElevated ?? this.backgroundElevated,
      backgroundMuted: backgroundMuted ?? this.backgroundMuted,
      backgroundInverse: backgroundInverse ?? this.backgroundInverse,
      borderSubtle: borderSubtle ?? this.borderSubtle,
      borderDefault: borderDefault ?? this.borderDefault,
      borderStrong: borderStrong ?? this.borderStrong,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textTertiary: textTertiary ?? this.textTertiary,
      textDisabled: textDisabled ?? this.textDisabled,
      textInverse: textInverse ?? this.textInverse,
      textBrand: textBrand ?? this.textBrand,
      interactivePrimary: interactivePrimary ?? this.interactivePrimary,
      interactivePrimaryHover:
          interactivePrimaryHover ?? this.interactivePrimaryHover,
      interactivePrimaryPressed:
          interactivePrimaryPressed ?? this.interactivePrimaryPressed,
      onInteractivePrimary: onInteractivePrimary ?? this.onInteractivePrimary,
      interactiveSecondary: interactiveSecondary ?? this.interactiveSecondary,
      onInteractiveSecondary:
          onInteractiveSecondary ?? this.onInteractiveSecondary,
      interactiveDisabled: interactiveDisabled ?? this.interactiveDisabled,
      onInteractiveDisabled:
          onInteractiveDisabled ?? this.onInteractiveDisabled,
      statusSuccess: statusSuccess ?? this.statusSuccess,
      statusSuccessBg: statusSuccessBg ?? this.statusSuccessBg,
      statusWarning: statusWarning ?? this.statusWarning,
      statusWarningBg: statusWarningBg ?? this.statusWarningBg,
      statusError: statusError ?? this.statusError,
      statusErrorBg: statusErrorBg ?? this.statusErrorBg,
      statusInfo: statusInfo ?? this.statusInfo,
      statusInfoBg: statusInfoBg ?? this.statusInfoBg,
      overlay: overlay ?? this.overlay,
    );
  }

  @override
  AppColorScheme lerp(covariant AppColorScheme? other, double t) {
    if (other == null) return this;

    Color l(Color a, Color b) => Color.lerp(a, b, t)!;

    return AppColorScheme(
      backgroundPage: l(backgroundPage, other.backgroundPage),
      backgroundCard: l(backgroundCard, other.backgroundCard),
      backgroundElevated: l(backgroundElevated, other.backgroundElevated),
      backgroundMuted: l(backgroundMuted, other.backgroundMuted),
      backgroundInverse: l(backgroundInverse, other.backgroundInverse),
      borderSubtle: l(borderSubtle, other.borderSubtle),
      borderDefault: l(borderDefault, other.borderDefault),
      borderStrong: l(borderStrong, other.borderStrong),
      textPrimary: l(textPrimary, other.textPrimary),
      textSecondary: l(textSecondary, other.textSecondary),
      textTertiary: l(textTertiary, other.textTertiary),
      textDisabled: l(textDisabled, other.textDisabled),
      textInverse: l(textInverse, other.textInverse),
      textBrand: l(textBrand, other.textBrand),
      interactivePrimary: l(interactivePrimary, other.interactivePrimary),
      interactivePrimaryHover: l(
        interactivePrimaryHover,
        other.interactivePrimaryHover,
      ),
      interactivePrimaryPressed: l(
        interactivePrimaryPressed,
        other.interactivePrimaryPressed,
      ),
      onInteractivePrimary: l(onInteractivePrimary, other.onInteractivePrimary),
      interactiveSecondary: l(interactiveSecondary, other.interactiveSecondary),
      onInteractiveSecondary: l(
        onInteractiveSecondary,
        other.onInteractiveSecondary,
      ),
      interactiveDisabled: l(interactiveDisabled, other.interactiveDisabled),
      onInteractiveDisabled: l(
        onInteractiveDisabled,
        other.onInteractiveDisabled,
      ),
      statusSuccess: l(statusSuccess, other.statusSuccess),
      statusSuccessBg: l(statusSuccessBg, other.statusSuccessBg),
      statusWarning: l(statusWarning, other.statusWarning),
      statusWarningBg: l(statusWarningBg, other.statusWarningBg),
      statusError: l(statusError, other.statusError),
      statusErrorBg: l(statusErrorBg, other.statusErrorBg),
      statusInfo: l(statusInfo, other.statusInfo),
      statusInfoBg: l(statusInfoBg, other.statusInfoBg),
      overlay: l(overlay, other.overlay),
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
