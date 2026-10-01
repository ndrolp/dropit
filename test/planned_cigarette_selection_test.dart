import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/planed_cigarrete.dart';
import 'package:dropit/features/smoking/planned_cigarette_selection.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final date = DateTime(2026, 10, 1);

  PlanedCigarreteData cigarette({
    required int id,
    required int hour,
    CigarreteStatus status = CigarreteStatus.planed,
  }) {
    return PlanedCigarreteData(
      id: id,
      planId: 1,
      planedTime: DateTime(2026, 10, 1, hour),
      status: status,
    );
  }

  test('selects the closest pending cigarette to the logged time', () {
    final selected = nearestPendingCigarette([
      cigarette(id: 1, hour: 8),
      cigarette(id: 2, hour: 12),
      cigarette(id: 3, hour: 16),
    ], date.add(const Duration(hours: 13)));

    expect(selected?.id, 2);
  });

  test('does not offer cigarettes that are already resolved', () {
    final selected = nearestPendingCigarette([
      cigarette(id: 1, hour: 10, status: CigarreteStatus.smoked),
      cigarette(id: 2, hour: 14, status: CigarreteStatus.missed),
    ], date.add(const Duration(hours: 10)));

    expect(selected, isNull);
  });
}
