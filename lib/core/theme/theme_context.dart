import 'package:flutter/material.dart';
import 'package:notice_101/core/theme/app_radius.dart';
import 'package:notice_101/core/theme/app_spacing.dart';
import 'package:notice_101/core/theme/app_typography.dart';

/// Convenience accessors for the design tokens installed by [AppTheme].
extension AppThemeContext on BuildContext {
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  AppSpacing get spacing =>
      Theme.of(this).extension<AppSpacing>() ?? AppSpacing.standard;

  AppRadius get radius =>
      Theme.of(this).extension<AppRadius>() ?? AppRadius.standard;

  AppTypography get typography => Theme.of(this).extension<AppTypography>()!;
}
