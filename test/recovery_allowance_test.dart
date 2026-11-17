import 'package:dropit/core/models/recovery_allowance.dart';
import 'package:dropit/core/models/smoking_window.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const window = SmokingWindow(firstMinute: 8 * 60, lastMinute: 22 * 60 + 30);

  test('a Recovery allowance is future-only and limited to the same day', () {
    final now = DateTime(2026, 10, 2, 10);
    final times = recoveryAllowanceTimes(
      now: now,
      baselineCigarettesPerDay: 12,
      window: window,
    );

    expect(times, hasLength(3));
    expect(times.every((time) => time.isAfter(now)), isTrue);
    expect(times.every((time) => time.day == now.day), isTrue);
  });

  test('ends at the last cigarette time of the Smoking window', () {
    final now = DateTime(2026, 10, 2, 16);
    final times = recoveryAllowanceTimes(
      now: now,
      baselineCigarettesPerDay: 12,
      window: const SmokingWindow(firstMinute: 8 * 60, lastMinute: 18 * 60),
    );

    expect(times, [
      DateTime(2026, 10, 2, 16, 40),
      DateTime(2026, 10, 2, 17, 20),
    ]);
  });

  test('places no Recovery allowance after the last cigarette time', () {
    expect(
      recoveryAllowanceTimes(
        now: DateTime(2026, 10, 2, 20),
        baselineCigarettesPerDay: 5,
        window: const SmokingWindow(firstMinute: 8 * 60, lastMinute: 20 * 60),
      ),
      isEmpty,
    );
  });

  test('starts no earlier than the first cigarette time', () {
    final times = recoveryAllowanceTimes(
      now: DateTime(2026, 10, 2, 5),
      baselineCigarettesPerDay: 12,
      window: const SmokingWindow(firstMinute: 8 * 60, lastMinute: 10 * 60),
    );

    expect(times, [DateTime(2026, 10, 2, 8, 40), DateTime(2026, 10, 2, 9, 20)]);
  });
}
