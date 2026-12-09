import 'package:flutter/material.dart';

/// Semantic text styles exposed as a [ThemeExtension].
@immutable
class AppTypography extends ThemeExtension<AppTypography> {
  const AppTypography({
    required this.screenTitle,
    required this.sectionTitle,
    required this.cardTitle,
    required this.cardTitleUnread,
    required this.body,
    required this.bodyStrong,
    required this.caption,
    required this.label,
    required this.badge,
  });

  factory AppTypography.fromTextTheme(
    TextTheme textTheme,
    ColorScheme colorScheme,
  ) {
    final TextStyle body = (textTheme.bodyMedium ?? const TextStyle()).copyWith(
      fontSize: 15,
      height: 1.45,
      color: colorScheme.onSurface,
    );
    return AppTypography(
      screenTitle: (textTheme.headlineMedium ?? body).copyWith(
        fontSize: 28,
        height: 1.21,
        fontWeight: FontWeight.w700,
        color: colorScheme.onSurface,
      ),
      sectionTitle: (textTheme.titleLarge ?? body).copyWith(
        fontSize: 20,
        height: 1.4,
        fontWeight: FontWeight.w600,
        color: colorScheme.onSurface,
      ),
      cardTitle: (textTheme.titleMedium ?? body).copyWith(
        fontSize: 16,
        height: 1.375,
        fontWeight: FontWeight.w600,
        color: colorScheme.onSurface,
      ),
      cardTitleUnread: (textTheme.titleMedium ?? body).copyWith(
        fontSize: 16,
        height: 1.375,
        fontWeight: FontWeight.w700,
        color: colorScheme.onSurface,
      ),
      body: body,
      bodyStrong: body.copyWith(fontWeight: FontWeight.w600),
      caption: (textTheme.bodySmall ?? body).copyWith(
        fontSize: 12,
        height: 1.34,
        fontWeight: FontWeight.w400,
        color: colorScheme.onSurfaceVariant,
      ),
      label: (textTheme.labelLarge ?? body).copyWith(
        fontSize: 13,
        height: 1.38,
        fontWeight: FontWeight.w600,
        color: colorScheme.onSurface,
      ),
      badge: (textTheme.labelSmall ?? body).copyWith(
        fontSize: 11,
        height: 1.27,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.4,
        color: colorScheme.onPrimary,
      ),
    );
  }

  final TextStyle screenTitle;
  final TextStyle sectionTitle;
  final TextStyle cardTitle;
  final TextStyle cardTitleUnread;
  final TextStyle body;
  final TextStyle bodyStrong;
  final TextStyle caption;
  final TextStyle label;
  final TextStyle badge;

  @override
  AppTypography copyWith({
    TextStyle? screenTitle,
    TextStyle? sectionTitle,
    TextStyle? cardTitle,
    TextStyle? cardTitleUnread,
    TextStyle? body,
    TextStyle? bodyStrong,
    TextStyle? caption,
    TextStyle? label,
    TextStyle? badge,
  }) {
    return AppTypography(
      screenTitle: screenTitle ?? this.screenTitle,
      sectionTitle: sectionTitle ?? this.sectionTitle,
      cardTitle: cardTitle ?? this.cardTitle,
      cardTitleUnread: cardTitleUnread ?? this.cardTitleUnread,
      body: body ?? this.body,
      bodyStrong: bodyStrong ?? this.bodyStrong,
      caption: caption ?? this.caption,
      label: label ?? this.label,
      badge: badge ?? this.badge,
    );
  }

  @override
  AppTypography lerp(ThemeExtension<AppTypography>? other, double t) {
    if (other is! AppTypography) {
      return this;
    }
    return AppTypography(
      screenTitle: TextStyle.lerp(screenTitle, other.screenTitle, t)!,
      sectionTitle: TextStyle.lerp(sectionTitle, other.sectionTitle, t)!,
      cardTitle: TextStyle.lerp(cardTitle, other.cardTitle, t)!,
      cardTitleUnread: TextStyle.lerp(
        cardTitleUnread,
        other.cardTitleUnread,
        t,
      )!,
      body: TextStyle.lerp(body, other.body, t)!,
      bodyStrong: TextStyle.lerp(bodyStrong, other.bodyStrong, t)!,
      caption: TextStyle.lerp(caption, other.caption, t)!,
      label: TextStyle.lerp(label, other.label, t)!,
      badge: TextStyle.lerp(badge, other.badge, t)!,
    );
  }
}
