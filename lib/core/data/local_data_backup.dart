import 'dart:convert';

import 'package:drift/drift.dart' as drift;
import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/daily_plan.dart';
import 'package:dropit/database/tables/planed_cigarrete.dart';

class LocalDataBackup {
  const LocalDataBackup._(this._data);

  static const formatVersion = 1;
  final Map<String, Object?> _data;

  String encode() => const JsonEncoder.withIndent('  ').convert(_data);

  static LocalDataBackup fromJson(String source) {
    final decoded = jsonDecode(source);
    if (decoded is! Map<String, dynamic> ||
        decoded['version'] != formatVersion) {
      throw const FormatException('Unsupported backup format.');
    }
    for (final key in _tableKeys) {
      if (decoded[key] is! List) {
        throw FormatException('Missing or invalid $key.');
      }
    }
    _validateRows(decoded);
    return LocalDataBackup._(decoded);
  }

  static const _tableKeys = [
    'userProfiles',
    'dailyPlans',
    'plannedCigarettes',
    'smokingEvents',
    'cravingEvents',
    'mealSchedules',
    'fagerstromResults',
    'appSettings',
  ];

  static void _validateRows(Map<String, dynamic> value) {
    for (final row in value['userProfiles'] as List) {
      final v = _row(row, [
        'id',
        'cigarettesPerDay',
        'pricePerPack',
        'cigarettesPerPack',
        'firstCigarreteMinutes',
        'targetDate',
        'createdAt',
      ]);
      _typed(
        v,
        integers: [
          'id',
          'cigarettesPerDay',
          'cigarettesPerPack',
          'firstCigarreteMinutes',
        ],
        numbers: ['pricePerPack'],
        dates: ['createdAt', 'targetDate'],
        optionalStrings: ['currencyCode'],
      );
    }
    for (final row in value['dailyPlans'] as List) {
      final v = _row(row, ['id', 'date', 'targetCigarettes', 'status']);
      _typed(
        v,
        integers: ['id', 'targetCigarettes'],
        strings: ['status'],
        dates: ['date'],
      );
      if (!Status.values.any((value) => value.name == v['status'])) {
        throw const FormatException('Invalid daily plan status.');
      }
    }
    for (final row in value['plannedCigarettes'] as List) {
      final v = _row(row, [
        'id',
        'planId',
        'planedTime',
        'status',
        'notes',
        'actionReason',
        'actualTime',
      ]);
      _typed(
        v,
        integers: ['id', 'planId'],
        strings: ['status'],
        dates: ['planedTime', 'actualTime'],
        nullableStrings: ['notes', 'actionReason'],
      );
      final status = v['status'];
      if (!CigarreteStatus.values.any((value) => value.name == status)) {
        throw const FormatException('Invalid planned cigarette status.');
      }
    }
    for (final row in value['smokingEvents'] as List) {
      final v = _row(row, ['id', 'timestampt', 'planned', 'trigger', 'notes']);
      _typed(
        v,
        integers: ['id'],
        bools: ['planned'],
        strings: ['trigger', 'notes'],
        dates: ['timestampt'],
      );
    }
    for (final row in value['cravingEvents'] as List) {
      final v = _row(row, [
        'id',
        'timestamp',
        'intensity',
        'trigger',
        'resolved',
      ]);
      _typed(
        v,
        integers: ['id', 'intensity'],
        bools: ['resolved'],
        strings: ['trigger'],
        dates: ['timestamp'],
      );
    }
    for (final row in value['mealSchedules'] as List) {
      final v = _row(row, ['id', 'type', 'time', 'enabled']);
      _typed(
        v,
        integers: ['id'],
        numbers: ['time'],
        bools: ['enabled'],
        strings: ['type'],
      );
    }
    for (final row in value['fagerstromResults'] as List) {
      final v = _row(row, ['id', 'score', 'answers', 'completedAt']);
      _typed(
        v,
        integers: ['id', 'score'],
        strings: ['answers'],
        dates: ['completedAt'],
      );
    }
    for (final row in value['appSettings'] as List) {
      final v = _row(row, [
        'id',
        'remindersEnabled',
        'notificationsEnabled',
        'reminderTimeMinutes',
        'localeCode',
        'themeMode',
        'updatedAt',
      ]);
      _typed(
        v,
        integers: ['id', 'reminderTimeMinutes'],
        bools: ['remindersEnabled', 'notificationsEnabled'],
        dates: ['updatedAt'],
        nullableStrings: ['localeCode', 'themeMode'],
      );
    }
  }

  static Map<String, dynamic> _row(Object? value, List<String> keys) {
    if (value is! Map<String, dynamic> || !keys.every(value.containsKey)) {
      throw const FormatException('Invalid backup row.');
    }
    return value;
  }

  static void _typed(
    Map<String, dynamic> value, {
    List<String> integers = const [],
    List<String> numbers = const [],
    List<String> strings = const [],
    List<String> bools = const [],
    List<String> dates = const [],
    List<String> nullableStrings = const [],
    List<String> optionalStrings = const [],
  }) {
    if (integers.any((key) => value[key] is! int) ||
        numbers.any((key) => value[key] is! num) ||
        strings.any((key) => value[key] is! String) ||
        nullableStrings.any(
          (key) => value[key] != null && value[key] is! String,
        ) ||
        optionalStrings.any(
          (key) => value.containsKey(key) && value[key] is! String,
        ) ||
        bools.any((key) => value[key] is! bool) ||
        dates.any(
          (key) =>
              value[key] != null &&
              (value[key] is! String ||
                  DateTime.tryParse(value[key] as String) == null),
        )) {
      throw const FormatException('Invalid backup value.');
    }
  }
}

class LocalDataTransfer {
  const LocalDataTransfer(this.database);

  final AppDatabase database;

  Future<LocalDataBackup> exportBackup() async {
    final profiles = await database.userProfileDao.getAllUserProfiles();
    final plans = await database.dailyPlanDao.getAllDailyPlans();
    final cigarettes = await database.planedCigarreteDao
        .getAllPlanedCigarretes();
    final events = await database.smokingEventDao.getAllSmokingEvents();
    final cravings = await database.cravingEventsDao.getAllCravingEvents();
    final meals = await database.mealScheduleDao.getAllMealSchedules();
    final fagerstrom = await database.fagerstromResultDao
        .getAllFagerstromResults();
    final settings = await database.appSettingsDao.getAllSettings();
    return LocalDataBackup._({
      'version': LocalDataBackup.formatVersion,
      'userProfiles': profiles
          .map(
            (v) => {
              'id': v.id,
              'cigarettesPerDay': v.cigarettesPerDay,
              'pricePerPack': v.pricePerPack,
              'currencyCode': v.currencyCode,
              'cigarettesPerPack': v.cigarettesPerPack,
              'firstCigarreteMinutes': v.firstCigarreteMinutes,
              'targetDate': v.targetDate?.toIso8601String(),
              'createdAt': v.createdAt.toIso8601String(),
            },
          )
          .toList(),
      'dailyPlans': plans
          .map(
            (v) => {
              'id': v.id,
              'date': v.date.toIso8601String(),
              'targetCigarettes': v.targetCigarettes,
              'status': v.status.name,
            },
          )
          .toList(),
      'plannedCigarettes': cigarettes
          .map(
            (v) => {
              'id': v.id,
              'planId': v.planId,
              'planedTime': v.planedTime.toIso8601String(),
              'status': v.status.name,
              'notes': v.notes,
              'actionReason': v.actionReason,
              'actualTime': v.actualTime?.toIso8601String(),
            },
          )
          .toList(),
      'smokingEvents': events
          .map(
            (v) => {
              'id': v.id,
              'timestampt': v.timestampt.toIso8601String(),
              'planned': v.planned,
              'trigger': v.trigger,
              'notes': v.notes,
            },
          )
          .toList(),
      'cravingEvents': cravings
          .map(
            (v) => {
              'id': v.id,
              'timestamp': v.timestamp.toIso8601String(),
              'intensity': v.intensity,
              'trigger': v.trigger,
              'resolved': v.resolved,
            },
          )
          .toList(),
      'mealSchedules': meals
          .map(
            (v) => {
              'id': v.id,
              'type': v.type,
              'time': v.time,
              'enabled': v.enabled,
            },
          )
          .toList(),
      'fagerstromResults': fagerstrom
          .map(
            (v) => {
              'id': v.id,
              'score': v.score,
              'answers': v.answers,
              'completedAt': v.completedAt.toIso8601String(),
            },
          )
          .toList(),
      'appSettings': settings
          .map(
            (v) => {
              'id': v.id,
              'remindersEnabled': v.remindersEnabled,
              'notificationsEnabled': v.notificationsEnabled,
              'reminderTimeMinutes': v.reminderTimeMinutes,
              'localeCode': v.localeCode,
              'themeMode': v.themeMode,
              'updatedAt': v.updatedAt.toIso8601String(),
            },
          )
          .toList(),
    });
  }

  Future<void> importBackup(
    LocalDataBackup backup,
  ) => database.transaction(() async {
    final data = backup._data;
    await _deleteAll();
    for (final row in data['userProfiles']! as List) {
      final v = row as Map<String, dynamic>;
      await database
          .into(database.userProfile)
          .insert(
            UserProfileCompanion.insert(
              id: drift.Value(v['id'] as int),
              cigarettesPerDay: drift.Value(v['cigarettesPerDay'] as int),
              pricePerPack: drift.Value((v['pricePerPack'] as num).toDouble()),
              currencyCode: drift.Value(v['currencyCode'] as String? ?? 'EUR'),
              cigarettesPerPack: drift.Value(v['cigarettesPerPack'] as int),
              firstCigarreteMinutes: drift.Value(
                v['firstCigarreteMinutes'] as int,
              ),
              targetDate: drift.Value(_date(v['targetDate'])),
              createdAt: drift.Value(_date(v['createdAt'])!),
            ),
          );
    }
    for (final row in data['dailyPlans']! as List) {
      final v = row as Map<String, dynamic>;
      await database
          .into(database.dailyPlan)
          .insert(
            DailyPlanCompanion.insert(
              id: drift.Value(v['id'] as int),
              date: drift.Value(_date(v['date'])!),
              targetCigarettes: drift.Value(v['targetCigarettes'] as int),
              status: Status.values.byName(v['status'] as String),
            ),
          );
    }
    for (final row in data['plannedCigarettes']! as List) {
      final v = row as Map<String, dynamic>;
      await database
          .into(database.planedCigarrete)
          .insert(
            PlanedCigarreteCompanion.insert(
              id: drift.Value(v['id'] as int),
              planId: v['planId'] as int,
              planedTime: _date(v['planedTime'])!,
              status: CigarreteStatus.values.byName(v['status'] as String),
              notes: drift.Value(v['notes'] as String?),
              actionReason: drift.Value(v['actionReason'] as String?),
              actualTime: drift.Value(_date(v['actualTime'])),
            ),
          );
    }
    for (final row in data['smokingEvents']! as List) {
      final v = row as Map<String, dynamic>;
      await database
          .into(database.smokingEvent)
          .insert(
            SmokingEventCompanion.insert(
              id: drift.Value(v['id'] as int),
              timestampt: drift.Value(_date(v['timestampt'])!),
              planned: drift.Value(v['planned'] as bool),
              trigger: drift.Value(v['trigger'] as String),
              notes: drift.Value(v['notes'] as String),
            ),
          );
    }
    for (final row in data['cravingEvents']! as List) {
      final v = row as Map<String, dynamic>;
      await database
          .into(database.cravingEvent)
          .insert(
            CravingEventCompanion.insert(
              id: drift.Value(v['id'] as int),
              timestamp: drift.Value(_date(v['timestamp'])!),
              intensity: drift.Value(v['intensity'] as int),
              trigger: drift.Value(v['trigger'] as String),
              resolved: drift.Value(v['resolved'] as bool),
            ),
          );
    }
    for (final row in data['mealSchedules']! as List) {
      final v = row as Map<String, dynamic>;
      await database
          .into(database.mealSchedule)
          .insert(
            MealScheduleCompanion.insert(
              id: drift.Value(v['id'] as int),
              type: drift.Value(v['type'] as String),
              time: drift.Value((v['time'] as num).toDouble()),
              enabled: drift.Value(v['enabled'] as bool),
            ),
          );
    }
    for (final row in data['fagerstromResults']! as List) {
      final v = row as Map<String, dynamic>;
      await database
          .into(database.fagerstromResult)
          .insert(
            FagerstromResultCompanion.insert(
              id: drift.Value(v['id'] as int),
              score: drift.Value(v['score'] as int),
              answers: drift.Value(v['answers'] as String),
              completedAt: drift.Value(_date(v['completedAt'])!),
            ),
          );
    }
    for (final row in data['appSettings']! as List) {
      final v = row as Map<String, dynamic>;
      await database
          .into(database.appSettings)
          .insert(
            AppSettingsCompanion.insert(
              id: drift.Value(v['id'] as int),
              remindersEnabled: drift.Value(v['remindersEnabled'] as bool),
              notificationsEnabled: drift.Value(
                v['notificationsEnabled'] as bool,
              ),
              reminderTimeMinutes: drift.Value(v['reminderTimeMinutes'] as int),
              localeCode: drift.Value(v['localeCode'] as String?),
              themeMode: drift.Value(v['themeMode'] as String?),
              updatedAt: drift.Value(_date(v['updatedAt'])!),
            ),
          );
    }
  });

  Future<void> deleteAll() => database.transaction(_deleteAll);
  Future<void> _deleteAll() async {
    await database.delete(database.planedCigarrete).go();
    await database.delete(database.dailyPlan).go();
    await database.delete(database.smokingEvent).go();
    await database.delete(database.cravingEvent).go();
    await database.delete(database.mealSchedule).go();
    await database.delete(database.fagerstromResult).go();
    await database.delete(database.userProfile).go();
    await database.delete(database.appSettings).go();
  }

  static DateTime? _date(Object? value) =>
      value == null ? null : DateTime.tryParse(value as String);
}
