import 'package:dropit/core/models/smoke_free_recovery.dart';
import 'package:dropit/core/models/smoking_window.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const window = SmokingWindow(firstMinute: 8 * 60, lastMinute: 22 * 60 + 30);

  test('recovery slots are future-only and limited to the same day', () {
    final now = DateTime(2026, 10, 2, 10);
    final slots = buildSmokeFreeRecoverySlots(
      now: now,
      baselineCigarettesPerDay: 12,
      window: window,
    );

    expect(slots, hasLength(3));
    expect(slots.every((slot) => slot.time.isAfter(now)), isTrue);
    expect(slots.every((slot) => slot.time.day == now.day), isTrue);
  });

  test('ends at the last cigarette time of the Smoking window', () {
    final now = DateTime(2026, 10, 2, 16);
    final slots = buildSmokeFreeRecoverySlots(
      now: now,
      baselineCigarettesPerDay: 12,
      window: const SmokingWindow(firstMinute: 8 * 60, lastMinute: 18 * 60),
    );

    expect(slots.map((slot) => slot.time), [
      DateTime(2026, 10, 2, 16, 40),
      DateTime(2026, 10, 2, 17, 20),
    ]);
  });

  test('does not create a recovery slot after the last cigarette time', () {
    expect(
      buildSmokeFreeRecoverySlots(
        now: DateTime(2026, 10, 2, 20),
        baselineCigarettesPerDay: 5,
        window: const SmokingWindow(firstMinute: 8 * 60, lastMinute: 20 * 60),
      ),
      isEmpty,
    );
  });

  test('starts no earlier than the first cigarette time', () {
    final slots = buildSmokeFreeRecoverySlots(
      now: DateTime(2026, 10, 2, 5),
      baselineCigarettesPerDay: 12,
      window: const SmokingWindow(firstMinute: 8 * 60, lastMinute: 10 * 60),
    );

    expect(slots.map((slot) => slot.time), [
      DateTime(2026, 10, 2, 8, 40),
      DateTime(2026, 10, 2, 9, 20),
    ]);
  });
}
