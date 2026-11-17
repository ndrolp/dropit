import 'package:dropit/core/models/daily_plan_taper.dart';
import 'package:dropit/core/models/planner_advice.dart';
import 'package:dropit/core/models/smoking_window.dart';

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

  /// The Daily plan's target, kept even when fewer [slots] fit the
  /// Smoking window.
  final int targetCigarettes;

  /// As many Planned cigarettes as fit, up to [targetCigarettes].
  final List<PlannedCigaretteSlot> slots;
}

class AdaptivePlanScheduler {
  /// How many days of Cravings and Smoking events shape the plan.
  static const historyDays = 14;
  static const _strongCraving = 7;
  static const _slotInterval = Duration(minutes: 30);
  static const _mealBuffer = Duration(minutes: 30);
  static const _afterMealWindow = Duration(minutes: 90);
  static const _patternWindow = Duration(minutes: 45);

  const AdaptivePlanScheduler();

  AdaptivePlanSchedule createSchedule({
    required DateTime date,
    required int baselineCigarettes,
    required int fagerstromScore,
    required SmokingWindow window,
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
    final (cravings: recentCravings, smokingEvents: recentSmokingEvents) =
        _recentHistory(date, cravings, smokingEvents);
    final startMinute = window.firstMinute;
    final endMinute = window.lastMinute;
    final candidates = _candidates(
      date: date,
      startMinute: startMinute,
      endMinute: endMinute,
      mealTimes: mealTimes,
    );
    final count = _clampInt(target, 0, candidates.length);
    final slots = <PlannedCigaretteSlot>[];

    for (var index = 0; index < count; index++) {
      final start = index * candidates.length ~/ count;
      final end = (index + 1) * candidates.length ~/ count;
      final idealMinute =
          startMinute +
          ((index + 1) * (endMinute - startMinute) ~/ (count + 1));
      final candidate = candidates
          .sublist(start, end)
          .reduce(
            (best, next) =>
                _score(next, idealMinute, recentCravings, recentSmokingEvents) >
                    _score(
                      best,
                      idealMinute,
                      recentCravings,
                      recentSmokingEvents,
                    )
                ? next
                : best,
          );

      slots.add(
        PlannedCigaretteSlot(
          time: candidate,
          notes: _adviceAt(
            candidate: candidate,
            cravings: recentCravings,
            smokingEvents: recentSmokingEvents,
            mealTimes: mealTimes,
          ),
        ),
      );
    }

    return AdaptivePlanSchedule(targetCigarettes: target, slots: slots);
  }

  /// The Advice for a Planned cigarette at [time], from the same rules and
  /// [historyDays] of history as [createSchedule]. Use it whenever a Planned
  /// cigarette gets a new time.
  String adviceFor({
    required DateTime time,
    required List<CravingPattern> cravings,
    required List<DateTime> smokingEvents,
    required List<DateTime> mealTimes,
  }) {
    final recent = _recentHistory(time, cravings, smokingEvents);
    return _adviceAt(
      candidate: time,
      cravings: recent.cravings,
      smokingEvents: recent.smokingEvents,
      mealTimes: mealTimes,
    );
  }

  /// The Cravings and Smoking events in the [historyDays] before [date]'s
  /// day.
  static ({List<CravingPattern> cravings, List<DateTime> smokingEvents})
  _recentHistory(
    DateTime date,
    List<CravingPattern> cravings,
    List<DateTime> smokingEvents,
  ) {
    final historyEnd = DateTime(date.year, date.month, date.day);
    final historyStart = historyEnd.subtract(const Duration(days: historyDays));
    bool isRecent(DateTime time) =>
        !time.isBefore(historyStart) && time.isBefore(historyEnd);
    return (
      cravings: [
        for (final craving in cravings)
          if (isRecent(craving.timestamp)) craving,
      ],
      smokingEvents: smokingEvents.where(isRecent).toList(),
    );
  }

  /// A first Daily plan's target; callers pass [targetCigarettes] to taper
  /// from earlier Daily plans (see [taperedTarget]).
  int _targetCigarettes({
    required int baselineCigarettes,
    required int fagerstromScore,
  }) => taperedTarget(
    baseline: _clampInt(baselineCigarettes, 0, 100),
    fagerstromScore: fagerstromScore,
  );

  List<DateTime> _candidates({
    required DateTime date,
    required int startMinute,
    required int endMinute,
    required List<DateTime> mealTimes,
  }) {
    final day = DateTime(date.year, date.month, date.day);
    return [
      for (
        var minute = startMinute;
        minute <= endMinute;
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

  /// The single Advice for a Planned cigarette: the first matching rule
  /// wins, or none.
  String _adviceAt({
    required DateTime candidate,
    required List<CravingPattern> cravings,
    required List<DateTime> smokingEvents,
    required List<DateTime> mealTimes,
  }) {
    final strongCravings = cravings
        .where(
          (item) =>
              item.intensity >= _strongCraving &&
              _isNear(candidate, item.timestamp),
        )
        .length;
    if (strongCravings >= 2) {
      return PlannerAdvice.highCraving;
    }
    if (_isAfterMeal(candidate, mealTimes)) {
      return PlannerAdvice.afterMeal;
    }
    final smokingDays = smokingEvents
        .where((event) => _isNear(candidate, event))
        .map((event) => DateTime(event.year, event.month, event.day))
        .toSet()
        .length;
    if (smokingDays * 2 >= historyDays) {
      return PlannerAdvice.usualSmokingTime;
    }
    return '';
  }

  bool _isAfterMeal(DateTime candidate, List<DateTime> mealTimes) {
    return mealTimes.any((meal) {
      final sinceMeal = candidate.difference(_onDate(meal, candidate));
      return sinceMeal > Duration.zero && sinceMeal <= _afterMealWindow;
    });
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
