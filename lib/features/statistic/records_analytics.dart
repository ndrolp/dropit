import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';

class DailySmokingRecord {
  const DailySmokingRecord({
    required this.date,
    required this.planned,
    required this.plannedSmoked,
    required this.unplannedSmoked,
    required this.missed,
    required this.pendingConfirmation,
    this.hasPlan = false,
    this.scheduled = 0,
  });

  final DateTime date;

  /// Whether the user had a Daily plan that day. Days without one are not
  /// tracked, so they are never Smoke-free days and never count toward
  /// Savings or reduction.
  final bool hasPlan;

  /// Planned cigarettes still Scheduled (neither resolved nor pending).
  final int scheduled;
  final int planned;
  final int plannedSmoked;
  final int unplannedSmoked;
  final int missed;
  final int pendingConfirmation;

  int get actualSmoked => plannedSmoked + unplannedSmoked;

  /// A tracked day with every Planned cigarette resolved.
  bool get fullyResolved =>
      hasPlan && scheduled == 0 && pendingConfirmation == 0;

  /// See GLOSSARY.md: a fully resolved day with zero Smoking events.
  bool get smokeFree => fullyResolved && actualSmoked == 0;
  int get netSkipped => (missed - unplannedSmoked).clamp(0, missed);
  int get confirmedPlanned => planned - pendingConfirmation;
  int get adherencePercent => confirmedPlanned == 0
      ? 0
      : (plannedSmoked / confirmedPlanned * 100).round();
}

class RecordsAnalytics {
  const RecordsAnalytics({
    required this.records,
    required this.topUnplannedTrigger,
  });

  final List<DailySmokingRecord> records;
  final String? topUnplannedTrigger;

  int get totalPlanned =>
      records.fold(0, (total, record) => total + record.planned);
  int get totalPlannedSmoked =>
      records.fold(0, (total, record) => total + record.plannedSmoked);
  int get totalActualSmoked =>
      records.fold(0, (total, record) => total + record.actualSmoked);
  int get totalUnplanned =>
      records.fold(0, (total, record) => total + record.unplannedSmoked);
  int get totalMissed =>
      records.fold(0, (total, record) => total + record.missed);
  int get adherencePercent => totalConfirmedPlanned == 0
      ? 0
      : (totalPlannedSmoked / totalConfirmedPlanned * 100).round();
  int get totalPendingConfirmation =>
      records.fold(0, (total, record) => total + record.pendingConfirmation);
  int get totalConfirmedPlanned => totalPlanned - totalPendingConfirmation;

  DailySmokingRecord? get bestAdherenceDay {
    final eligible = records.where((record) => record.planned > 0);
    if (eligible.isEmpty) {
      return null;
    }
    return eligible.reduce(
      (best, record) =>
          record.adherencePercent > best.adherencePercent ? record : best,
    );
  }
}

RecordsAnalytics buildRecordsAnalytics({
  required DateTime now,
  required List<DailyPlanData> plans,
  required List<PlannedCigaretteData> plannedCigarettes,
  required List<SmokingEventData> smokingEvents,
}) {
  final today = DateTime(now.year, now.month, now.day);
  final firstDay = today.subtract(const Duration(days: 6));
  final planById = {for (final plan in plans) plan.id: plan};
  final records = <DateTime, _MutableDailyRecord>{
    for (var offset = 0; offset < 7; offset++)
      firstDay.add(Duration(days: offset)): _MutableDailyRecord(
        date: firstDay.add(Duration(days: offset)),
      ),
  };
  final triggerCounts = <String, int>{};

  for (final plan in plans) {
    final date = _day(plan.date);
    final record = records[date];
    if (record != null) {
      record.hasPlan = true;
      record.planned += plan.targetCigarettes;
    }
  }

  for (final cigarette in plannedCigarettes) {
    final plan = planById[cigarette.planId];
    if (plan == null) {
      continue;
    }
    final record = records[_day(plan.date)];
    if (record == null) {
      continue;
    }
    if (cigarette.status == CigaretteStatus.smoked) {
      record.plannedSmoked++;
    } else if (cigarette.status == CigaretteStatus.skipped) {
      record.missed++;
    } else if (cigarette.status == CigaretteStatus.pendingConfirmation) {
      record.pendingConfirmation++;
    } else if (cigarette.status == CigaretteStatus.scheduled) {
      record.scheduled++;
    }
  }

  for (final event in smokingEvents) {
    if (event.planned) {
      continue;
    }
    final record = records[_day(event.timestamp)];
    if (record == null) {
      continue;
    }
    record.unplannedSmoked++;
    final trigger = event.trigger.trim();
    if (trigger.isNotEmpty) {
      triggerCounts[trigger] = (triggerCounts[trigger] ?? 0) + 1;
    }
  }

  final topTrigger = triggerCounts.entries.fold<MapEntry<String, int>?>(
    null,
    (current, entry) =>
        current == null || entry.value > current.value ? entry : current,
  );
  return RecordsAnalytics(
    records: records.values.map((record) => record.toImmutable()).toList(),
    topUnplannedTrigger: topTrigger?.key,
  );
}

DateTime _day(DateTime date) => DateTime(date.year, date.month, date.day);

class _MutableDailyRecord {
  _MutableDailyRecord({required this.date});

  final DateTime date;
  bool hasPlan = false;
  int scheduled = 0;
  int planned = 0;
  int plannedSmoked = 0;
  int unplannedSmoked = 0;
  int missed = 0;
  int pendingConfirmation = 0;

  DailySmokingRecord toImmutable() {
    return DailySmokingRecord(
      date: date,
      planned: planned,
      plannedSmoked: plannedSmoked,
      unplannedSmoked: unplannedSmoked,
      missed: missed,
      pendingConfirmation: pendingConfirmation,
      hasPlan: hasPlan,
      scheduled: scheduled,
    );
  }
}
