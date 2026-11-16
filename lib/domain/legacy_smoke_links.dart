/// One-off upgrade logic for data written before Smoking events linked to
/// their Planned cigarette (schema v7, backup format v2; docs/adr/0001).
///
/// Legacy data marked planned smokes with a boolean and set the Planned
/// cigarette's `actualTime` to the event time. This recovers the link and
/// lists smoked Planned cigarettes that never got a Smoking event.
library;

class LegacySmokedCigarette {
  const LegacySmokedCigarette({
    required this.id,
    required this.plannedTime,
    this.actualTime,
  });

  final int id;
  final DateTime plannedTime;
  final DateTime? actualTime;

  DateTime get smokedAt => actualTime ?? plannedTime;
}

class LegacyPlannedEvent {
  const LegacyPlannedEvent({required this.id, required this.timestamp});

  final int id;
  final DateTime timestamp;
}

class LegacySmokeLinks {
  const LegacySmokeLinks({required this.links, required this.backfill});

  /// Smoking event id → Planned cigarette id.
  final Map<int, int> links;

  /// Smoked Planned cigarettes with no Smoking event, and when to time one.
  final List<({int cigaretteId, DateTime at})> backfill;
}

/// Links each legacy planned event to at most one smoked Planned cigarette:
/// first on an exact `actualTime` match, then to the nearest unlinked smoked
/// cigarette on the same day. Planned events left unmatched stay unlinked.
LegacySmokeLinks linkLegacyPlannedSmokes({
  required List<LegacySmokedCigarette> smokedCigarettes,
  required List<LegacyPlannedEvent> plannedEvents,
}) {
  final unlinked = {for (final c in smokedCigarettes) c.id: c};
  final events = [...plannedEvents]
    ..sort((a, b) => a.timestamp.compareTo(b.timestamp));
  final links = <int, int>{};

  for (final event in events) {
    final exact = unlinked.values
        .where((c) => c.actualTime == event.timestamp)
        .firstOrNull;
    if (exact != null) {
      links[event.id] = exact.id;
      unlinked.remove(exact.id);
    }
  }

  for (final event in events.where((e) => !links.containsKey(e.id))) {
    final sameDay =
        unlinked.values
            .where((c) => _sameDay(c.smokedAt, event.timestamp))
            .toList()
          ..sort((a, b) => _distance(a, event).compareTo(_distance(b, event)));
    if (sameDay.isNotEmpty) {
      links[event.id] = sameDay.first.id;
      unlinked.remove(sameDay.first.id);
    }
  }

  final backfill = [
    for (final c in unlinked.values) (cigaretteId: c.id, at: c.smokedAt),
  ]..sort((a, b) => a.at.compareTo(b.at));
  return LegacySmokeLinks(links: links, backfill: backfill);
}

Duration _distance(LegacySmokedCigarette c, LegacyPlannedEvent e) =>
    c.smokedAt.difference(e.timestamp).abs();

bool _sameDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;
