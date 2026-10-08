import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';

final localeProvider = StateProvider<Locale?>((ref) => null);

const supportedLocales = [
  Locale('es'),
  Locale('en'),
  Locale('pt'),
  Locale('fr'),
  Locale('de'),
];

Locale resolveDeviceLocale(List<Locale>? deviceLocales) {
  for (final deviceLocale in deviceLocales ?? const <Locale>[]) {
    for (final supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == deviceLocale.languageCode) {
        return supportedLocale;
      }
    }
  }
  return const Locale('en');
}
