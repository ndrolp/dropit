/// The part of one calendar day in which Planned cigarettes are placed
/// (see GLOSSARY.md). Times are minutes since midnight; the window never
/// crosses midnight (docs/adr/0003).
class SmokingWindow {
  const SmokingWindow({required this.firstMinute, required this.lastMinute});

  static const defaultWindow = SmokingWindow(
    firstMinute: 8 * 60,
    lastMinute: 22 * 60 + 30,
  );

  final int firstMinute;
  final int lastMinute;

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

  /// The last cigarette time on [day]'s date.
  DateTime endOn(DateTime day) =>
      DateTime(day.year, day.month, day.day).add(Duration(minutes: lastMinute));

  @override
  bool operator ==(Object other) =>
      other is SmokingWindow &&
      other.firstMinute == firstMinute &&
      other.lastMinute == lastMinute;

  @override
  int get hashCode => Object.hash(firstMinute, lastMinute);
}
