import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';

/// Corner radius scale exposed as a [ThemeExtension].
@immutable
class AppRadius extends ThemeExtension<AppRadius> {
  const AppRadius({this.sm = 8, this.md = 12, this.lg = 16, this.pill = 999});

  static const AppRadius standard = AppRadius();

  final double sm;
  final double md;
  final double lg;
  final double pill;

  BorderRadius get small => BorderRadius.circular(sm);
  BorderRadius get medium => BorderRadius.circular(md);
  BorderRadius get large => BorderRadius.circular(lg);
  BorderRadius get fullyRounded => BorderRadius.circular(pill);

  @override
  AppRadius copyWith({double? sm, double? md, double? lg, double? pill}) {
    return AppRadius(
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      pill: pill ?? this.pill,
    );
  }

  @override
  AppRadius lerp(ThemeExtension<AppRadius>? other, double t) {
    if (other is! AppRadius) {
      return this;
    }
    return AppRadius(
      sm: lerpDouble(sm, other.sm, t)!,
      md: lerpDouble(md, other.md, t)!,
      lg: lerpDouble(lg, other.lg, t)!,
      pill: lerpDouble(pill, other.pill, t)!,
    );
  }
}
