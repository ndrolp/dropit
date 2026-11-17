import 'package:dropit/core/models/daily_plan_taper.dart';
import 'package:dropit/core/models/planner_advice.dart';

class CravingPattern {
  const CravingPattern({required this.timestamp, required this.intensity});

  final DateTime timestamp;
  final int intensity;
}

class PlannedCigaretteSlot {
  const PlannedCigaretteSlot({required this.time, required this.notes});

  final DateTime time;
  final String notes;
}

class AdaptivePlanSchedule {
  const AdaptivePlanSchedule({
    required this.targetCigarettes,
    required this.slots,
  });

  final int targetCigarettes;
  final List<PlannedCigaretteSlot> slots;
}

class AdaptivePlanScheduler {
  static const _slotInterval = Duration(minutes: 30);
  static const _mealBuffer = Duration(minutes: 30);
  static const _patternWindow = Duration(minutes: 45);
  static const _earliestMinute = 5 * 60 + 30;
  static const _latestMinute = 23 * 60 + 30;

  const AdaptivePlanScheduler();

  AdaptivePlanSchedule createSchedule({
    required DateTime date,
    required int baselineCigarettes,
    required int fagerstromScore,
    required int firstCigaretteMinutes,
    required List<CravingPattern> cravings,
    required List<DateTime> smokingEvents,
    required List<DateTime> mealTimes,
    int? targetCigarettes,
  }) {
    final target =
        targetCigarettes ??
        _targetCigarettes(
          baselineCigarettes: baselineCigarettes,
          fagerstromScore: fagerstromScore,
        );
    final startMinute = _clampInt(
      firstCigaretteMinutes,
      _earliestMinute,
      _latestMinute,
    );
    final candidates = _candidates(
      date: date,
      startMinute: startMinute,
      mealTimes: mealTimes,
    );
    final count = _clampInt(target, 0, candidates.length);
    final slots = <PlannedCigaretteSlot>[];

    for (var index = 0; index < count; index++) {
      final start = index * candidates.length ~/ count;
      final end = (index + 1) * candidates.length ~/ count;
      final idealMinute =
          startMinute +
          ((index + 1) * (_latestMinute - startMinute) ~/ (count + 1));
      final candidate = candidates
          .sublist(start, end)
          .reduce(
            (best, next) =>
                _score(next, idealMinute, cravings, smokingEvents) >
                    _score(best, idealMinute, cravings, smokingEvents)
                ? next
                : best,
          );

      slots.add(
        PlannedCigaretteSlot(
          time: candidate,
          notes: _notesFor(
            candidate: candidate,
            idealMinute: idealMinute,
            cravings: cravings,
            smokingEvents: smokingEvents,
            mealTimes: mealTimes,
          ),
        ),
      );
    }

    return AdaptivePlanSchedule(targetCigarettes: count, slots: slots);
  }

  /// A first Daily plan's target; callers pass [targetCigarettes] to taper
  /// from earlier Daily plans (see [taperedTarget]).
  int _targetCigarettes({
    required int baselineCigarettes,
    required int fagerstromScore,
  }) => taperedTarget(
    baseline: _clampInt(baselineCigarettes, 0, 100),
    fagerstromScore: fagerstromScore,
    previousPlans: const [],
  );

  List<DateTime> _candidates({
    required DateTime date,
    required int startMinute,
    required List<DateTime> mealTimes,
  }) {
    final day = DateTime(date.year, date.month, date.day);
    return [
      for (
        var minute = startMinute;
        minute <= _latestMinute;
        minute += _slotInterval.inMinutes
      )
        if (!_isInMealBuffer(day.add(Duration(minutes: minute)), mealTimes))
          day.add(Duration(minutes: minute)),
    ];
  }

  int _score(
    DateTime candidate,
    int idealMinute,
    List<CravingPattern> cravings,
    List<DateTime> smokingEvents,
  ) {
    final cravingScore = cravings
        .where((craving) => _isNear(candidate, craving.timestamp))
        .fold<int>(
          0,
          (score, craving) => score + _clampInt(craving.intensity, 0, 10),
        );
    final smokingScore = smokingEvents
        .where((event) => _isNear(candidate, event))
        .length;
    final distancePenalty =
        (candidate.hour * 60 + candidate.minute - idealMinute).abs();

    return cravingScore * 20 + smokingScore * 10 - distancePenalty;
  }

  String _notesFor({
    required DateTime candidate,
    required int idealMinute,
    required List<CravingPattern> cravings,
    required List<DateTime> smokingEvents,
    required List<DateTime> mealTimes,
  }) {
    final craving = cravings
        .where((item) => _isNear(candidate, item.timestamp))
        .fold<int?>(null, (highest, item) {
          if (highest == null || item.intensity > highest) {
            return item.intensity;
          }
          return highest;
        });
    final notes = <String>[];

    if (craving != null && craving >= 7) {
      notes.add(PlannerAdvice.highCraving);
    }
    final matchingSmokingEvents = smokingEvents
        .where((event) => _isNear(candidate, event))
        .length;
    if (matchingSmokingEvents >= 2) {
      notes.add(PlannerAdvice.usualSmokingTime);
    }
    final ideal = DateTime(
      candidate.year,
      candidate.month,
      candidate.day,
      0,
      idealMinute,
    );
    if (_isInMealBuffer(ideal, mealTimes)) {
      notes.add(PlannerAdvice.mealBuffer);
    }
    return notes.join('\n');
  }

  bool _isInMealBuffer(DateTime candidate, List<DateTime> mealTimes) {
    return mealTimes.any(
      (meal) =>
          candidate.difference(_onDate(meal, candidate)).abs() <= _mealBuffer,
    );
  }

  bool _isNear(DateTime candidate, DateTime pattern) {
    final sameTime = DateTime(
      candidate.year,
      candidate.month,
      candidate.day,
      pattern.hour,
      pattern.minute,
    );
    return candidate.difference(sameTime).abs() <= _patternWindow;
  }

  DateTime _onDate(DateTime time, DateTime date) {
    return DateTime(date.year, date.month, date.day, time.hour, time.minute);
  }

  int _clampInt(int value, int min, int max) => value.clamp(min, max);
}
