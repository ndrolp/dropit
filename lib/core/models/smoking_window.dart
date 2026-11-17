import 'package:flutter/material.dart' show TimeOfDay;

/// The part of one calendar day in which Planned cigarettes are placed
/// (see GLOSSARY.md). Times are minutes since midnight; the window never
/// crosses midnight (docs/adr/0003).
class SmokingWindow {
  const SmokingWindow({required this.firstMinute, required this.lastMinute});

  SmokingWindow.fromTimes({required TimeOfDay first, required TimeOfDay last})
    : this(firstMinute: _minuteOf(first), lastMinute: _minuteOf(last));

  /// Default first cigarette time (08:00); the profile table's column
  /// default too.
  static const defaultFirstMinute = 8 * 60;

  /// Default last cigarette time (22:30); the profile table's column
  /// default too.
  static const defaultLastMinute = 22 * 60 + 30;

  static const defaultWindow = SmokingWindow(
    firstMinute: defaultFirstMinute,
    lastMinute: defaultLastMinute,
  );

  final int firstMinute;
  final int lastMinute;

  TimeOfDay get firstTime => _timeOf(firstMinute);
  TimeOfDay get lastTime => _timeOf(lastMinute);

  SmokingWindow copyWith({TimeOfDay? firstTime, TimeOfDay? lastTime}) =>
      SmokingWindow(
        firstMinute: firstTime == null ? firstMinute : _minuteOf(firstTime),
        lastMinute: lastTime == null ? lastMinute : _minuteOf(lastTime),
      );

  /// Whether the last cigarette time comes after the first on the same day.
  bool get isValid =>
      firstMinute >= 0 && lastMinute < 24 * 60 && lastMinute > firstMinute;

  /// The rest of the window from [now], rounded up to the next half hour.
  SmokingWindow remainingFrom(DateTime now) {
    final nextHalfHour = ((now.hour * 60 + now.minute + 29) ~/ 30) * 30;
    return SmokingWindow(
      firstMinute: nextHalfHour > firstMinute ? nextHalfHour : firstMinute,
      lastMinute: lastMinute,
    );
  }

  /// The first cigarette time on [day]'s date.
  DateTime startOn(DateTime day) => _on(day, firstMinute);

  /// The last cigarette time on [day]'s date.
  DateTime endOn(DateTime day) => _on(day, lastMinute);

  static DateTime _on(DateTime day, int minute) =>
      DateTime(day.year, day.month, day.day).add(Duration(minutes: minute));

  static TimeOfDay _timeOf(int minute) =>
      TimeOfDay(hour: minute ~/ 60, minute: minute % 60);

  static int _minuteOf(TimeOfDay time) => time.hour * 60 + time.minute;

  @override
  bool operator ==(Object other) =>
      other is SmokingWindow &&
      other.firstMinute == firstMinute &&
      other.lastMinute == lastMinute;

  @override
  int get hashCode => Object.hash(firstMinute, lastMinute);
}
