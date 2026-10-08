import 'package:dropit/app/locale.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('uses the first supported phone language', () {
    expect(
      resolveDeviceLocale(const [Locale('it'), Locale('de')]),
      const Locale('de'),
    );
  });

  test('falls back to English for unsupported phone languages', () {
    expect(resolveDeviceLocale(const [Locale('it')]), const Locale('en'));
    expect(resolveDeviceLocale(null), const Locale('en'));
  });
}
