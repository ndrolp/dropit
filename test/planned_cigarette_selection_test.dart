import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';
import 'package:dropit/domain/smoking_tracker.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  PlannedCigaretteData cigarette({
    required int id,
    required int hour,
    CigaretteStatus status = CigaretteStatus.scheduled,
  }) {
    return PlannedCigaretteData(
      id: id,
      planId: 1,
      plannedTime: DateTime(2026, 10, 1, hour),
      status: status,
    );
  }

  test('a smoke after its Next cigarette uses that cigarette up', () {
    final selected = plannedCigaretteForSmoke([
      cigarette(id: 1, hour: 8),
      cigarette(id: 2, hour: 12),
      cigarette(id: 3, hour: 16),
    ], DateTime(2026, 10, 1, 13));

    expect(selected?.id, 2);
  });

  test('a smoke within 30 minutes of its Next cigarette uses it up', () {
    final selected = plannedCigaretteForSmoke([
      cigarette(id: 1, hour: 13),
    ], DateTime(2026, 10, 1, 12, 30));

    expect(selected?.id, 1);
  });

  test('a smoke at 09:00 with the Next cigarette at 13:00 is Unplanned', () {
    final selected = plannedCigaretteForSmoke([
      cigarette(id: 1, hour: 13),
    ], DateTime(2026, 10, 1, 9));

    expect(selected, isNull);
  });

  test('does not offer cigarettes that are already resolved', () {
    final selected = plannedCigaretteForSmoke([
      cigarette(id: 1, hour: 10, status: CigaretteStatus.smoked),
      cigarette(id: 2, hour: 14, status: CigaretteStatus.skipped),
    ], DateTime(2026, 10, 1, 10));

    expect(selected, isNull);
  });
}
