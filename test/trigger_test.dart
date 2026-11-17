import 'dart:io';

import 'package:drift/drift.dart' as drift;
import 'package:drift/native.dart';
import 'package:dropit/core/data/local_data_backup.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/domain/trigger.dart';
import 'package:flutter_test/flutter_test.dart';

import 'migration_v9_test.dart' show v8UserProfile;

void main() {
  group('catalogue', () {
    test('cravings offer every trigger except craving itself', () {
      expect(Trigger.forSmokes, contains(Trigger.craving));
      expect(Trigger.forCravings, isNot(contains(Trigger.craving)));
      expect(Trigger.forCravings, hasLength(Trigger.values.length - 1));
    });

    test('keys round-trip and nothing else parses', () {
      for (final t in Trigger.values) {
        expect(Trigger.fromKey(t.key), t);
      }
      expect(Trigger.fromKey(''), isNull);
      expect(Trigger.fromKey('Stress'), isNull);
    });
  });

  group('legacy upgrade', () {
    test('maps the old English and Spanish labels to keys', () {
      expect(upgradeLegacyTrigger('After a meal').key, 'after_meal');
      expect(upgradeLegacyTrigger('Después de comer').key, 'after_meal');
      expect(upgradeLegacyTrigger('Situación social').key, 'social');
      expect(upgradeLegacyTrigger('Hábito').key, 'habit');
      expect(upgradeLegacyTrigger('Otro').key, 'other');
      expect(upgradeLegacyTrigger('Craving').key, 'craving');
    });

    test('keeps empty and existing keys as they are', () {
      expect(upgradeLegacyTrigger(''), (key: '', unrecognized: null));
      expect(upgradeLegacyTrigger('coffee'), (
        key: 'coffee',
        unrecognized: null,
      ));
    });

    test('turns anything else into other and hands back the text', () {
      expect(upgradeLegacyTrigger(' Argument with boss '), (
        key: 'other',
        unrecognized: 'Argument with boss',
      ));
      expect(notesWithLegacyTrigger('', 'X'), 'X');
      expect(notesWithLegacyTrigger('felt bad', 'X'), 'felt bad\nX');
      expect(notesWithLegacyTrigger('felt bad', null), 'felt bad');
    });
  });

  test(
    'schema v8 stores keys and keeps unknown smoking triggers in notes',
    () async {
      final dir = await Directory.systemTemp.createTemp('dropit_v8');
      addTearDown(() => dir.delete(recursive: true));
      final file = File('${dir.path}/db.sqlite');

      // A v7 database: current tables, legacy trigger labels, user_version 7.
      final v7 = AppDatabase(NativeDatabase(file));
      for (final (trigger, notes) in [
        ('Stress', ''),
        ('Café', ''),
        ('Argument with boss', 'felt bad'),
        ('', ''),
      ]) {
        await v7.smokingEventDao.insertSmokingEvent(
          SmokingEventCompanion(
            trigger: drift.Value(trigger),
            notes: drift.Value(notes),
          ),
        );
      }
      for (final trigger in ['Aburrimiento', 'Unknown thing']) {
        await v7.cravingEventsDao.insertCravingEvent(
          CravingEventCompanion(trigger: drift.Value(trigger)),
        );
      }
      // user_profile as v7 had it, for the v9 step.
      await v7.customStatement('DROP TABLE user_profile');
      await v7.customStatement(v8UserProfile);
      await v7.customStatement('PRAGMA user_version = 7');
      await v7.close();

      final db = AppDatabase(NativeDatabase(file));
      addTearDown(db.close);
      final events = await db.smokingEventDao.getAllSmokingEvents();
      expect(events.map((e) => e.trigger), ['stress', 'coffee', 'other', '']);
      expect(events[2].notes, 'felt bad\nArgument with boss');
      expect(events[2].triggerKind, Trigger.other);
      final cravings = await db.cravingEventsDao.getAllCravingEvents();
      expect(cravings.map((c) => c.trigger), ['boredom', 'other']);
    },
  );

  test('a v2 backup imports with trigger keys', () async {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    const v2 = '''{
      "version": 2,
      "userProfiles": [], "dailyPlans": [], "plannedCigarettes": [],
      "mealSchedules": [], "fagerstromResults": [], "appSettings": [],
      "smokingEvents": [
        {"id": 1, "timestamp": "2026-10-01T09:00:00.000",
         "plannedCigaretteId": null, "trigger": "Estrés", "notes": ""},
        {"id": 2, "timestamp": "2026-10-01T10:00:00.000",
         "plannedCigaretteId": null, "trigger": "Gym", "notes": "n"}
      ],
      "cravingEvents": [
        {"id": 1, "timestamp": "2026-10-01T11:00:00.000", "intensity": 5,
         "trigger": "Después de comer", "resolved": true}
      ]
    }''';

    await LocalDataTransfer(database)
        .importBackup(LocalDataBackup.fromJson(v2));

    final events = await database.smokingEventDao.getAllSmokingEvents();
    expect(events.map((e) => e.trigger), ['stress', 'other']);
    expect(events[1].notes, 'n\nGym');
    expect(
      (await database.cravingEventsDao.getAllCravingEvents()).single.trigger,
      'after_meal',
    );
  });

  test('a v3 backup with a trigger that is not a key is rejected', () {
    expect(
      () => LocalDataBackup.fromJson('''{
        "version": 3,
        "userProfiles": [], "dailyPlans": [], "plannedCigarettes": [],
        "mealSchedules": [], "fagerstromResults": [], "appSettings": [],
        "cravingEvents": [],
        "smokingEvents": [
          {"id": 1, "timestamp": "2026-10-01T09:00:00.000",
           "plannedCigaretteId": null, "trigger": "Stress", "notes": ""}
        ]
      }'''),
      throwsFormatException,
    );
  });
}
