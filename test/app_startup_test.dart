import 'package:dropit/app/app_startup.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a failing step does not stop the later ones, so a home-screen '
      'widget tap is still handled', () async {
    final ran = <String>[];

    await runStartupSteps([
      StartupStep('notifications', () async => throw Exception('denied')),
      StartupStep('start day', () async => throw StateError('locked')),
      StartupStep('widget launches', () async => ran.add('widget launches')),
    ]);

    expect(ran, ['widget launches']);
  });

  test('runs the steps in order, each after the previous finished', () async {
    final ran = <String>[];

    await runStartupSteps([
      StartupStep('first', () async {
        await Future<void>.delayed(Duration.zero);
        ran.add('first');
      }),
      StartupStep('second', () async => ran.add('second')),
    ]);

    expect(ran, ['first', 'second']);
  });
}
