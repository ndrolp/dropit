import 'dart:io';

import 'package:dropit/l10n/app_localizations.dart';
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

/// Strings outside the widget tree (notifications, the home-screen widget):
/// the user's chosen language, else the device's, else English.
Future<AppLocalizations> loadAppLocalizations(String? configuredLocale) {
  final code =
      configuredLocale ?? Platform.localeName.split(RegExp('[-_]')).first;
  final supported = supportedLocales.any((l) => l.languageCode == code);
  return AppLocalizations.delegate.load(Locale(supported ? code : 'en'));
}
