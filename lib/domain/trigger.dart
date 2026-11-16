import 'package:dropit/database/database.dart';
import 'package:dropit/l10n/app_localizations.dart';

/// A situation the user names as the cause of a Smoking event or Craving
/// (see GLOSSARY.md). Stored by [key]; an empty string means none chosen.
enum Trigger {
  afterMeal('after_meal'),
  stress('stress'),
  boredom('boredom'),
  social('social'),
  coffee('coffee'),
  alcohol('alcohol'),
  work('work'),
  habit('habit'),
  craving('craving'),
  other('other');

  const Trigger(this.key);

  /// Stable value stored in the database and backups; never translated.
  final String key;

  /// What a Smoking event can be attributed to.
  static const forSmokes = values;

  /// What a Craving can be attributed to: a craving is not its own cause.
  static final forCravings = [
    for (final t in values)
      if (t != craving) t,
  ];

  /// Null for '' (none chosen) and for anything that is not a key.
  static Trigger? fromKey(String key) =>
      values.where((t) => t.key == key).firstOrNull;

  String label(AppLocalizations l10n) => switch (this) {
    afterMeal => l10n.afterMeal,
    stress => l10n.stress,
    boredom => l10n.boredom,
    social => l10n.socialSituation,
    coffee => l10n.coffee,
    alcohol => l10n.alcohol,
    work => l10n.work,
    habit => l10n.habit,
    craving => l10n.craving,
    other => l10n.other,
  };
}

extension SmokingEventTrigger on SmokingEventData {
  Trigger? get triggerKind => Trigger.fromKey(trigger);
}

extension CravingEventTrigger on CravingEventData {
  Trigger? get triggerKind => Trigger.fromKey(trigger);
}

/// The trigger lists the app stored verbatim before schema v8 / backup v3:
/// English on the cigarette page, Spanish on the craving page.
const _legacyLabels = {
  'After a meal': Trigger.afterMeal,
  'Después de comer': Trigger.afterMeal,
  'Stress': Trigger.stress,
  'Estrés': Trigger.stress,
  'Boredom': Trigger.boredom,
  'Aburrimiento': Trigger.boredom,
  'Social situation': Trigger.social,
  'Situación social': Trigger.social,
  'Coffee': Trigger.coffee,
  'Café': Trigger.coffee,
  'Alcohol': Trigger.alcohol,
  'Work': Trigger.work,
  'Trabajo': Trigger.work,
  'Habit': Trigger.habit,
  'Hábito': Trigger.habit,
  'Craving': Trigger.craving,
  'Other': Trigger.other,
  'Otro': Trigger.other,
};

/// Upgrade of one stored legacy trigger. [key] is what to store ('' stays
/// ''); [unrecognized] is the original text when it had to become `other`,
/// so callers that can keep it (Smoking event notes) do.
({String key, String? unrecognized}) upgradeLegacyTrigger(String stored) {
  final text = stored.trim();
  if (text.isEmpty) return (key: '', unrecognized: null);
  final known = Trigger.fromKey(text) ?? _legacyLabels[text];
  return known != null
      ? (key: known.key, unrecognized: null)
      : (key: Trigger.other.key, unrecognized: text);
}

/// Appends an unrecognized legacy trigger to existing notes.
String notesWithLegacyTrigger(String notes, String? unrecognized) =>
    unrecognized == null
    ? notes
    : [if (notes.trim().isNotEmpty) notes.trim(), unrecognized].join('\n');
