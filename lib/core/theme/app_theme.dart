import 'package:flutter/material.dart';
import 'package:notice_101/core/theme/app_palette.dart';
import 'package:notice_101/core/theme/app_radius.dart';
import 'package:notice_101/core/theme/app_spacing.dart';
import 'package:notice_101/core/theme/app_typography.dart';

/// Builds the light and dark themes for Notice 101 from the shared palette.
abstract final class AppTheme {
  static ThemeData get light => _build(
    colorScheme: _lightScheme,
    scaffoldBackgroundColor: AppPalette.lightBackground,
  );

  static ThemeData get dark => _build(
    colorScheme: _darkScheme,
    scaffoldBackgroundColor: AppPalette.darkBackground,
  );

  static const ColorScheme _lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppPalette.primary,
    onPrimary: AppPalette.white,
    primaryContainer: AppPalette.surfaceTint,
    onPrimaryContainer: AppPalette.ink,
    secondary: AppPalette.ink,
    onSecondary: AppPalette.white,
    secondaryContainer: AppPalette.surfaceTint,
    onSecondaryContainer: AppPalette.ink,
    tertiary: AppPalette.primary,
    onTertiary: AppPalette.white,
    tertiaryContainer: AppPalette.surfaceTint,
    onTertiaryContainer: AppPalette.ink,
    error: AppPalette.accent,
    onError: AppPalette.white,
    errorContainer: AppPalette.lightErrorContainer,
    onErrorContainer: AppPalette.lightOnErrorContainer,
    surface: AppPalette.lightSurface,
    onSurface: AppPalette.ink,
    onSurfaceVariant: AppPalette.lightTextVariant,
    surfaceDim: AppPalette.lightSurfaceDim,
    surfaceBright: AppPalette.lightSurface,
    surfaceContainerLowest: AppPalette.lightSurface,
    surfaceContainerLow: AppPalette.lightBackground,
    surfaceContainer: AppPalette.lightSurfaceContainer,
    surfaceContainerHigh: AppPalette.lightSurfaceHigh,
    surfaceContainerHighest: AppPalette.lightSurfaceHighest,
    outline: AppPalette.lightOutline,
    outlineVariant: AppPalette.lightOutlineVariant,
    shadow: AppPalette.ink,
    scrim: AppPalette.ink,
    inverseSurface: AppPalette.ink,
    onInverseSurface: AppPalette.surfaceTint,
    inversePrimary: AppPalette.primaryLight,
    surfaceTint: AppPalette.surfaceTint,
  );

  static const ColorScheme _darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: AppPalette.primaryLight,
    onPrimary: AppPalette.darkOnPrimary,
    primaryContainer: AppPalette.darkPrimaryContainer,
    onPrimaryContainer: AppPalette.darkOnPrimaryContainer,
    secondary: AppPalette.darkSecondary,
    onSecondary: AppPalette.darkOnPrimary,
    secondaryContainer: AppPalette.darkSecondaryContainer,
    onSecondaryContainer: AppPalette.darkOnSecondaryContainer,
    tertiary: AppPalette.primaryLight,
    onTertiary: AppPalette.darkOnPrimary,
    tertiaryContainer: AppPalette.darkPrimaryContainer,
    onTertiaryContainer: AppPalette.darkOnPrimaryContainer,
    error: AppPalette.darkError,
    onError: AppPalette.darkOnError,
    errorContainer: AppPalette.darkErrorContainer,
    onErrorContainer: AppPalette.darkOnErrorContainer,
    surface: AppPalette.darkSurface,
    onSurface: AppPalette.surfaceTint,
    onSurfaceVariant: AppPalette.darkTextVariant,
    surfaceDim: AppPalette.darkSurfaceLowest,
    surfaceBright: AppPalette.darkSurfaceBright,
    surfaceContainerLowest: AppPalette.darkSurfaceLowest,
    surfaceContainerLow: AppPalette.darkSurfaceLow,
    surfaceContainer: AppPalette.darkSurface,
    surfaceContainerHigh: AppPalette.darkSurfaceHigh,
    surfaceContainerHighest: AppPalette.darkSurfaceHighest,
    outline: AppPalette.darkOutline,
    outlineVariant: AppPalette.darkOutlineVariant,
    shadow: AppPalette.black,
    scrim: AppPalette.black,
    inverseSurface: AppPalette.surfaceTint,
    onInverseSurface: AppPalette.ink,
    inversePrimary: AppPalette.primary,
    surfaceTint: AppPalette.primaryLight,
  );

  static ThemeData _build({
    required ColorScheme colorScheme,
    required Color scaffoldBackgroundColor,
  }) {
    final ThemeData base = ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
    );
    const AppSpacing spacing = AppSpacing.standard;
    const AppRadius radius = AppRadius.standard;
    final AppTypography typography = AppTypography.fromTextTheme(
      base.textTheme,
      colorScheme,
    );

    return base.copyWith(
      scaffoldBackgroundColor: scaffoldBackgroundColor,
      textTheme: base.textTheme.copyWith(
        headlineMedium: typography.screenTitle,
        titleLarge: typography.sectionTitle,
        titleMedium: typography.cardTitle,
        bodyMedium: typography.body,
        bodySmall: typography.caption,
        labelLarge: typography.label,
        labelSmall: typography.badge,
      ),
      extensions: <ThemeExtension<dynamic>>[spacing, radius, typography],
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: typography.screenTitle,
      ),
      cardTheme: CardThemeData(
        color: colorScheme.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: radius.medium,
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: colorScheme.surface,
        selectedColor: colorScheme.primaryContainer,
        disabledColor: colorScheme.surfaceContainerHighest,
        labelStyle: typography.label.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
        secondaryLabelStyle: typography.label.copyWith(
          color: colorScheme.onPrimaryContainer,
        ),
        side: BorderSide(color: colorScheme.outlineVariant),
        shape: RoundedRectangleBorder(borderRadius: radius.fullyRounded),
        padding: spacing.chipPadding,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: colorScheme.inverseSurface,
        contentTextStyle: typography.body.copyWith(
          color: colorScheme.onInverseSurface,
        ),
        actionTextColor: colorScheme.inversePrimary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: radius.medium),
      ),
      dividerTheme: DividerThemeData(
        color: colorScheme.outlineVariant,
        thickness: 1,
        space: 1,
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: colorScheme.primary,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          textStyle: typography.label,
          shape: RoundedRectangleBorder(borderRadius: radius.small),
          padding: spacing.chipPadding,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colorScheme.primary,
          textStyle: typography.label,
        ),
      ),
    );
  }
}
