import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mindflow/app/design_system/app_color_scheme.dart';
import 'package:mindflow/app/design_system/app_colors.dart';
import 'package:mindflow/app/design_system/app_spacing.dart';

abstract final class AppTheme {
  static ThemeData get light => _build(.light, AppColorScheme.light);
  static ThemeData get dark => _build(.dark, AppColorScheme.dark);

  static const _buttonTextStyle = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.1,
  );

  static ThemeData _build(Brightness brightness, AppColorScheme scheme) {
    final ColorScheme colorScheme = _colorScheme(brightness, scheme);
    final buttonShape = RoundedRectangleBorder(
      borderRadius: .circular(AppSpacing.lg),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      fontFamily: 'Inter',
      extensions: [scheme],
      scaffoldBackgroundColor: scheme.backgroundPage,
      canvasColor: scheme.backgroundPage,
      cardColor: scheme.backgroundCard,
      dividerColor: scheme.borderSubtle,
      disabledColor: scheme.textDisabled,
      textTheme: _textTheme(scheme.textPrimary),
      iconTheme: IconThemeData(color: scheme.textPrimary, size: 24),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: scheme.interactivePrimary,
        selectionColor: scheme.interactivePrimary.withValues(alpha: 0.25),
        selectionHandleColor: scheme.interactivePrimary,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.backgroundPage,
        foregroundColor: scheme.textPrimary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontFamily: 'Inter',
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: scheme.textPrimary,
        ),
        iconTheme: IconThemeData(color: scheme.textPrimary),
        actionsIconTheme: IconThemeData(color: scheme.textSecondary),
        systemOverlayStyle: .new(
          statusBarBrightness: brightness,
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: brightness == .dark ? .light : .dark,
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: scheme.interactivePrimary,
        foregroundColor: scheme.onInteractivePrimary,
        hoverColor: scheme.interactivePrimaryHover,
        splashColor: scheme.interactivePrimaryPressed,
        elevation: 2,
        focusElevation: 2,
        hoverElevation: 4,
        highlightElevation: 1,
        shape: RoundedRectangleBorder(borderRadius: .circular(AppSpacing.xl)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: _filledButtonStyle(scheme, buttonShape),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: _filledButtonStyle(scheme, buttonShape),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: _baseButtonStyle(buttonShape).copyWith(
          backgroundColor: const WidgetStatePropertyAll(Colors.transparent),
          foregroundColor: _states(
            base: scheme.textBrand,
            disabled: scheme.textDisabled,
          ),
          overlayColor: _tintOverlay(scheme.interactivePrimary),
          side: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return BorderSide(color: scheme.borderSubtle);
            }
            if (states.contains(WidgetState.pressed) ||
                states.contains(WidgetState.focused)) {
              return BorderSide(color: scheme.interactivePrimary);
            }
            return BorderSide(color: scheme.borderDefault);
          }),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: _baseButtonStyle(buttonShape).copyWith(
          foregroundColor: _states(
            base: scheme.textBrand,
            disabled: scheme.textDisabled,
          ),
          overlayColor: _tintOverlay(scheme.interactivePrimary),
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          ),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: ButtonStyle(
          foregroundColor: _states(
            base: scheme.textPrimary,
            disabled: scheme.textDisabled,
          ),
          overlayColor: _tintOverlay(scheme.interactivePrimary),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.backgroundCard,
        // With a 15px line, 52px tall.
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.xl,
          vertical: 14,
        ),
        hintStyle: TextStyle(color: scheme.textTertiary),
        labelStyle: TextStyle(color: scheme.textSecondary),
        floatingLabelStyle: WidgetStateTextStyle.resolveWith((states) {
          if (states.contains(WidgetState.error)) {
            return TextStyle(color: scheme.statusError);
          }
          if (states.contains(WidgetState.focused)) {
            return TextStyle(color: scheme.textBrand);
          }
          return TextStyle(color: scheme.textSecondary);
        }),
        helperStyle: TextStyle(color: scheme.textSecondary),
        errorStyle: TextStyle(color: scheme.statusError),
        prefixIconColor: scheme.textSecondary,
        suffixIconColor: scheme.textSecondary,
        // A field's edge must be seen: text-tertiary reaches 3:1.
        border: _inputBorder(scheme.textTertiary),
        enabledBorder: _inputBorder(scheme.textTertiary),
        disabledBorder: _inputBorder(scheme.borderSubtle),
        focusedBorder: _inputBorder(scheme.interactivePrimary, width: 2),
        errorBorder: _inputBorder(scheme.statusError),
        focusedErrorBorder: _inputBorder(scheme.statusError, width: 2),
      ),
      cardTheme: CardThemeData(
        color: scheme.backgroundCard,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: .circular(AppSpacing.xl),
          side: BorderSide(color: scheme.borderSubtle),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: scheme.backgroundElevated,
        surfaceTintColor: Colors.transparent,
        barrierColor: scheme.overlay,
        shape: RoundedRectangleBorder(borderRadius: .circular(AppSpacing.xxl)),
        titleTextStyle: TextStyle(
          fontFamily: 'Inter',
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: scheme.textPrimary,
        ),
        contentTextStyle: TextStyle(
          fontFamily: 'Inter',
          fontSize: 15,
          color: scheme.textSecondary,
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: scheme.backgroundElevated,
        modalBackgroundColor: scheme.backgroundElevated,
        surfaceTintColor: Colors.transparent,
        modalBarrierColor: scheme.overlay,
        showDragHandle: true,
        dragHandleColor: scheme.borderStrong,
        shape: const RoundedRectangleBorder(
          borderRadius: .vertical(top: .circular(AppSpacing.xxl)),
        ),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: scheme.backgroundElevated,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: .circular(AppSpacing.lg),
          side: BorderSide(color: scheme.borderSubtle),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: scheme.backgroundInverse,
        contentTextStyle: TextStyle(color: scheme.textInverse),
        actionTextColor: colorScheme.inversePrimary,
        behavior: SnackBarBehavior.floating,
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: .circular(AppSpacing.lg)),
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: scheme.backgroundInverse,
          borderRadius: .circular(AppSpacing.sm),
        ),
        textStyle: TextStyle(color: scheme.textInverse, fontSize: 12),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: scheme.backgroundCard,
        selectedColor: scheme.interactiveSecondary,
        disabledColor: scheme.interactiveDisabled,
        checkmarkColor: scheme.onInteractiveSecondary,
        showCheckmark: true,
        // No color: the chip picks on-secondary-container when selected.
        labelStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        secondaryLabelStyle: TextStyle(color: scheme.onInteractiveSecondary),
        iconTheme: IconThemeData(color: scheme.textSecondary, size: 18),
        side: WidgetStateBorderSide.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? BorderSide(color: scheme.interactiveSecondary)
              : BorderSide(color: scheme.borderDefault),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.sm,
        ),
        shape: const StadiumBorder(),
      ),
      listTileTheme: ListTileThemeData(
        iconColor: scheme.textSecondary,
        textColor: scheme.textPrimary,
        contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
        minVerticalPadding: AppSpacing.lg,
        shape: RoundedRectangleBorder(borderRadius: .circular(AppSpacing.lg)),
      ),
      dividerTheme: DividerThemeData(
        color: scheme.borderSubtle,
        thickness: 1,
        space: 1,
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 72,
        elevation: 0,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        backgroundColor: scheme.backgroundCard,
        surfaceTintColor: Colors.transparent,
        indicatorColor: scheme.interactiveSecondary,
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? scheme.onInteractiveSecondary
                : scheme.textSecondary,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => TextStyle(
            fontSize: 12,
            fontWeight: states.contains(WidgetState.selected)
                ? FontWeight.w600
                : FontWeight.w500,
            color: states.contains(WidgetState.selected)
                ? scheme.textPrimary
                : scheme.textSecondary,
          ),
        ),
      ),
      // Matches the bar it replaces on wide windows.
      navigationRailTheme: NavigationRailThemeData(
        elevation: 0,
        backgroundColor: scheme.backgroundCard,
        indicatorColor: scheme.interactiveSecondary,
        selectedIconTheme: IconThemeData(color: scheme.onInteractiveSecondary),
        unselectedIconTheme: IconThemeData(color: scheme.textSecondary),
        selectedLabelTextStyle: TextStyle(
          fontFamily: 'Inter',
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: scheme.textPrimary,
        ),
        unselectedLabelTextStyle: TextStyle(
          fontFamily: 'Inter',
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: scheme.textSecondary,
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: scheme.interactivePrimary,
        linearTrackColor: scheme.backgroundMuted,
        circularTrackColor: Colors.transparent,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return scheme.onInteractiveDisabled;
          }
          return states.contains(WidgetState.selected)
              ? scheme.onInteractivePrimary
              : scheme.textTertiary;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return scheme.interactiveDisabled;
          }
          return states.contains(WidgetState.selected)
              ? scheme.interactivePrimary
              : scheme.backgroundMuted;
        }),
        trackOutlineColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? Colors.transparent
              : scheme.textTertiary,
        ),
      ),
      badgeTheme: BadgeThemeData(
        backgroundColor: scheme.interactivePrimary,
        textColor: scheme.onInteractivePrimary,
      ),
      // A quiet fade-through on Android; the native swipe-back on iOS.
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
        },
      ),
    );
  }

  static ColorScheme _colorScheme(
    Brightness brightness,
    AppColorScheme scheme,
  ) {
    return ColorScheme(
      brightness: brightness,
      primary: scheme.interactivePrimary,
      onPrimary: scheme.onInteractivePrimary,
      primaryContainer: scheme.interactiveSecondary,
      onPrimaryContainer: scheme.onInteractiveSecondary,
      secondary: scheme.textBrand,
      onSecondary: scheme.onInteractivePrimary,
      secondaryContainer: scheme.interactiveSecondary,
      onSecondaryContainer: scheme.onInteractiveSecondary,
      tertiary: scheme.statusInfo,
      onTertiary: scheme.backgroundCard,
      tertiaryContainer: scheme.statusInfoBg,
      onTertiaryContainer: scheme.statusInfo,
      error: scheme.statusError,
      onError: scheme.backgroundCard,
      errorContainer: scheme.statusErrorBg,
      onErrorContainer: scheme.statusError,
      surface: scheme.backgroundPage,
      onSurface: scheme.textPrimary,
      onSurfaceVariant: scheme.textSecondary,
      surfaceContainerLowest: scheme.backgroundCard,
      surfaceContainerLow: scheme.backgroundCard,
      surfaceContainer: scheme.backgroundElevated,
      surfaceContainerHigh: scheme.backgroundMuted,
      surfaceContainerHighest: scheme.backgroundMuted,
      outline: scheme.borderDefault,
      outlineVariant: scheme.borderSubtle,
      shadow: AppColors.black,
      scrim: scheme.overlay,
      inverseSurface: scheme.backgroundInverse,
      onInverseSurface: scheme.textInverse,
      inversePrimary: brightness == .light
          ? AppColors.purple300
          : AppColors.purple700,
      surfaceTint: Colors.transparent,
    );
  }

  static ButtonStyle _baseButtonStyle(OutlinedBorder shape) {
    return ButtonStyle(
      elevation: const WidgetStatePropertyAll(0),
      shadowColor: const WidgetStatePropertyAll(Colors.transparent),
      surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
      shape: WidgetStatePropertyAll(shape),
      minimumSize: const WidgetStatePropertyAll(Size(64, 48)),
      padding: const WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
      ),
      textStyle: const WidgetStatePropertyAll(_buttonTextStyle),
      iconSize: const WidgetStatePropertyAll(18),
    );
  }

  static ButtonStyle _filledButtonStyle(
    AppColorScheme scheme,
    OutlinedBorder shape,
  ) {
    return _baseButtonStyle(shape).copyWith(
      backgroundColor: _states(
        base: scheme.interactivePrimary,
        hovered: scheme.interactivePrimaryHover,
        pressed: scheme.interactivePrimaryPressed,
        disabled: scheme.interactiveDisabled,
      ),
      foregroundColor: _states(
        base: scheme.onInteractivePrimary,
        disabled: scheme.onInteractiveDisabled,
      ),
      // Hover/pressed feedback comes from the background colors above.
      overlayColor: const WidgetStatePropertyAll(Colors.transparent),
    );
  }

  static WidgetStateProperty<Color?> _states({
    required Color base,
    Color? hovered,
    Color? pressed,
    Color? disabled,
  }) {
    return WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.disabled)) return disabled ?? base;
      if (states.contains(WidgetState.pressed)) return pressed ?? base;
      if (states.contains(WidgetState.hovered) ||
          states.contains(WidgetState.focused)) {
        return hovered ?? base;
      }
      return base;
    });
  }

  static WidgetStateProperty<Color?> _tintOverlay(Color color) {
    return _states(
      base: Colors.transparent,
      hovered: color.withValues(alpha: 0.06),
      pressed: color.withValues(alpha: 0.12),
    );
  }

  static OutlineInputBorder _inputBorder(Color color, {double width = 1}) {
    return OutlineInputBorder(
      borderRadius: .circular(AppSpacing.lg),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  /// Material 3's scale. Emphasis comes from weight, so titles and labels
  /// are semibold while body copy stays regular.
  static TextTheme _textTheme(Color color) {
    TextStyle style(double size, FontWeight weight, {required double height}) =>
        TextStyle(
          color: color,
          fontSize: size,
          fontWeight: weight,
          height: height,
        );

    return TextTheme(
      displayLarge: style(57, FontWeight.w400, height: 64 / 57),
      displayMedium: style(45, FontWeight.w400, height: 52 / 45),
      displaySmall: style(36, FontWeight.w600, height: 44 / 36),
      headlineLarge: style(32, FontWeight.w600, height: 40 / 32),
      headlineMedium: style(28, FontWeight.w600, height: 36 / 28),
      headlineSmall: style(24, FontWeight.w600, height: 32 / 24),
      titleLarge: style(22, FontWeight.w600, height: 28 / 22),
      titleMedium: style(16, FontWeight.w600, height: 24 / 16),
      titleSmall: style(14, FontWeight.w600, height: 20 / 14),
      bodyLarge: style(16, FontWeight.w400, height: 24 / 16),
      bodyMedium: style(14, FontWeight.w400, height: 20 / 14),
      bodySmall: style(12, FontWeight.w400, height: 16 / 12),
      labelLarge: style(14, FontWeight.w600, height: 20 / 14),
      labelMedium: style(12, FontWeight.w500, height: 16 / 12),
      labelSmall: style(11, FontWeight.w500, height: 16 / 11),
    );
  }
}

extension AppTextThemeContext on BuildContext {
  TextTheme get textTheme => Theme.of(this).textTheme;
}
