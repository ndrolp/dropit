import 'package:dropit/core/models/smoke_free_recovery.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('recovery slots are future-only and limited to the same day', () {
    final now = DateTime(2026, 10, 2, 10);
    final slots = buildSmokeFreeRecoverySlots(
      now: now,
      baselineCigarettesPerDay: 12,
    );

    expect(slots, hasLength(3));
    expect(slots.every((slot) => slot.time.isAfter(now)), isTrue);
    expect(slots.every((slot) => slot.time.day == now.day), isTrue);
  });

  test('does not create a recovery slot after the recovery cutoff', () {
    expect(
      buildSmokeFreeRecoverySlots(
        now: DateTime(2026, 10, 2, 22, 30),
        baselineCigarettesPerDay: 5,
      ),
      isEmpty,
    );
  });
}
