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
  /// How many days of Cravings and Smoking events shape the plan.
  static const historyDays = 14;
  static const _strongCraving = 7;
  static const _slotInterval = Duration(minutes: 30);
  static const _mealBuffer = Duration(minutes: 30);
  static const _afterMealWindow = Duration(minutes: 90);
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
          date: date,
          baselineCigarettes: baselineCigarettes,
          fagerstromScore: fagerstromScore,
          smokingEvents: smokingEvents,
        );
    final isRecent = _inHistoryOf(date);
    final recentCravings = [
      for (final craving in cravings)
        if (isRecent(craving.timestamp)) craving,
    ];
    final recentSmokingEvents = smokingEvents.where(isRecent).toList();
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
          notes: _notesFor(
            candidate: candidate,
            cravings: recentCravings,
            smokingEvents: recentSmokingEvents,
            mealTimes: mealTimes,
          ),
        ),
      );
    }

    return AdaptivePlanSchedule(targetCigarettes: count, slots: slots);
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
    final isRecent = _inHistoryOf(time);
    return _notesFor(
      candidate: time,
      cravings: [
        for (final craving in cravings)
          if (isRecent(craving.timestamp)) craving,
      ],
      smokingEvents: smokingEvents.where(isRecent).toList(),
      mealTimes: mealTimes,
    );
  }

  /// Whether a time falls in the [historyDays] before [date]'s day.
  static bool Function(DateTime) _inHistoryOf(DateTime date) {
    final historyEnd = DateTime(date.year, date.month, date.day);
    final historyStart = historyEnd.subtract(const Duration(days: historyDays));
    return (time) => !time.isBefore(historyStart) && time.isBefore(historyEnd);
  }

  int _targetCigarettes({
    required DateTime date,
    required int baselineCigarettes,
    required int fagerstromScore,
    required List<DateTime> smokingEvents,
  }) {
    final baseline = _clampInt(baselineCigarettes, 0, 100);
    final reduction = switch (fagerstromScore) {
      <= 2 => 3,
      <= 5 => 2,
      _ => 1,
    };
    var target = _clampInt(baseline - reduction, 0, baseline);
    final periodStart = DateTime(
      date.year,
      date.month,
      date.day,
    ).subtract(const Duration(days: 7));
    final recentEvents = smokingEvents
        .where((event) => !event.isBefore(periodStart) && event.isBefore(date))
        .toList();

    if (recentEvents.isEmpty) {
      return target;
    }

    final activeDays = recentEvents
        .map((event) => DateTime(event.year, event.month, event.day))
        .toSet()
        .length;
    final recentDailyAverage = recentEvents.length / activeDays;

    if (recentDailyAverage > baseline) {
      target = _clampInt(target + 1, 0, baseline);
    } else if (recentDailyAverage <= target - 1) {
      target = _clampInt(target - 1, 0, baseline);
    }

    return target;
  }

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

  /// The single Advice for a Planned cigarette: the first matching rule
  /// wins, or none.
  String _notesFor({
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
