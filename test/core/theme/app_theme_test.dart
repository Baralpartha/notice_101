import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/theme/app_radius.dart';
import 'package:notice_101/core/theme/app_spacing.dart';
import 'package:notice_101/core/theme/app_theme.dart';
import 'package:notice_101/core/theme/app_typography.dart';

void main() {
  group('AppTheme', () {
    test('installs all design token extensions in both modes', () {
      for (final ThemeData theme in <ThemeData>[
        AppTheme.light,
        AppTheme.dark,
      ]) {
        expect(theme.extension<AppSpacing>(), isNotNull);
        expect(theme.extension<AppRadius>(), isNotNull);
        expect(theme.extension<AppTypography>(), isNotNull);
      }
    });

    test('uses the brand palette in light mode', () {
      expect(AppTheme.light.colorScheme.primary, const Color(0xFF0891B2));
      expect(AppTheme.light.colorScheme.error, const Color(0xFFE5484D));
      expect(AppTheme.light.scaffoldBackgroundColor, const Color(0xFFF7FBFC));
    });

    test('uses the lightened palette in dark mode', () {
      expect(AppTheme.dark.colorScheme.primary, const Color(0xFF3FC9E4));
      expect(AppTheme.dark.scaffoldBackgroundColor, const Color(0xFF0F2530));
    });
  });
}
