import 'package:dropit/database/database.dart';
import 'package:dropit/domain/trigger.dart';
import 'package:dropit/domain/progress_ledger.dart';

export 'package:dropit/domain/progress_ledger.dart' show DailySmokingRecord;

/// The last seven days of the Progress ledger, as the Records page shows it.
class RecordsAnalytics {
  const RecordsAnalytics({
    required this.records,
    required this.topUnplannedTrigger,
  });

  final List<DailySmokingRecord> records;
  final Trigger? topUnplannedTrigger;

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
  required ProgressLedger ledger,
  required List<SmokingEventData> smokingEvents,
}) {
  final records = ledger.lastDays(7);
  final firstDay = records.first.date;
  final triggerCounts = <Trigger, int>{};
  for (final event in smokingEvents) {
    final trigger = event.triggerKind;
    if (event.planned ||
        trigger == null ||
        event.timestamp.isBefore(firstDay) ||
        event.timestamp.isAfter(ledger.today.add(const Duration(days: 1)))) {
      continue;
    }
    triggerCounts[trigger] = (triggerCounts[trigger] ?? 0) + 1;
  }
  final topTrigger = triggerCounts.entries.fold<MapEntry<Trigger, int>?>(
    null,
    (best, entry) => best == null || entry.value > best.value ? entry : best,
  );
  return RecordsAnalytics(
    records: records,
    topUnplannedTrigger: topTrigger?.key,
  );
}
