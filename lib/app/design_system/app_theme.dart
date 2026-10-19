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
      fontFamily: 'Intel',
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
          fontFamily: 'Intel',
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
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.xl,
          vertical: AppSpacing.lg,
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
        border: _inputBorder(scheme.borderDefault),
        enabledBorder: _inputBorder(scheme.borderDefault),
        disabledBorder: _inputBorder(scheme.borderSubtle),
        focusedBorder: _inputBorder(scheme.interactivePrimary, width: 1.5),
        errorBorder: _inputBorder(scheme.statusError),
        focusedErrorBorder: _inputBorder(scheme.statusError, width: 1.5),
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
          fontFamily: 'Intel',
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: scheme.textPrimary,
        ),
        contentTextStyle: TextStyle(
          fontFamily: 'Intel',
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
        shape: RoundedRectangleBorder(borderRadius: .circular(AppSpacing.md)),
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: scheme.backgroundInverse,
          borderRadius: .circular(AppSpacing.sm),
        ),
        textStyle: TextStyle(color: scheme.textInverse, fontSize: 12),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: scheme.backgroundMuted,
        selectedColor: scheme.interactiveSecondary,
        disabledColor: scheme.interactiveDisabled,
        labelStyle: TextStyle(color: scheme.textPrimary),
        secondaryLabelStyle: TextStyle(color: scheme.onInteractiveSecondary),
        side: BorderSide(color: scheme.borderSubtle),
        shape: RoundedRectangleBorder(borderRadius: .circular(AppSpacing.md)),
      ),
      listTileTheme: ListTileThemeData(
        iconColor: scheme.textSecondary,
        textColor: scheme.textPrimary,
        contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
        shape: RoundedRectangleBorder(borderRadius: .circular(AppSpacing.md)),
      ),
      dividerTheme: DividerThemeData(
        color: scheme.borderSubtle,
        thickness: 1,
        space: 1,
      ),
      navigationBarTheme: NavigationBarThemeData(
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
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: scheme.interactivePrimary,
        linearTrackColor: scheme.backgroundMuted,
        circularTrackColor: Colors.transparent,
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

extension AppTextThemeContext on BuildContext {
  TextTheme get textTheme => Theme.of(this).textTheme;
}
