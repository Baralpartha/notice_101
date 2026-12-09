import 'package:flutter/material.dart';

/// Localization configuration shared by the bootstrap and the app widget.
abstract final class AppLocalization {
  static const String path = 'assets/translations';
  static const Locale fallbackLocale = Locale('en');
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('bn'),
  ];
}
