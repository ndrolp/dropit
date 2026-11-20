// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $CravingEventTable extends CravingEvent
    with TableInfo<$CravingEventTable, CravingEventData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CravingEventTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _timestampMeta = const VerificationMeta(
    'timestamp',
  );
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
    'timestamp',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _intensityMeta = const VerificationMeta(
    'intensity',
  );
  @override
  late final GeneratedColumn<int> intensity = GeneratedColumn<int>(
    'intensity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _triggerMeta = const VerificationMeta(
    'trigger',
  );
  @override
  late final GeneratedColumn<String> trigger = GeneratedColumn<String>(
    'trigger',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _resistedMeta = const VerificationMeta(
    'resisted',
  );
  @override
  late final GeneratedColumn<bool> resisted = GeneratedColumn<bool>(
    'resolved',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("resolved" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    timestamp,
    intensity,
    trigger,
    resisted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'craving_event';
  @override
  VerificationContext validateIntegrity(
    Insertable<CravingEventData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('timestamp')) {
      context.handle(
        _timestampMeta,
        timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta),
      );
    }
    if (data.containsKey('intensity')) {
      context.handle(
        _intensityMeta,
        intensity.isAcceptableOrUnknown(data['intensity']!, _intensityMeta),
      );
    }
    if (data.containsKey('trigger')) {
      context.handle(
        _triggerMeta,
        trigger.isAcceptableOrUnknown(data['trigger']!, _triggerMeta),
      );
    }
    if (data.containsKey('resolved')) {
      context.handle(
        _resistedMeta,
        resisted.isAcceptableOrUnknown(data['resolved']!, _resistedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CravingEventData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CravingEventData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      timestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}timestamp'],
      )!,
      intensity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}intensity'],
      )!,
      trigger: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trigger'],
      )!,
      resisted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}resolved'],
      )!,
    );
  }

  @override
  $CravingEventTable createAlias(String alias) {
    return $CravingEventTable(attachedDatabase, alias);
  }
}

class CravingEventData extends DataClass
    implements Insertable<CravingEventData> {
  final int id;
  final DateTime timestamp;
  final int intensity;
  final String trigger;

  /// Whether the Craving was Resisted; legacy SQL name `resolved`
  /// (docs/adr/0002).
  final bool resisted;
  const CravingEventData({
    required this.id,
    required this.timestamp,
    required this.intensity,
    required this.trigger,
    required this.resisted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['timestamp'] = Variable<DateTime>(timestamp);
    map['intensity'] = Variable<int>(intensity);
    map['trigger'] = Variable<String>(trigger);
    map['resolved'] = Variable<bool>(resisted);
    return map;
  }

  CravingEventCompanion toCompanion(bool nullToAbsent) {
    return CravingEventCompanion(
      id: Value(id),
      timestamp: Value(timestamp),
      intensity: Value(intensity),
      trigger: Value(trigger),
      resisted: Value(resisted),
    );
  }

  factory CravingEventData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CravingEventData(
      id: serializer.fromJson<int>(json['id']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
      intensity: serializer.fromJson<int>(json['intensity']),
      trigger: serializer.fromJson<String>(json['trigger']),
      resisted: serializer.fromJson<bool>(json['resisted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'timestamp': serializer.toJson<DateTime>(timestamp),
      'intensity': serializer.toJson<int>(intensity),
      'trigger': serializer.toJson<String>(trigger),
      'resisted': serializer.toJson<bool>(resisted),
    };
  }

  CravingEventData copyWith({
    int? id,
    DateTime? timestamp,
    int? intensity,
    String? trigger,
    bool? resisted,
  }) => CravingEventData(
    id: id ?? this.id,
    timestamp: timestamp ?? this.timestamp,
    intensity: intensity ?? this.intensity,
    trigger: trigger ?? this.trigger,
    resisted: resisted ?? this.resisted,
  );
  CravingEventData copyWithCompanion(CravingEventCompanion data) {
    return CravingEventData(
      id: data.id.present ? data.id.value : this.id,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      intensity: data.intensity.present ? data.intensity.value : this.intensity,
      trigger: data.trigger.present ? data.trigger.value : this.trigger,
      resisted: data.resisted.present ? data.resisted.value : this.resisted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CravingEventData(')
          ..write('id: $id, ')
          ..write('timestamp: $timestamp, ')
          ..write('intensity: $intensity, ')
          ..write('trigger: $trigger, ')
          ..write('resisted: $resisted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, timestamp, intensity, trigger, resisted);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CravingEventData &&
          other.id == this.id &&
          other.timestamp == this.timestamp &&
          other.intensity == this.intensity &&
          other.trigger == this.trigger &&
          other.resisted == this.resisted);
}

class CravingEventCompanion extends UpdateCompanion<CravingEventData> {
  final Value<int> id;
  final Value<DateTime> timestamp;
  final Value<int> intensity;
  final Value<String> trigger;
  final Value<bool> resisted;
  const CravingEventCompanion({
    this.id = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.intensity = const Value.absent(),
    this.trigger = const Value.absent(),
    this.resisted = const Value.absent(),
  });
  CravingEventCompanion.insert({
    this.id = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.intensity = const Value.absent(),
    this.trigger = const Value.absent(),
    this.resisted = const Value.absent(),
  });
  static Insertable<CravingEventData> custom({
    Expression<int>? id,
    Expression<DateTime>? timestamp,
    Expression<int>? intensity,
    Expression<String>? trigger,
    Expression<bool>? resisted,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (timestamp != null) 'timestamp': timestamp,
      if (intensity != null) 'intensity': intensity,
      if (trigger != null) 'trigger': trigger,
      if (resisted != null) 'resolved': resisted,
    });
  }

  CravingEventCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? timestamp,
    Value<int>? intensity,
    Value<String>? trigger,
    Value<bool>? resisted,
  }) {
    return CravingEventCompanion(
      id: id ?? this.id,
      timestamp: timestamp ?? this.timestamp,
      intensity: intensity ?? this.intensity,
      trigger: trigger ?? this.trigger,
      resisted: resisted ?? this.resisted,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    if (intensity.present) {
      map['intensity'] = Variable<int>(intensity.value);
    }
    if (trigger.present) {
      map['trigger'] = Variable<String>(trigger.value);
    }
    if (resisted.present) {
      map['resolved'] = Variable<bool>(resisted.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CravingEventCompanion(')
          ..write('id: $id, ')
          ..write('timestamp: $timestamp, ')
          ..write('intensity: $intensity, ')
          ..write('trigger: $trigger, ')
          ..write('resisted: $resisted')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _remindersEnabledMeta = const VerificationMeta(
    'remindersEnabled',
  );
  @override
  late final GeneratedColumn<bool> remindersEnabled = GeneratedColumn<bool>(
    'reminders_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("reminders_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _notificationsEnabledMeta =
      const VerificationMeta('notificationsEnabled');
  @override
  late final GeneratedColumn<bool> notificationsEnabled = GeneratedColumn<bool>(
    'notifications_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notifications_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _reminderTimeMinutesMeta =
      const VerificationMeta('reminderTimeMinutes');
  @override
  late final GeneratedColumn<int> reminderTimeMinutes = GeneratedColumn<int>(
    'reminder_time_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(20 * 60),
  );
  static const VerificationMeta _localeCodeMeta = const VerificationMeta(
    'localeCode',
  );
  @override
  late final GeneratedColumn<String> localeCode = GeneratedColumn<String>(
    'locale_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _themeModeMeta = const VerificationMeta(
    'themeMode',
  );
  @override
  late final GeneratedColumn<String> themeMode = GeneratedColumn<String>(
    'theme_mode',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _guidedTourSeenMeta = const VerificationMeta(
    'guidedTourSeen',
  );
  @override
  late final GeneratedColumn<bool> guidedTourSeen = GeneratedColumn<bool>(
    'guided_tour_seen',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("guided_tour_seen" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    remindersEnabled,
    notificationsEnabled,
    reminderTimeMinutes,
    localeCode,
    themeMode,
    guidedTourSeen,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('reminders_enabled')) {
      context.handle(
        _remindersEnabledMeta,
        remindersEnabled.isAcceptableOrUnknown(
          data['reminders_enabled']!,
          _remindersEnabledMeta,
        ),
      );
    }
    if (data.containsKey('notifications_enabled')) {
      context.handle(
        _notificationsEnabledMeta,
        notificationsEnabled.isAcceptableOrUnknown(
          data['notifications_enabled']!,
          _notificationsEnabledMeta,
        ),
      );
    }
    if (data.containsKey('reminder_time_minutes')) {
      context.handle(
        _reminderTimeMinutesMeta,
        reminderTimeMinutes.isAcceptableOrUnknown(
          data['reminder_time_minutes']!,
          _reminderTimeMinutesMeta,
        ),
      );
    }
    if (data.containsKey('locale_code')) {
      context.handle(
        _localeCodeMeta,
        localeCode.isAcceptableOrUnknown(data['locale_code']!, _localeCodeMeta),
      );
    }
    if (data.containsKey('theme_mode')) {
      context.handle(
        _themeModeMeta,
        themeMode.isAcceptableOrUnknown(data['theme_mode']!, _themeModeMeta),
      );
    }
    if (data.containsKey('guided_tour_seen')) {
      context.handle(
        _guidedTourSeenMeta,
        guidedTourSeen.isAcceptableOrUnknown(
          data['guided_tour_seen']!,
          _guidedTourSeenMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSetting(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      remindersEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}reminders_enabled'],
      )!,
      notificationsEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notifications_enabled'],
      )!,
      reminderTimeMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_time_minutes'],
      )!,
      localeCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}locale_code'],
      ),
      themeMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme_mode'],
      ),
      guidedTourSeen: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}guided_tour_seen'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSetting extends DataClass implements Insertable<AppSetting> {
  final int id;
  final bool remindersEnabled;
  final bool notificationsEnabled;
  final int reminderTimeMinutes;
  final String? localeCode;
  final String? themeMode;

  /// Whether the user finished or skipped the first-run guided tour.
  final bool guidedTourSeen;
  final DateTime updatedAt;
  const AppSetting({
    required this.id,
    required this.remindersEnabled,
    required this.notificationsEnabled,
    required this.reminderTimeMinutes,
    this.localeCode,
    this.themeMode,
    required this.guidedTourSeen,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['reminders_enabled'] = Variable<bool>(remindersEnabled);
    map['notifications_enabled'] = Variable<bool>(notificationsEnabled);
    map['reminder_time_minutes'] = Variable<int>(reminderTimeMinutes);
    if (!nullToAbsent || localeCode != null) {
      map['locale_code'] = Variable<String>(localeCode);
    }
    if (!nullToAbsent || themeMode != null) {
      map['theme_mode'] = Variable<String>(themeMode);
    }
    map['guided_tour_seen'] = Variable<bool>(guidedTourSeen);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(
      id: Value(id),
      remindersEnabled: Value(remindersEnabled),
      notificationsEnabled: Value(notificationsEnabled),
      reminderTimeMinutes: Value(reminderTimeMinutes),
      localeCode: localeCode == null && nullToAbsent
          ? const Value.absent()
          : Value(localeCode),
      themeMode: themeMode == null && nullToAbsent
          ? const Value.absent()
          : Value(themeMode),
      guidedTourSeen: Value(guidedTourSeen),
      updatedAt: Value(updatedAt),
    );
  }

  factory AppSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSetting(
      id: serializer.fromJson<int>(json['id']),
      remindersEnabled: serializer.fromJson<bool>(json['remindersEnabled']),
      notificationsEnabled: serializer.fromJson<bool>(
        json['notificationsEnabled'],
      ),
      reminderTimeMinutes: serializer.fromJson<int>(
        json['reminderTimeMinutes'],
      ),
      localeCode: serializer.fromJson<String?>(json['localeCode']),
      themeMode: serializer.fromJson<String?>(json['themeMode']),
      guidedTourSeen: serializer.fromJson<bool>(json['guidedTourSeen']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'remindersEnabled': serializer.toJson<bool>(remindersEnabled),
      'notificationsEnabled': serializer.toJson<bool>(notificationsEnabled),
      'reminderTimeMinutes': serializer.toJson<int>(reminderTimeMinutes),
      'localeCode': serializer.toJson<String?>(localeCode),
      'themeMode': serializer.toJson<String?>(themeMode),
      'guidedTourSeen': serializer.toJson<bool>(guidedTourSeen),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  AppSetting copyWith({
    int? id,
    bool? remindersEnabled,
    bool? notificationsEnabled,
    int? reminderTimeMinutes,
    Value<String?> localeCode = const Value.absent(),
    Value<String?> themeMode = const Value.absent(),
    bool? guidedTourSeen,
    DateTime? updatedAt,
  }) => AppSetting(
    id: id ?? this.id,
    remindersEnabled: remindersEnabled ?? this.remindersEnabled,
    notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    reminderTimeMinutes: reminderTimeMinutes ?? this.reminderTimeMinutes,
    localeCode: localeCode.present ? localeCode.value : this.localeCode,
    themeMode: themeMode.present ? themeMode.value : this.themeMode,
    guidedTourSeen: guidedTourSeen ?? this.guidedTourSeen,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  AppSetting copyWithCompanion(AppSettingsCompanion data) {
    return AppSetting(
      id: data.id.present ? data.id.value : this.id,
      remindersEnabled: data.remindersEnabled.present
          ? data.remindersEnabled.value
          : this.remindersEnabled,
      notificationsEnabled: data.notificationsEnabled.present
          ? data.notificationsEnabled.value
          : this.notificationsEnabled,
      reminderTimeMinutes: data.reminderTimeMinutes.present
          ? data.reminderTimeMinutes.value
          : this.reminderTimeMinutes,
      localeCode: data.localeCode.present
          ? data.localeCode.value
          : this.localeCode,
      themeMode: data.themeMode.present ? data.themeMode.value : this.themeMode,
      guidedTourSeen: data.guidedTourSeen.present
          ? data.guidedTourSeen.value
          : this.guidedTourSeen,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSetting(')
          ..write('id: $id, ')
          ..write('remindersEnabled: $remindersEnabled, ')
          ..write('notificationsEnabled: $notificationsEnabled, ')
          ..write('reminderTimeMinutes: $reminderTimeMinutes, ')
          ..write('localeCode: $localeCode, ')
          ..write('themeMode: $themeMode, ')
          ..write('guidedTourSeen: $guidedTourSeen, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    remindersEnabled,
    notificationsEnabled,
    reminderTimeMinutes,
    localeCode,
    themeMode,
    guidedTourSeen,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSetting &&
          other.id == this.id &&
          other.remindersEnabled == this.remindersEnabled &&
          other.notificationsEnabled == this.notificationsEnabled &&
          other.reminderTimeMinutes == this.reminderTimeMinutes &&
          other.localeCode == this.localeCode &&
          other.themeMode == this.themeMode &&
          other.guidedTourSeen == this.guidedTourSeen &&
          other.updatedAt == this.updatedAt);
}

class AppSettingsCompanion extends UpdateCompanion<AppSetting> {
  final Value<int> id;
  final Value<bool> remindersEnabled;
  final Value<bool> notificationsEnabled;
  final Value<int> reminderTimeMinutes;
  final Value<String?> localeCode;
  final Value<String?> themeMode;
  final Value<bool> guidedTourSeen;
  final Value<DateTime> updatedAt;
  const AppSettingsCompanion({
    this.id = const Value.absent(),
    this.remindersEnabled = const Value.absent(),
    this.notificationsEnabled = const Value.absent(),
    this.reminderTimeMinutes = const Value.absent(),
    this.localeCode = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.guidedTourSeen = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    this.id = const Value.absent(),
    this.remindersEnabled = const Value.absent(),
    this.notificationsEnabled = const Value.absent(),
    this.reminderTimeMinutes = const Value.absent(),
    this.localeCode = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.guidedTourSeen = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  static Insertable<AppSetting> custom({
    Expression<int>? id,
    Expression<bool>? remindersEnabled,
    Expression<bool>? notificationsEnabled,
    Expression<int>? reminderTimeMinutes,
    Expression<String>? localeCode,
    Expression<String>? themeMode,
    Expression<bool>? guidedTourSeen,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (remindersEnabled != null) 'reminders_enabled': remindersEnabled,
      if (notificationsEnabled != null)
        'notifications_enabled': notificationsEnabled,
      if (reminderTimeMinutes != null)
        'reminder_time_minutes': reminderTimeMinutes,
      if (localeCode != null) 'locale_code': localeCode,
      if (themeMode != null) 'theme_mode': themeMode,
      if (guidedTourSeen != null) 'guided_tour_seen': guidedTourSeen,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  AppSettingsCompanion copyWith({
    Value<int>? id,
    Value<bool>? remindersEnabled,
    Value<bool>? notificationsEnabled,
    Value<int>? reminderTimeMinutes,
    Value<String?>? localeCode,
    Value<String?>? themeMode,
    Value<bool>? guidedTourSeen,
    Value<DateTime>? updatedAt,
  }) {
    return AppSettingsCompanion(
      id: id ?? this.id,
      remindersEnabled: remindersEnabled ?? this.remindersEnabled,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      reminderTimeMinutes: reminderTimeMinutes ?? this.reminderTimeMinutes,
      localeCode: localeCode ?? this.localeCode,
      themeMode: themeMode ?? this.themeMode,
      guidedTourSeen: guidedTourSeen ?? this.guidedTourSeen,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (remindersEnabled.present) {
      map['reminders_enabled'] = Variable<bool>(remindersEnabled.value);
    }
    if (notificationsEnabled.present) {
      map['notifications_enabled'] = Variable<bool>(notificationsEnabled.value);
    }
    if (reminderTimeMinutes.present) {
      map['reminder_time_minutes'] = Variable<int>(reminderTimeMinutes.value);
    }
    if (localeCode.present) {
      map['locale_code'] = Variable<String>(localeCode.value);
    }
    if (themeMode.present) {
      map['theme_mode'] = Variable<String>(themeMode.value);
    }
    if (guidedTourSeen.present) {
      map['guided_tour_seen'] = Variable<bool>(guidedTourSeen.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('id: $id, ')
          ..write('remindersEnabled: $remindersEnabled, ')
          ..write('notificationsEnabled: $notificationsEnabled, ')
          ..write('reminderTimeMinutes: $reminderTimeMinutes, ')
          ..write('localeCode: $localeCode, ')
          ..write('themeMode: $themeMode, ')
          ..write('guidedTourSeen: $guidedTourSeen, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $DailyPlanTable extends DailyPlan
    with TableInfo<$DailyPlanTable, DailyPlanData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyPlanTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _targetCigarettesMeta = const VerificationMeta(
    'targetCigarettes',
  );
  @override
  late final GeneratedColumn<int> targetCigarettes = GeneratedColumn<int>(
    'target_cigarettes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  late final GeneratedColumnWithTypeConverter<Status, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Status>($DailyPlanTable.$converterstatus);
  static const VerificationMeta _restartedMeta = const VerificationMeta(
    'restarted',
  );
  @override
  late final GeneratedColumn<bool> restarted = GeneratedColumn<bool>(
    'restarted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("restarted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    date,
    targetCigarettes,
    status,
    restarted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_plan';
  @override
  VerificationContext validateIntegrity(
    Insertable<DailyPlanData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    }
    if (data.containsKey('target_cigarettes')) {
      context.handle(
        _targetCigarettesMeta,
        targetCigarettes.isAcceptableOrUnknown(
          data['target_cigarettes']!,
          _targetCigarettesMeta,
        ),
      );
    }
    if (data.containsKey('restarted')) {
      context.handle(
        _restartedMeta,
        restarted.isAcceptableOrUnknown(data['restarted']!, _restartedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DailyPlanData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyPlanData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      targetCigarettes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_cigarettes'],
      )!,
      status: $DailyPlanTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      restarted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}restarted'],
      )!,
    );
  }

  @override
  $DailyPlanTable createAlias(String alias) {
    return $DailyPlanTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<Status, String, String> $converterstatus =
      const EnumNameConverter<Status>(Status.values);
}

class DailyPlanData extends DataClass implements Insertable<DailyPlanData> {
  final int id;
  final DateTime date;
  final int targetCigarettes;
  final Status status;

  /// Whether a Plan restart began on this Daily plan: the On-target run
  /// starts fresh here, even at the previous target (docs/adr/0004).
  final bool restarted;
  const DailyPlanData({
    required this.id,
    required this.date,
    required this.targetCigarettes,
    required this.status,
    required this.restarted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date'] = Variable<DateTime>(date);
    map['target_cigarettes'] = Variable<int>(targetCigarettes);
    {
      map['status'] = Variable<String>(
        $DailyPlanTable.$converterstatus.toSql(status),
      );
    }
    map['restarted'] = Variable<bool>(restarted);
    return map;
  }

  DailyPlanCompanion toCompanion(bool nullToAbsent) {
    return DailyPlanCompanion(
      id: Value(id),
      date: Value(date),
      targetCigarettes: Value(targetCigarettes),
      status: Value(status),
      restarted: Value(restarted),
    );
  }

  factory DailyPlanData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyPlanData(
      id: serializer.fromJson<int>(json['id']),
      date: serializer.fromJson<DateTime>(json['date']),
      targetCigarettes: serializer.fromJson<int>(json['targetCigarettes']),
      status: $DailyPlanTable.$converterstatus.fromJson(
        serializer.fromJson<String>(json['status']),
      ),
      restarted: serializer.fromJson<bool>(json['restarted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'date': serializer.toJson<DateTime>(date),
      'targetCigarettes': serializer.toJson<int>(targetCigarettes),
      'status': serializer.toJson<String>(
        $DailyPlanTable.$converterstatus.toJson(status),
      ),
      'restarted': serializer.toJson<bool>(restarted),
    };
  }

  DailyPlanData copyWith({
    int? id,
    DateTime? date,
    int? targetCigarettes,
    Status? status,
    bool? restarted,
  }) => DailyPlanData(
    id: id ?? this.id,
    date: date ?? this.date,
    targetCigarettes: targetCigarettes ?? this.targetCigarettes,
    status: status ?? this.status,
    restarted: restarted ?? this.restarted,
  );
  DailyPlanData copyWithCompanion(DailyPlanCompanion data) {
    return DailyPlanData(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      targetCigarettes: data.targetCigarettes.present
          ? data.targetCigarettes.value
          : this.targetCigarettes,
      status: data.status.present ? data.status.value : this.status,
      restarted: data.restarted.present ? data.restarted.value : this.restarted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyPlanData(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('targetCigarettes: $targetCigarettes, ')
          ..write('status: $status, ')
          ..write('restarted: $restarted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, date, targetCigarettes, status, restarted);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyPlanData &&
          other.id == this.id &&
          other.date == this.date &&
          other.targetCigarettes == this.targetCigarettes &&
          other.status == this.status &&
          other.restarted == this.restarted);
}

class DailyPlanCompanion extends UpdateCompanion<DailyPlanData> {
  final Value<int> id;
  final Value<DateTime> date;
  final Value<int> targetCigarettes;
  final Value<Status> status;
  final Value<bool> restarted;
  const DailyPlanCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.targetCigarettes = const Value.absent(),
    this.status = const Value.absent(),
    this.restarted = const Value.absent(),
  });
  DailyPlanCompanion.insert({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.targetCigarettes = const Value.absent(),
    required Status status,
    this.restarted = const Value.absent(),
  }) : status = Value(status);
  static Insertable<DailyPlanData> custom({
    Expression<int>? id,
    Expression<DateTime>? date,
    Expression<int>? targetCigarettes,
    Expression<String>? status,
    Expression<bool>? restarted,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (targetCigarettes != null) 'target_cigarettes': targetCigarettes,
      if (status != null) 'status': status,
      if (restarted != null) 'restarted': restarted,
    });
  }

  DailyPlanCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? date,
    Value<int>? targetCigarettes,
    Value<Status>? status,
    Value<bool>? restarted,
  }) {
    return DailyPlanCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      targetCigarettes: targetCigarettes ?? this.targetCigarettes,
      status: status ?? this.status,
      restarted: restarted ?? this.restarted,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (targetCigarettes.present) {
      map['target_cigarettes'] = Variable<int>(targetCigarettes.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $DailyPlanTable.$converterstatus.toSql(status.value),
      );
    }
    if (restarted.present) {
      map['restarted'] = Variable<bool>(restarted.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyPlanCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('targetCigarettes: $targetCigarettes, ')
          ..write('status: $status, ')
          ..write('restarted: $restarted')
          ..write(')'))
        .toString();
  }
}

class $FagerstromResultTable extends FagerstromResult
    with TableInfo<$FagerstromResultTable, FagerstromResultData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FagerstromResultTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _scoreMeta = const VerificationMeta('score');
  @override
  late final GeneratedColumn<int> score = GeneratedColumn<int>(
    'score',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _answersMeta = const VerificationMeta(
    'answers',
  );
  @override
  late final GeneratedColumn<String> answers = GeneratedColumn<String>(
    'answers',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [id, score, answers, completedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fagerstrom_result';
  @override
  VerificationContext validateIntegrity(
    Insertable<FagerstromResultData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('score')) {
      context.handle(
        _scoreMeta,
        score.isAcceptableOrUnknown(data['score']!, _scoreMeta),
      );
    }
    if (data.containsKey('answers')) {
      context.handle(
        _answersMeta,
        answers.isAcceptableOrUnknown(data['answers']!, _answersMeta),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FagerstromResultData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FagerstromResultData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      score: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}score'],
      )!,
      answers: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}answers'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      )!,
    );
  }

  @override
  $FagerstromResultTable createAlias(String alias) {
    return $FagerstromResultTable(attachedDatabase, alias);
  }
}

class FagerstromResultData extends DataClass
    implements Insertable<FagerstromResultData> {
  final int id;
  final int score;
  final String answers;
  final DateTime completedAt;
  const FagerstromResultData({
    required this.id,
    required this.score,
    required this.answers,
    required this.completedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['score'] = Variable<int>(score);
    map['answers'] = Variable<String>(answers);
    map['completed_at'] = Variable<DateTime>(completedAt);
    return map;
  }

  FagerstromResultCompanion toCompanion(bool nullToAbsent) {
    return FagerstromResultCompanion(
      id: Value(id),
      score: Value(score),
      answers: Value(answers),
      completedAt: Value(completedAt),
    );
  }

  factory FagerstromResultData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FagerstromResultData(
      id: serializer.fromJson<int>(json['id']),
      score: serializer.fromJson<int>(json['score']),
      answers: serializer.fromJson<String>(json['answers']),
      completedAt: serializer.fromJson<DateTime>(json['completedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'score': serializer.toJson<int>(score),
      'answers': serializer.toJson<String>(answers),
      'completedAt': serializer.toJson<DateTime>(completedAt),
    };
  }

  FagerstromResultData copyWith({
    int? id,
    int? score,
    String? answers,
    DateTime? completedAt,
  }) => FagerstromResultData(
    id: id ?? this.id,
    score: score ?? this.score,
    answers: answers ?? this.answers,
    completedAt: completedAt ?? this.completedAt,
  );
  FagerstromResultData copyWithCompanion(FagerstromResultCompanion data) {
    return FagerstromResultData(
      id: data.id.present ? data.id.value : this.id,
      score: data.score.present ? data.score.value : this.score,
      answers: data.answers.present ? data.answers.value : this.answers,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FagerstromResultData(')
          ..write('id: $id, ')
          ..write('score: $score, ')
          ..write('answers: $answers, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, score, answers, completedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FagerstromResultData &&
          other.id == this.id &&
          other.score == this.score &&
          other.answers == this.answers &&
          other.completedAt == this.completedAt);
}

class FagerstromResultCompanion extends UpdateCompanion<FagerstromResultData> {
  final Value<int> id;
  final Value<int> score;
  final Value<String> answers;
  final Value<DateTime> completedAt;
  const FagerstromResultCompanion({
    this.id = const Value.absent(),
    this.score = const Value.absent(),
    this.answers = const Value.absent(),
    this.completedAt = const Value.absent(),
  });
  FagerstromResultCompanion.insert({
    this.id = const Value.absent(),
    this.score = const Value.absent(),
    this.answers = const Value.absent(),
    this.completedAt = const Value.absent(),
  });
  static Insertable<FagerstromResultData> custom({
    Expression<int>? id,
    Expression<int>? score,
    Expression<String>? answers,
    Expression<DateTime>? completedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (score != null) 'score': score,
      if (answers != null) 'answers': answers,
      if (completedAt != null) 'completed_at': completedAt,
    });
  }

  FagerstromResultCompanion copyWith({
    Value<int>? id,
    Value<int>? score,
    Value<String>? answers,
    Value<DateTime>? completedAt,
  }) {
    return FagerstromResultCompanion(
      id: id ?? this.id,
      score: score ?? this.score,
      answers: answers ?? this.answers,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (score.present) {
      map['score'] = Variable<int>(score.value);
    }
    if (answers.present) {
      map['answers'] = Variable<String>(answers.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FagerstromResultCompanion(')
          ..write('id: $id, ')
          ..write('score: $score, ')
          ..write('answers: $answers, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }
}

class $MealScheduleTable extends MealSchedule
    with TableInfo<$MealScheduleTable, MealScheduleData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MealScheduleTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _timeMeta = const VerificationMeta('time');
  @override
  late final GeneratedColumn<double> time = GeneratedColumn<double>(
    'time',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [id, type, time, enabled];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meal_schedule';
  @override
  VerificationContext validateIntegrity(
    Insertable<MealScheduleData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    }
    if (data.containsKey('time')) {
      context.handle(
        _timeMeta,
        time.isAcceptableOrUnknown(data['time']!, _timeMeta),
      );
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MealScheduleData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MealScheduleData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      time: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}time'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
    );
  }

  @override
  $MealScheduleTable createAlias(String alias) {
    return $MealScheduleTable(attachedDatabase, alias);
  }
}

class MealScheduleData extends DataClass
    implements Insertable<MealScheduleData> {
  final int id;
  final String type;
  final double time;
  final bool enabled;
  const MealScheduleData({
    required this.id,
    required this.type,
    required this.time,
    required this.enabled,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['type'] = Variable<String>(type);
    map['time'] = Variable<double>(time);
    map['enabled'] = Variable<bool>(enabled);
    return map;
  }

  MealScheduleCompanion toCompanion(bool nullToAbsent) {
    return MealScheduleCompanion(
      id: Value(id),
      type: Value(type),
      time: Value(time),
      enabled: Value(enabled),
    );
  }

  factory MealScheduleData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MealScheduleData(
      id: serializer.fromJson<int>(json['id']),
      type: serializer.fromJson<String>(json['type']),
      time: serializer.fromJson<double>(json['time']),
      enabled: serializer.fromJson<bool>(json['enabled']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'type': serializer.toJson<String>(type),
      'time': serializer.toJson<double>(time),
      'enabled': serializer.toJson<bool>(enabled),
    };
  }

  MealScheduleData copyWith({
    int? id,
    String? type,
    double? time,
    bool? enabled,
  }) => MealScheduleData(
    id: id ?? this.id,
    type: type ?? this.type,
    time: time ?? this.time,
    enabled: enabled ?? this.enabled,
  );
  MealScheduleData copyWithCompanion(MealScheduleCompanion data) {
    return MealScheduleData(
      id: data.id.present ? data.id.value : this.id,
      type: data.type.present ? data.type.value : this.type,
      time: data.time.present ? data.time.value : this.time,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MealScheduleData(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('time: $time, ')
          ..write('enabled: $enabled')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, type, time, enabled);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MealScheduleData &&
          other.id == this.id &&
          other.type == this.type &&
          other.time == this.time &&
          other.enabled == this.enabled);
}

class MealScheduleCompanion extends UpdateCompanion<MealScheduleData> {
  final Value<int> id;
  final Value<String> type;
  final Value<double> time;
  final Value<bool> enabled;
  const MealScheduleCompanion({
    this.id = const Value.absent(),
    this.type = const Value.absent(),
    this.time = const Value.absent(),
    this.enabled = const Value.absent(),
  });
  MealScheduleCompanion.insert({
    this.id = const Value.absent(),
    this.type = const Value.absent(),
    this.time = const Value.absent(),
    this.enabled = const Value.absent(),
  });
  static Insertable<MealScheduleData> custom({
    Expression<int>? id,
    Expression<String>? type,
    Expression<double>? time,
    Expression<bool>? enabled,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (type != null) 'type': type,
      if (time != null) 'time': time,
      if (enabled != null) 'enabled': enabled,
    });
  }

  MealScheduleCompanion copyWith({
    Value<int>? id,
    Value<String>? type,
    Value<double>? time,
    Value<bool>? enabled,
  }) {
    return MealScheduleCompanion(
      id: id ?? this.id,
      type: type ?? this.type,
      time: time ?? this.time,
      enabled: enabled ?? this.enabled,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (time.present) {
      map['time'] = Variable<double>(time.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MealScheduleCompanion(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('time: $time, ')
          ..write('enabled: $enabled')
          ..write(')'))
        .toString();
  }
}

class $PlannedCigaretteTable extends PlannedCigarette
    with TableInfo<$PlannedCigaretteTable, PlannedCigaretteData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlannedCigaretteTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _planIdMeta = const VerificationMeta('planId');
  @override
  late final GeneratedColumn<int> planId = GeneratedColumn<int>(
    'plan_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _plannedTimeMeta = const VerificationMeta(
    'plannedTime',
  );
  @override
  late final GeneratedColumn<DateTime> plannedTime = GeneratedColumn<DateTime>(
    'planed_time',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<CigaretteStatus, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<CigaretteStatus>($PlannedCigaretteTable.$converterstatus);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _actionReasonMeta = const VerificationMeta(
    'actionReason',
  );
  @override
  late final GeneratedColumn<String> actionReason = GeneratedColumn<String>(
    'action_reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _actualTimeMeta = const VerificationMeta(
    'actualTime',
  );
  @override
  late final GeneratedColumn<DateTime> actualTime = GeneratedColumn<DateTime>(
    'actual_time',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    planId,
    plannedTime,
    status,
    notes,
    actionReason,
    actualTime,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'planed_cigarrete';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlannedCigaretteData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('plan_id')) {
      context.handle(
        _planIdMeta,
        planId.isAcceptableOrUnknown(data['plan_id']!, _planIdMeta),
      );
    } else if (isInserting) {
      context.missing(_planIdMeta);
    }
    if (data.containsKey('planed_time')) {
      context.handle(
        _plannedTimeMeta,
        plannedTime.isAcceptableOrUnknown(
          data['planed_time']!,
          _plannedTimeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_plannedTimeMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('action_reason')) {
      context.handle(
        _actionReasonMeta,
        actionReason.isAcceptableOrUnknown(
          data['action_reason']!,
          _actionReasonMeta,
        ),
      );
    }
    if (data.containsKey('actual_time')) {
      context.handle(
        _actualTimeMeta,
        actualTime.isAcceptableOrUnknown(data['actual_time']!, _actualTimeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PlannedCigaretteData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlannedCigaretteData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      planId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}plan_id'],
      )!,
      plannedTime: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}planed_time'],
      )!,
      status: $PlannedCigaretteTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      actionReason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}action_reason'],
      ),
      actualTime: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actual_time'],
      ),
    );
  }

  @override
  $PlannedCigaretteTable createAlias(String alias) {
    return $PlannedCigaretteTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<CigaretteStatus, String, String> $converterstatus =
      const EnumNameConverter<CigaretteStatus>(CigaretteStatus.values);
}

class PlannedCigaretteData extends DataClass
    implements Insertable<PlannedCigaretteData> {
  final int id;
  final int planId;
  final DateTime plannedTime;
  final CigaretteStatus status;
  final String? notes;
  final String? actionReason;
  final DateTime? actualTime;
  const PlannedCigaretteData({
    required this.id,
    required this.planId,
    required this.plannedTime,
    required this.status,
    this.notes,
    this.actionReason,
    this.actualTime,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['plan_id'] = Variable<int>(planId);
    map['planed_time'] = Variable<DateTime>(plannedTime);
    {
      map['status'] = Variable<String>(
        $PlannedCigaretteTable.$converterstatus.toSql(status),
      );
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || actionReason != null) {
      map['action_reason'] = Variable<String>(actionReason);
    }
    if (!nullToAbsent || actualTime != null) {
      map['actual_time'] = Variable<DateTime>(actualTime);
    }
    return map;
  }

  PlannedCigaretteCompanion toCompanion(bool nullToAbsent) {
    return PlannedCigaretteCompanion(
      id: Value(id),
      planId: Value(planId),
      plannedTime: Value(plannedTime),
      status: Value(status),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      actionReason: actionReason == null && nullToAbsent
          ? const Value.absent()
          : Value(actionReason),
      actualTime: actualTime == null && nullToAbsent
          ? const Value.absent()
          : Value(actualTime),
    );
  }

  factory PlannedCigaretteData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlannedCigaretteData(
      id: serializer.fromJson<int>(json['id']),
      planId: serializer.fromJson<int>(json['planId']),
      plannedTime: serializer.fromJson<DateTime>(json['plannedTime']),
      status: $PlannedCigaretteTable.$converterstatus.fromJson(
        serializer.fromJson<String>(json['status']),
      ),
      notes: serializer.fromJson<String?>(json['notes']),
      actionReason: serializer.fromJson<String?>(json['actionReason']),
      actualTime: serializer.fromJson<DateTime?>(json['actualTime']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'planId': serializer.toJson<int>(planId),
      'plannedTime': serializer.toJson<DateTime>(plannedTime),
      'status': serializer.toJson<String>(
        $PlannedCigaretteTable.$converterstatus.toJson(status),
      ),
      'notes': serializer.toJson<String?>(notes),
      'actionReason': serializer.toJson<String?>(actionReason),
      'actualTime': serializer.toJson<DateTime?>(actualTime),
    };
  }

  PlannedCigaretteData copyWith({
    int? id,
    int? planId,
    DateTime? plannedTime,
    CigaretteStatus? status,
    Value<String?> notes = const Value.absent(),
    Value<String?> actionReason = const Value.absent(),
    Value<DateTime?> actualTime = const Value.absent(),
  }) => PlannedCigaretteData(
    id: id ?? this.id,
    planId: planId ?? this.planId,
    plannedTime: plannedTime ?? this.plannedTime,
    status: status ?? this.status,
    notes: notes.present ? notes.value : this.notes,
    actionReason: actionReason.present ? actionReason.value : this.actionReason,
    actualTime: actualTime.present ? actualTime.value : this.actualTime,
  );
  PlannedCigaretteData copyWithCompanion(PlannedCigaretteCompanion data) {
    return PlannedCigaretteData(
      id: data.id.present ? data.id.value : this.id,
      planId: data.planId.present ? data.planId.value : this.planId,
      plannedTime: data.plannedTime.present
          ? data.plannedTime.value
          : this.plannedTime,
      status: data.status.present ? data.status.value : this.status,
      notes: data.notes.present ? data.notes.value : this.notes,
      actionReason: data.actionReason.present
          ? data.actionReason.value
          : this.actionReason,
      actualTime: data.actualTime.present
          ? data.actualTime.value
          : this.actualTime,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlannedCigaretteData(')
          ..write('id: $id, ')
          ..write('planId: $planId, ')
          ..write('plannedTime: $plannedTime, ')
          ..write('status: $status, ')
          ..write('notes: $notes, ')
          ..write('actionReason: $actionReason, ')
          ..write('actualTime: $actualTime')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    planId,
    plannedTime,
    status,
    notes,
    actionReason,
    actualTime,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlannedCigaretteData &&
          other.id == this.id &&
          other.planId == this.planId &&
          other.plannedTime == this.plannedTime &&
          other.status == this.status &&
          other.notes == this.notes &&
          other.actionReason == this.actionReason &&
          other.actualTime == this.actualTime);
}

class PlannedCigaretteCompanion extends UpdateCompanion<PlannedCigaretteData> {
  final Value<int> id;
  final Value<int> planId;
  final Value<DateTime> plannedTime;
  final Value<CigaretteStatus> status;
  final Value<String?> notes;
  final Value<String?> actionReason;
  final Value<DateTime?> actualTime;
  const PlannedCigaretteCompanion({
    this.id = const Value.absent(),
    this.planId = const Value.absent(),
    this.plannedTime = const Value.absent(),
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
    this.actionReason = const Value.absent(),
    this.actualTime = const Value.absent(),
  });
  PlannedCigaretteCompanion.insert({
    this.id = const Value.absent(),
    required int planId,
    required DateTime plannedTime,
    required CigaretteStatus status,
    this.notes = const Value.absent(),
    this.actionReason = const Value.absent(),
    this.actualTime = const Value.absent(),
  }) : planId = Value(planId),
       plannedTime = Value(plannedTime),
       status = Value(status);
  static Insertable<PlannedCigaretteData> custom({
    Expression<int>? id,
    Expression<int>? planId,
    Expression<DateTime>? plannedTime,
    Expression<String>? status,
    Expression<String>? notes,
    Expression<String>? actionReason,
    Expression<DateTime>? actualTime,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (planId != null) 'plan_id': planId,
      if (plannedTime != null) 'planed_time': plannedTime,
      if (status != null) 'status': status,
      if (notes != null) 'notes': notes,
      if (actionReason != null) 'action_reason': actionReason,
      if (actualTime != null) 'actual_time': actualTime,
    });
  }

  PlannedCigaretteCompanion copyWith({
    Value<int>? id,
    Value<int>? planId,
    Value<DateTime>? plannedTime,
    Value<CigaretteStatus>? status,
    Value<String?>? notes,
    Value<String?>? actionReason,
    Value<DateTime?>? actualTime,
  }) {
    return PlannedCigaretteCompanion(
      id: id ?? this.id,
      planId: planId ?? this.planId,
      plannedTime: plannedTime ?? this.plannedTime,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      actionReason: actionReason ?? this.actionReason,
      actualTime: actualTime ?? this.actualTime,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (planId.present) {
      map['plan_id'] = Variable<int>(planId.value);
    }
    if (plannedTime.present) {
      map['planed_time'] = Variable<DateTime>(plannedTime.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $PlannedCigaretteTable.$converterstatus.toSql(status.value),
      );
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (actionReason.present) {
      map['action_reason'] = Variable<String>(actionReason.value);
    }
    if (actualTime.present) {
      map['actual_time'] = Variable<DateTime>(actualTime.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlannedCigaretteCompanion(')
          ..write('id: $id, ')
          ..write('planId: $planId, ')
          ..write('plannedTime: $plannedTime, ')
          ..write('status: $status, ')
          ..write('notes: $notes, ')
          ..write('actionReason: $actionReason, ')
          ..write('actualTime: $actualTime')
          ..write(')'))
        .toString();
  }
}

class $SmokingEventTable extends SmokingEvent
    with TableInfo<$SmokingEventTable, SmokingEventData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SmokingEventTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _timestampMeta = const VerificationMeta(
    'timestamp',
  );
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
    'timestampt',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _plannedCigaretteIdMeta =
      const VerificationMeta('plannedCigaretteId');
  @override
  late final GeneratedColumn<int> plannedCigaretteId = GeneratedColumn<int>(
    'planned_cigarette_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _triggerMeta = const VerificationMeta(
    'trigger',
  );
  @override
  late final GeneratedColumn<String> trigger = GeneratedColumn<String>(
    'trigger',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    timestamp,
    plannedCigaretteId,
    trigger,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'smoking_event';
  @override
  VerificationContext validateIntegrity(
    Insertable<SmokingEventData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('timestampt')) {
      context.handle(
        _timestampMeta,
        timestamp.isAcceptableOrUnknown(data['timestampt']!, _timestampMeta),
      );
    }
    if (data.containsKey('planned_cigarette_id')) {
      context.handle(
        _plannedCigaretteIdMeta,
        plannedCigaretteId.isAcceptableOrUnknown(
          data['planned_cigarette_id']!,
          _plannedCigaretteIdMeta,
        ),
      );
    }
    if (data.containsKey('trigger')) {
      context.handle(
        _triggerMeta,
        trigger.isAcceptableOrUnknown(data['trigger']!, _triggerMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SmokingEventData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SmokingEventData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      timestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}timestampt'],
      )!,
      plannedCigaretteId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}planned_cigarette_id'],
      ),
      trigger: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trigger'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
    );
  }

  @override
  $SmokingEventTable createAlias(String alias) {
    return $SmokingEventTable(attachedDatabase, alias);
  }
}

class SmokingEventData extends DataClass
    implements Insertable<SmokingEventData> {
  final int id;
  final DateTime timestamp;

  /// The Planned cigarette this smoke resolved; null for an Unplanned smoke.
  final int? plannedCigaretteId;
  final String trigger;
  final String notes;
  const SmokingEventData({
    required this.id,
    required this.timestamp,
    this.plannedCigaretteId,
    required this.trigger,
    required this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['timestampt'] = Variable<DateTime>(timestamp);
    if (!nullToAbsent || plannedCigaretteId != null) {
      map['planned_cigarette_id'] = Variable<int>(plannedCigaretteId);
    }
    map['trigger'] = Variable<String>(trigger);
    map['notes'] = Variable<String>(notes);
    return map;
  }

  SmokingEventCompanion toCompanion(bool nullToAbsent) {
    return SmokingEventCompanion(
      id: Value(id),
      timestamp: Value(timestamp),
      plannedCigaretteId: plannedCigaretteId == null && nullToAbsent
          ? const Value.absent()
          : Value(plannedCigaretteId),
      trigger: Value(trigger),
      notes: Value(notes),
    );
  }

  factory SmokingEventData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SmokingEventData(
      id: serializer.fromJson<int>(json['id']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
      plannedCigaretteId: serializer.fromJson<int?>(json['plannedCigaretteId']),
      trigger: serializer.fromJson<String>(json['trigger']),
      notes: serializer.fromJson<String>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'timestamp': serializer.toJson<DateTime>(timestamp),
      'plannedCigaretteId': serializer.toJson<int?>(plannedCigaretteId),
      'trigger': serializer.toJson<String>(trigger),
      'notes': serializer.toJson<String>(notes),
    };
  }

  SmokingEventData copyWith({
    int? id,
    DateTime? timestamp,
    Value<int?> plannedCigaretteId = const Value.absent(),
    String? trigger,
    String? notes,
  }) => SmokingEventData(
    id: id ?? this.id,
    timestamp: timestamp ?? this.timestamp,
    plannedCigaretteId: plannedCigaretteId.present
        ? plannedCigaretteId.value
        : this.plannedCigaretteId,
    trigger: trigger ?? this.trigger,
    notes: notes ?? this.notes,
  );
  SmokingEventData copyWithCompanion(SmokingEventCompanion data) {
    return SmokingEventData(
      id: data.id.present ? data.id.value : this.id,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      plannedCigaretteId: data.plannedCigaretteId.present
          ? data.plannedCigaretteId.value
          : this.plannedCigaretteId,
      trigger: data.trigger.present ? data.trigger.value : this.trigger,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SmokingEventData(')
          ..write('id: $id, ')
          ..write('timestamp: $timestamp, ')
          ..write('plannedCigaretteId: $plannedCigaretteId, ')
          ..write('trigger: $trigger, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, timestamp, plannedCigaretteId, trigger, notes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SmokingEventData &&
          other.id == this.id &&
          other.timestamp == this.timestamp &&
          other.plannedCigaretteId == this.plannedCigaretteId &&
          other.trigger == this.trigger &&
          other.notes == this.notes);
}

class SmokingEventCompanion extends UpdateCompanion<SmokingEventData> {
  final Value<int> id;
  final Value<DateTime> timestamp;
  final Value<int?> plannedCigaretteId;
  final Value<String> trigger;
  final Value<String> notes;
  const SmokingEventCompanion({
    this.id = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.plannedCigaretteId = const Value.absent(),
    this.trigger = const Value.absent(),
    this.notes = const Value.absent(),
  });
  SmokingEventCompanion.insert({
    this.id = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.plannedCigaretteId = const Value.absent(),
    this.trigger = const Value.absent(),
    this.notes = const Value.absent(),
  });
  static Insertable<SmokingEventData> custom({
    Expression<int>? id,
    Expression<DateTime>? timestamp,
    Expression<int>? plannedCigaretteId,
    Expression<String>? trigger,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (timestamp != null) 'timestampt': timestamp,
      if (plannedCigaretteId != null)
        'planned_cigarette_id': plannedCigaretteId,
      if (trigger != null) 'trigger': trigger,
      if (notes != null) 'notes': notes,
    });
  }

  SmokingEventCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? timestamp,
    Value<int?>? plannedCigaretteId,
    Value<String>? trigger,
    Value<String>? notes,
  }) {
    return SmokingEventCompanion(
      id: id ?? this.id,
      timestamp: timestamp ?? this.timestamp,
      plannedCigaretteId: plannedCigaretteId ?? this.plannedCigaretteId,
      trigger: trigger ?? this.trigger,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (timestamp.present) {
      map['timestampt'] = Variable<DateTime>(timestamp.value);
    }
    if (plannedCigaretteId.present) {
      map['planned_cigarette_id'] = Variable<int>(plannedCigaretteId.value);
    }
    if (trigger.present) {
      map['trigger'] = Variable<String>(trigger.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SmokingEventCompanion(')
          ..write('id: $id, ')
          ..write('timestamp: $timestamp, ')
          ..write('plannedCigaretteId: $plannedCigaretteId, ')
          ..write('trigger: $trigger, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $UserProfileTable extends UserProfile
    with TableInfo<$UserProfileTable, UserProfileData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserProfileTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _cigarettesPerDayMeta = const VerificationMeta(
    'cigarettesPerDay',
  );
  @override
  late final GeneratedColumn<int> cigarettesPerDay = GeneratedColumn<int>(
    'cigarettes_per_day',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _pricePerPackMeta = const VerificationMeta(
    'pricePerPack',
  );
  @override
  late final GeneratedColumn<double> pricePerPack = GeneratedColumn<double>(
    'price_per_pack',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _currencyCodeMeta = const VerificationMeta(
    'currencyCode',
  );
  @override
  late final GeneratedColumn<String> currencyCode = GeneratedColumn<String>(
    'currency_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('EUR'),
  );
  static const VerificationMeta _cigarettesPerPackMeta = const VerificationMeta(
    'cigarettesPerPack',
  );
  @override
  late final GeneratedColumn<int> cigarettesPerPack = GeneratedColumn<int>(
    'cigarettes_per_pack',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _firstCigaretteMinuteMeta =
      const VerificationMeta('firstCigaretteMinute');
  @override
  late final GeneratedColumn<int> firstCigaretteMinute = GeneratedColumn<int>(
    'first_cigarette_minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(SmokingWindow.defaultFirstMinute),
  );
  static const VerificationMeta _lastCigaretteMinuteMeta =
      const VerificationMeta('lastCigaretteMinute');
  @override
  late final GeneratedColumn<int> lastCigaretteMinute = GeneratedColumn<int>(
    'last_cigarette_minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(SmokingWindow.defaultLastMinute),
  );
  static const VerificationMeta _taperPaceMeta = const VerificationMeta(
    'taperPace',
  );
  @override
  late final GeneratedColumn<String> taperPace = GeneratedColumn<String>(
    'taper_pace',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: Constant(TaperPace.byDefault.name),
  );
  static const VerificationMeta _goalCigarettesMeta = const VerificationMeta(
    'goalCigarettes',
  );
  @override
  late final GeneratedColumn<int> goalCigarettes = GeneratedColumn<int>(
    'goal_cigarettes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _targetDateMeta = const VerificationMeta(
    'targetDate',
  );
  @override
  late final GeneratedColumn<DateTime> targetDate = GeneratedColumn<DateTime>(
    'target_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    cigarettesPerDay,
    pricePerPack,
    currencyCode,
    cigarettesPerPack,
    firstCigaretteMinute,
    lastCigaretteMinute,
    taperPace,
    goalCigarettes,
    targetDate,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_profile';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserProfileData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('cigarettes_per_day')) {
      context.handle(
        _cigarettesPerDayMeta,
        cigarettesPerDay.isAcceptableOrUnknown(
          data['cigarettes_per_day']!,
          _cigarettesPerDayMeta,
        ),
      );
    }
    if (data.containsKey('price_per_pack')) {
      context.handle(
        _pricePerPackMeta,
        pricePerPack.isAcceptableOrUnknown(
          data['price_per_pack']!,
          _pricePerPackMeta,
        ),
      );
    }
    if (data.containsKey('currency_code')) {
      context.handle(
        _currencyCodeMeta,
        currencyCode.isAcceptableOrUnknown(
          data['currency_code']!,
          _currencyCodeMeta,
        ),
      );
    }
    if (data.containsKey('cigarettes_per_pack')) {
      context.handle(
        _cigarettesPerPackMeta,
        cigarettesPerPack.isAcceptableOrUnknown(
          data['cigarettes_per_pack']!,
          _cigarettesPerPackMeta,
        ),
      );
    }
    if (data.containsKey('first_cigarette_minute')) {
      context.handle(
        _firstCigaretteMinuteMeta,
        firstCigaretteMinute.isAcceptableOrUnknown(
          data['first_cigarette_minute']!,
          _firstCigaretteMinuteMeta,
        ),
      );
    }
    if (data.containsKey('last_cigarette_minute')) {
      context.handle(
        _lastCigaretteMinuteMeta,
        lastCigaretteMinute.isAcceptableOrUnknown(
          data['last_cigarette_minute']!,
          _lastCigaretteMinuteMeta,
        ),
      );
    }
    if (data.containsKey('taper_pace')) {
      context.handle(
        _taperPaceMeta,
        taperPace.isAcceptableOrUnknown(data['taper_pace']!, _taperPaceMeta),
      );
    }
    if (data.containsKey('goal_cigarettes')) {
      context.handle(
        _goalCigarettesMeta,
        goalCigarettes.isAcceptableOrUnknown(
          data['goal_cigarettes']!,
          _goalCigarettesMeta,
        ),
      );
    }
    if (data.containsKey('target_date')) {
      context.handle(
        _targetDateMeta,
        targetDate.isAcceptableOrUnknown(data['target_date']!, _targetDateMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserProfileData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserProfileData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      cigarettesPerDay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cigarettes_per_day'],
      )!,
      pricePerPack: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}price_per_pack'],
      )!,
      currencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_code'],
      )!,
      cigarettesPerPack: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cigarettes_per_pack'],
      )!,
      firstCigaretteMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}first_cigarette_minute'],
      )!,
      lastCigaretteMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_cigarette_minute'],
      )!,
      taperPace: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}taper_pace'],
      )!,
      goalCigarettes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}goal_cigarettes'],
      )!,
      targetDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}target_date'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $UserProfileTable createAlias(String alias) {
    return $UserProfileTable(attachedDatabase, alias);
  }
}

class UserProfileData extends DataClass implements Insertable<UserProfileData> {
  final int id;
  final int cigarettesPerDay;
  final double pricePerPack;
  final String currencyCode;
  final int cigarettesPerPack;

  /// Smoking window bounds, in minutes since midnight (docs/adr/0003).
  final int firstCigaretteMinute;
  final int lastCigaretteMinute;

  /// The Taper pace's name (see TaperPace); unknown names read as
  /// TaperPace.byDefault.
  final String taperPace;

  /// The Goal's N: cigarettes per day to Reduce to, or 0 for Quit (see
  /// Goal).
  final int goalCigarettes;
  final DateTime? targetDate;
  final DateTime createdAt;
  const UserProfileData({
    required this.id,
    required this.cigarettesPerDay,
    required this.pricePerPack,
    required this.currencyCode,
    required this.cigarettesPerPack,
    required this.firstCigaretteMinute,
    required this.lastCigaretteMinute,
    required this.taperPace,
    required this.goalCigarettes,
    this.targetDate,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['cigarettes_per_day'] = Variable<int>(cigarettesPerDay);
    map['price_per_pack'] = Variable<double>(pricePerPack);
    map['currency_code'] = Variable<String>(currencyCode);
    map['cigarettes_per_pack'] = Variable<int>(cigarettesPerPack);
    map['first_cigarette_minute'] = Variable<int>(firstCigaretteMinute);
    map['last_cigarette_minute'] = Variable<int>(lastCigaretteMinute);
    map['taper_pace'] = Variable<String>(taperPace);
    map['goal_cigarettes'] = Variable<int>(goalCigarettes);
    if (!nullToAbsent || targetDate != null) {
      map['target_date'] = Variable<DateTime>(targetDate);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  UserProfileCompanion toCompanion(bool nullToAbsent) {
    return UserProfileCompanion(
      id: Value(id),
      cigarettesPerDay: Value(cigarettesPerDay),
      pricePerPack: Value(pricePerPack),
      currencyCode: Value(currencyCode),
      cigarettesPerPack: Value(cigarettesPerPack),
      firstCigaretteMinute: Value(firstCigaretteMinute),
      lastCigaretteMinute: Value(lastCigaretteMinute),
      taperPace: Value(taperPace),
      goalCigarettes: Value(goalCigarettes),
      targetDate: targetDate == null && nullToAbsent
          ? const Value.absent()
          : Value(targetDate),
      createdAt: Value(createdAt),
    );
  }

  factory UserProfileData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserProfileData(
      id: serializer.fromJson<int>(json['id']),
      cigarettesPerDay: serializer.fromJson<int>(json['cigarettesPerDay']),
      pricePerPack: serializer.fromJson<double>(json['pricePerPack']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
      cigarettesPerPack: serializer.fromJson<int>(json['cigarettesPerPack']),
      firstCigaretteMinute: serializer.fromJson<int>(
        json['firstCigaretteMinute'],
      ),
      lastCigaretteMinute: serializer.fromJson<int>(
        json['lastCigaretteMinute'],
      ),
      taperPace: serializer.fromJson<String>(json['taperPace']),
      goalCigarettes: serializer.fromJson<int>(json['goalCigarettes']),
      targetDate: serializer.fromJson<DateTime?>(json['targetDate']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'cigarettesPerDay': serializer.toJson<int>(cigarettesPerDay),
      'pricePerPack': serializer.toJson<double>(pricePerPack),
      'currencyCode': serializer.toJson<String>(currencyCode),
      'cigarettesPerPack': serializer.toJson<int>(cigarettesPerPack),
      'firstCigaretteMinute': serializer.toJson<int>(firstCigaretteMinute),
      'lastCigaretteMinute': serializer.toJson<int>(lastCigaretteMinute),
      'taperPace': serializer.toJson<String>(taperPace),
      'goalCigarettes': serializer.toJson<int>(goalCigarettes),
      'targetDate': serializer.toJson<DateTime?>(targetDate),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  UserProfileData copyWith({
    int? id,
    int? cigarettesPerDay,
    double? pricePerPack,
    String? currencyCode,
    int? cigarettesPerPack,
    int? firstCigaretteMinute,
    int? lastCigaretteMinute,
    String? taperPace,
    int? goalCigarettes,
    Value<DateTime?> targetDate = const Value.absent(),
    DateTime? createdAt,
  }) => UserProfileData(
    id: id ?? this.id,
    cigarettesPerDay: cigarettesPerDay ?? this.cigarettesPerDay,
    pricePerPack: pricePerPack ?? this.pricePerPack,
    currencyCode: currencyCode ?? this.currencyCode,
    cigarettesPerPack: cigarettesPerPack ?? this.cigarettesPerPack,
    firstCigaretteMinute: firstCigaretteMinute ?? this.firstCigaretteMinute,
    lastCigaretteMinute: lastCigaretteMinute ?? this.lastCigaretteMinute,
    taperPace: taperPace ?? this.taperPace,
    goalCigarettes: goalCigarettes ?? this.goalCigarettes,
    targetDate: targetDate.present ? targetDate.value : this.targetDate,
    createdAt: createdAt ?? this.createdAt,
  );
  UserProfileData copyWithCompanion(UserProfileCompanion data) {
    return UserProfileData(
      id: data.id.present ? data.id.value : this.id,
      cigarettesPerDay: data.cigarettesPerDay.present
          ? data.cigarettesPerDay.value
          : this.cigarettesPerDay,
      pricePerPack: data.pricePerPack.present
          ? data.pricePerPack.value
          : this.pricePerPack,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
      cigarettesPerPack: data.cigarettesPerPack.present
          ? data.cigarettesPerPack.value
          : this.cigarettesPerPack,
      firstCigaretteMinute: data.firstCigaretteMinute.present
          ? data.firstCigaretteMinute.value
          : this.firstCigaretteMinute,
      lastCigaretteMinute: data.lastCigaretteMinute.present
          ? data.lastCigaretteMinute.value
          : this.lastCigaretteMinute,
      taperPace: data.taperPace.present ? data.taperPace.value : this.taperPace,
      goalCigarettes: data.goalCigarettes.present
          ? data.goalCigarettes.value
          : this.goalCigarettes,
      targetDate: data.targetDate.present
          ? data.targetDate.value
          : this.targetDate,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserProfileData(')
          ..write('id: $id, ')
          ..write('cigarettesPerDay: $cigarettesPerDay, ')
          ..write('pricePerPack: $pricePerPack, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('cigarettesPerPack: $cigarettesPerPack, ')
          ..write('firstCigaretteMinute: $firstCigaretteMinute, ')
          ..write('lastCigaretteMinute: $lastCigaretteMinute, ')
          ..write('taperPace: $taperPace, ')
          ..write('goalCigarettes: $goalCigarettes, ')
          ..write('targetDate: $targetDate, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    cigarettesPerDay,
    pricePerPack,
    currencyCode,
    cigarettesPerPack,
    firstCigaretteMinute,
    lastCigaretteMinute,
    taperPace,
    goalCigarettes,
    targetDate,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserProfileData &&
          other.id == this.id &&
          other.cigarettesPerDay == this.cigarettesPerDay &&
          other.pricePerPack == this.pricePerPack &&
          other.currencyCode == this.currencyCode &&
          other.cigarettesPerPack == this.cigarettesPerPack &&
          other.firstCigaretteMinute == this.firstCigaretteMinute &&
          other.lastCigaretteMinute == this.lastCigaretteMinute &&
          other.taperPace == this.taperPace &&
          other.goalCigarettes == this.goalCigarettes &&
          other.targetDate == this.targetDate &&
          other.createdAt == this.createdAt);
}

class UserProfileCompanion extends UpdateCompanion<UserProfileData> {
  final Value<int> id;
  final Value<int> cigarettesPerDay;
  final Value<double> pricePerPack;
  final Value<String> currencyCode;
  final Value<int> cigarettesPerPack;
  final Value<int> firstCigaretteMinute;
  final Value<int> lastCigaretteMinute;
  final Value<String> taperPace;
  final Value<int> goalCigarettes;
  final Value<DateTime?> targetDate;
  final Value<DateTime> createdAt;
  const UserProfileCompanion({
    this.id = const Value.absent(),
    this.cigarettesPerDay = const Value.absent(),
    this.pricePerPack = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.cigarettesPerPack = const Value.absent(),
    this.firstCigaretteMinute = const Value.absent(),
    this.lastCigaretteMinute = const Value.absent(),
    this.taperPace = const Value.absent(),
    this.goalCigarettes = const Value.absent(),
    this.targetDate = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  UserProfileCompanion.insert({
    this.id = const Value.absent(),
    this.cigarettesPerDay = const Value.absent(),
    this.pricePerPack = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.cigarettesPerPack = const Value.absent(),
    this.firstCigaretteMinute = const Value.absent(),
    this.lastCigaretteMinute = const Value.absent(),
    this.taperPace = const Value.absent(),
    this.goalCigarettes = const Value.absent(),
    this.targetDate = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  static Insertable<UserProfileData> custom({
    Expression<int>? id,
    Expression<int>? cigarettesPerDay,
    Expression<double>? pricePerPack,
    Expression<String>? currencyCode,
    Expression<int>? cigarettesPerPack,
    Expression<int>? firstCigaretteMinute,
    Expression<int>? lastCigaretteMinute,
    Expression<String>? taperPace,
    Expression<int>? goalCigarettes,
    Expression<DateTime>? targetDate,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cigarettesPerDay != null) 'cigarettes_per_day': cigarettesPerDay,
      if (pricePerPack != null) 'price_per_pack': pricePerPack,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (cigarettesPerPack != null) 'cigarettes_per_pack': cigarettesPerPack,
      if (firstCigaretteMinute != null)
        'first_cigarette_minute': firstCigaretteMinute,
      if (lastCigaretteMinute != null)
        'last_cigarette_minute': lastCigaretteMinute,
      if (taperPace != null) 'taper_pace': taperPace,
      if (goalCigarettes != null) 'goal_cigarettes': goalCigarettes,
      if (targetDate != null) 'target_date': targetDate,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  UserProfileCompanion copyWith({
    Value<int>? id,
    Value<int>? cigarettesPerDay,
    Value<double>? pricePerPack,
    Value<String>? currencyCode,
    Value<int>? cigarettesPerPack,
    Value<int>? firstCigaretteMinute,
    Value<int>? lastCigaretteMinute,
    Value<String>? taperPace,
    Value<int>? goalCigarettes,
    Value<DateTime?>? targetDate,
    Value<DateTime>? createdAt,
  }) {
    return UserProfileCompanion(
      id: id ?? this.id,
      cigarettesPerDay: cigarettesPerDay ?? this.cigarettesPerDay,
      pricePerPack: pricePerPack ?? this.pricePerPack,
      currencyCode: currencyCode ?? this.currencyCode,
      cigarettesPerPack: cigarettesPerPack ?? this.cigarettesPerPack,
      firstCigaretteMinute: firstCigaretteMinute ?? this.firstCigaretteMinute,
      lastCigaretteMinute: lastCigaretteMinute ?? this.lastCigaretteMinute,
      taperPace: taperPace ?? this.taperPace,
      goalCigarettes: goalCigarettes ?? this.goalCigarettes,
      targetDate: targetDate ?? this.targetDate,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (cigarettesPerDay.present) {
      map['cigarettes_per_day'] = Variable<int>(cigarettesPerDay.value);
    }
    if (pricePerPack.present) {
      map['price_per_pack'] = Variable<double>(pricePerPack.value);
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    if (cigarettesPerPack.present) {
      map['cigarettes_per_pack'] = Variable<int>(cigarettesPerPack.value);
    }
    if (firstCigaretteMinute.present) {
      map['first_cigarette_minute'] = Variable<int>(firstCigaretteMinute.value);
    }
    if (lastCigaretteMinute.present) {
      map['last_cigarette_minute'] = Variable<int>(lastCigaretteMinute.value);
    }
    if (taperPace.present) {
      map['taper_pace'] = Variable<String>(taperPace.value);
    }
    if (goalCigarettes.present) {
      map['goal_cigarettes'] = Variable<int>(goalCigarettes.value);
    }
    if (targetDate.present) {
      map['target_date'] = Variable<DateTime>(targetDate.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserProfileCompanion(')
          ..write('id: $id, ')
          ..write('cigarettesPerDay: $cigarettesPerDay, ')
          ..write('pricePerPack: $pricePerPack, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('cigarettesPerPack: $cigarettesPerPack, ')
          ..write('firstCigaretteMinute: $firstCigaretteMinute, ')
          ..write('lastCigaretteMinute: $lastCigaretteMinute, ')
          ..write('taperPace: $taperPace, ')
          ..write('goalCigarettes: $goalCigarettes, ')
          ..write('targetDate: $targetDate, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CravingEventTable cravingEvent = $CravingEventTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  late final $DailyPlanTable dailyPlan = $DailyPlanTable(this);
  late final $FagerstromResultTable fagerstromResult = $FagerstromResultTable(
    this,
  );
  late final $MealScheduleTable mealSchedule = $MealScheduleTable(this);
  late final $PlannedCigaretteTable plannedCigarette = $PlannedCigaretteTable(
    this,
  );
  late final $SmokingEventTable smokingEvent = $SmokingEventTable(this);
  late final $UserProfileTable userProfile = $UserProfileTable(this);
  late final CravingEventsDao cravingEventsDao = CravingEventsDao(
    this as AppDatabase,
  );
  late final AppSettingsDao appSettingsDao = AppSettingsDao(
    this as AppDatabase,
  );
  late final FagerstromResultDao fagerstromResultDao = FagerstromResultDao(
    this as AppDatabase,
  );
  late final UserProfileDao userProfileDao = UserProfileDao(
    this as AppDatabase,
  );
  late final SmokingEventDao smokingEventDao = SmokingEventDao(
    this as AppDatabase,
  );
  late final PlannedCigaretteDao plannedCigaretteDao = PlannedCigaretteDao(
    this as AppDatabase,
  );
  late final DailyPlanDao dailyPlanDao = DailyPlanDao(this as AppDatabase);
  late final MealScheduleDao mealScheduleDao = MealScheduleDao(
    this as AppDatabase,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    cravingEvent,
    appSettings,
    dailyPlan,
    fagerstromResult,
    mealSchedule,
    plannedCigarette,
    smokingEvent,
    userProfile,
  ];
}

typedef $$CravingEventTableCreateCompanionBuilder =
    CravingEventCompanion Function({
      Value<int> id,
      Value<DateTime> timestamp,
      Value<int> intensity,
      Value<String> trigger,
      Value<bool> resisted,
    });
typedef $$CravingEventTableUpdateCompanionBuilder =
    CravingEventCompanion Function({
      Value<int> id,
      Value<DateTime> timestamp,
      Value<int> intensity,
      Value<String> trigger,
      Value<bool> resisted,
    });

class $$CravingEventTableFilterComposer
    extends Composer<_$AppDatabase, $CravingEventTable> {
  $$CravingEventTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intensity => $composableBuilder(
    column: $table.intensity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get trigger => $composableBuilder(
    column: $table.trigger,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get resisted => $composableBuilder(
    column: $table.resisted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CravingEventTableOrderingComposer
    extends Composer<_$AppDatabase, $CravingEventTable> {
  $$CravingEventTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intensity => $composableBuilder(
    column: $table.intensity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get trigger => $composableBuilder(
    column: $table.trigger,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get resisted => $composableBuilder(
    column: $table.resisted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CravingEventTableAnnotationComposer
    extends Composer<_$AppDatabase, $CravingEventTable> {
  $$CravingEventTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumn<int> get intensity =>
      $composableBuilder(column: $table.intensity, builder: (column) => column);

  GeneratedColumn<String> get trigger =>
      $composableBuilder(column: $table.trigger, builder: (column) => column);

  GeneratedColumn<bool> get resisted =>
      $composableBuilder(column: $table.resisted, builder: (column) => column);
}

class $$CravingEventTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CravingEventTable,
          CravingEventData,
          $$CravingEventTableFilterComposer,
          $$CravingEventTableOrderingComposer,
          $$CravingEventTableAnnotationComposer,
          $$CravingEventTableCreateCompanionBuilder,
          $$CravingEventTableUpdateCompanionBuilder,
          (
            CravingEventData,
            BaseReferences<_$AppDatabase, $CravingEventTable, CravingEventData>,
          ),
          CravingEventData,
          PrefetchHooks Function()
        > {
  $$CravingEventTableTableManager(_$AppDatabase db, $CravingEventTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CravingEventTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CravingEventTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CravingEventTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> timestamp = const Value.absent(),
                Value<int> intensity = const Value.absent(),
                Value<String> trigger = const Value.absent(),
                Value<bool> resisted = const Value.absent(),
              }) => CravingEventCompanion(
                id: id,
                timestamp: timestamp,
                intensity: intensity,
                trigger: trigger,
                resisted: resisted,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> timestamp = const Value.absent(),
                Value<int> intensity = const Value.absent(),
                Value<String> trigger = const Value.absent(),
                Value<bool> resisted = const Value.absent(),
              }) => CravingEventCompanion.insert(
                id: id,
                timestamp: timestamp,
                intensity: intensity,
                trigger: trigger,
                resisted: resisted,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CravingEventTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CravingEventTable,
      CravingEventData,
      $$CravingEventTableFilterComposer,
      $$CravingEventTableOrderingComposer,
      $$CravingEventTableAnnotationComposer,
      $$CravingEventTableCreateCompanionBuilder,
      $$CravingEventTableUpdateCompanionBuilder,
      (
        CravingEventData,
        BaseReferences<_$AppDatabase, $CravingEventTable, CravingEventData>,
      ),
      CravingEventData,
      PrefetchHooks Function()
    >;
typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<int> id,
      Value<bool> remindersEnabled,
      Value<bool> notificationsEnabled,
      Value<int> reminderTimeMinutes,
      Value<String?> localeCode,
      Value<String?> themeMode,
      Value<bool> guidedTourSeen,
      Value<DateTime> updatedAt,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<int> id,
      Value<bool> remindersEnabled,
      Value<bool> notificationsEnabled,
      Value<int> reminderTimeMinutes,
      Value<String?> localeCode,
      Value<String?> themeMode,
      Value<bool> guidedTourSeen,
      Value<DateTime> updatedAt,
    });

class $$AppSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get remindersEnabled => $composableBuilder(
    column: $table.remindersEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderTimeMinutes => $composableBuilder(
    column: $table.reminderTimeMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localeCode => $composableBuilder(
    column: $table.localeCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get guidedTourSeen => $composableBuilder(
    column: $table.guidedTourSeen,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get remindersEnabled => $composableBuilder(
    column: $table.remindersEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderTimeMinutes => $composableBuilder(
    column: $table.reminderTimeMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localeCode => $composableBuilder(
    column: $table.localeCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get guidedTourSeen => $composableBuilder(
    column: $table.guidedTourSeen,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get remindersEnabled => $composableBuilder(
    column: $table.remindersEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reminderTimeMinutes => $composableBuilder(
    column: $table.reminderTimeMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get localeCode => $composableBuilder(
    column: $table.localeCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get themeMode =>
      $composableBuilder(column: $table.themeMode, builder: (column) => column);

  GeneratedColumn<bool> get guidedTourSeen => $composableBuilder(
    column: $table.guidedTourSeen,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsTable,
          AppSetting,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (
            AppSetting,
            BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>,
          ),
          AppSetting,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableManager(_$AppDatabase db, $AppSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> remindersEnabled = const Value.absent(),
                Value<bool> notificationsEnabled = const Value.absent(),
                Value<int> reminderTimeMinutes = const Value.absent(),
                Value<String?> localeCode = const Value.absent(),
                Value<String?> themeMode = const Value.absent(),
                Value<bool> guidedTourSeen = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => AppSettingsCompanion(
                id: id,
                remindersEnabled: remindersEnabled,
                notificationsEnabled: notificationsEnabled,
                reminderTimeMinutes: reminderTimeMinutes,
                localeCode: localeCode,
                themeMode: themeMode,
                guidedTourSeen: guidedTourSeen,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> remindersEnabled = const Value.absent(),
                Value<bool> notificationsEnabled = const Value.absent(),
                Value<int> reminderTimeMinutes = const Value.absent(),
                Value<String?> localeCode = const Value.absent(),
                Value<String?> themeMode = const Value.absent(),
                Value<bool> guidedTourSeen = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                id: id,
                remindersEnabled: remindersEnabled,
                notificationsEnabled: notificationsEnabled,
                reminderTimeMinutes: reminderTimeMinutes,
                localeCode: localeCode,
                themeMode: themeMode,
                guidedTourSeen: guidedTourSeen,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsTable,
      AppSetting,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (
        AppSetting,
        BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>,
      ),
      AppSetting,
      PrefetchHooks Function()
    >;
typedef $$DailyPlanTableCreateCompanionBuilder = DailyPlanCompanion Function({
  Value<int> id,
  Value<DateTime> date,
  Value<int> targetCigarettes,
  required Status status,
  Value<bool> restarted,
});
typedef $$DailyPlanTableUpdateCompanionBuilder = DailyPlanCompanion Function({
  Value<int> id,
  Value<DateTime> date,
  Value<int> targetCigarettes,
  Value<Status> status,
  Value<bool> restarted,
});

class $$DailyPlanTableFilterComposer
    extends Composer<_$AppDatabase, $DailyPlanTable> {
  $$DailyPlanTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetCigarettes => $composableBuilder(
    column: $table.targetCigarettes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Status, Status, String> get status =>
      $composableBuilder(
        column: $table.status,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<bool> get restarted => $composableBuilder(
    column: $table.restarted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DailyPlanTableOrderingComposer
    extends Composer<_$AppDatabase, $DailyPlanTable> {
  $$DailyPlanTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetCigarettes => $composableBuilder(
    column: $table.targetCigarettes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get restarted => $composableBuilder(
    column: $table.restarted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DailyPlanTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailyPlanTable> {
  $$DailyPlanTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<int> get targetCigarettes => $composableBuilder(
    column: $table.targetCigarettes,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Status, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<bool> get restarted =>
      $composableBuilder(column: $table.restarted, builder: (column) => column);
}

class $$DailyPlanTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DailyPlanTable,
          DailyPlanData,
          $$DailyPlanTableFilterComposer,
          $$DailyPlanTableOrderingComposer,
          $$DailyPlanTableAnnotationComposer,
          $$DailyPlanTableCreateCompanionBuilder,
          $$DailyPlanTableUpdateCompanionBuilder,
          (
            DailyPlanData,
            BaseReferences<_$AppDatabase, $DailyPlanTable, DailyPlanData>,
          ),
          DailyPlanData,
          PrefetchHooks Function()
        > {
  $$DailyPlanTableTableManager(_$AppDatabase db, $DailyPlanTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyPlanTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailyPlanTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailyPlanTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<int> targetCigarettes = const Value.absent(),
                Value<Status> status = const Value.absent(),
                Value<bool> restarted = const Value.absent(),
              }) => DailyPlanCompanion(
                id: id,
                date: date,
                targetCigarettes: targetCigarettes,
                status: status,
                restarted: restarted,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<int> targetCigarettes = const Value.absent(),
                required Status status,
                Value<bool> restarted = const Value.absent(),
              }) => DailyPlanCompanion.insert(
                id: id,
                date: date,
                targetCigarettes: targetCigarettes,
                status: status,
                restarted: restarted,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DailyPlanTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DailyPlanTable,
      DailyPlanData,
      $$DailyPlanTableFilterComposer,
      $$DailyPlanTableOrderingComposer,
      $$DailyPlanTableAnnotationComposer,
      $$DailyPlanTableCreateCompanionBuilder,
      $$DailyPlanTableUpdateCompanionBuilder,
      (
        DailyPlanData,
        BaseReferences<_$AppDatabase, $DailyPlanTable, DailyPlanData>,
      ),
      DailyPlanData,
      PrefetchHooks Function()
    >;
typedef $$FagerstromResultTableCreateCompanionBuilder =
    FagerstromResultCompanion Function({
      Value<int> id,
      Value<int> score,
      Value<String> answers,
      Value<DateTime> completedAt,
    });
typedef $$FagerstromResultTableUpdateCompanionBuilder =
    FagerstromResultCompanion Function({
      Value<int> id,
      Value<int> score,
      Value<String> answers,
      Value<DateTime> completedAt,
    });

class $$FagerstromResultTableFilterComposer
    extends Composer<_$AppDatabase, $FagerstromResultTable> {
  $$FagerstromResultTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get answers => $composableBuilder(
    column: $table.answers,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FagerstromResultTableOrderingComposer
    extends Composer<_$AppDatabase, $FagerstromResultTable> {
  $$FagerstromResultTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get answers => $composableBuilder(
    column: $table.answers,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FagerstromResultTableAnnotationComposer
    extends Composer<_$AppDatabase, $FagerstromResultTable> {
  $$FagerstromResultTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get score =>
      $composableBuilder(column: $table.score, builder: (column) => column);

  GeneratedColumn<String> get answers =>
      $composableBuilder(column: $table.answers, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );
}

class $$FagerstromResultTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FagerstromResultTable,
          FagerstromResultData,
          $$FagerstromResultTableFilterComposer,
          $$FagerstromResultTableOrderingComposer,
          $$FagerstromResultTableAnnotationComposer,
          $$FagerstromResultTableCreateCompanionBuilder,
          $$FagerstromResultTableUpdateCompanionBuilder,
          (
            FagerstromResultData,
            BaseReferences<
              _$AppDatabase,
              $FagerstromResultTable,
              FagerstromResultData
            >,
          ),
          FagerstromResultData,
          PrefetchHooks Function()
        > {
  $$FagerstromResultTableTableManager(
    _$AppDatabase db,
    $FagerstromResultTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FagerstromResultTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FagerstromResultTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FagerstromResultTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> score = const Value.absent(),
                Value<String> answers = const Value.absent(),
                Value<DateTime> completedAt = const Value.absent(),
              }) => FagerstromResultCompanion(
                id: id,
                score: score,
                answers: answers,
                completedAt: completedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> score = const Value.absent(),
                Value<String> answers = const Value.absent(),
                Value<DateTime> completedAt = const Value.absent(),
              }) => FagerstromResultCompanion.insert(
                id: id,
                score: score,
                answers: answers,
                completedAt: completedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FagerstromResultTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FagerstromResultTable,
      FagerstromResultData,
      $$FagerstromResultTableFilterComposer,
      $$FagerstromResultTableOrderingComposer,
      $$FagerstromResultTableAnnotationComposer,
      $$FagerstromResultTableCreateCompanionBuilder,
      $$FagerstromResultTableUpdateCompanionBuilder,
      (
        FagerstromResultData,
        BaseReferences<
          _$AppDatabase,
          $FagerstromResultTable,
          FagerstromResultData
        >,
      ),
      FagerstromResultData,
      PrefetchHooks Function()
    >;
typedef $$MealScheduleTableCreateCompanionBuilder =
    MealScheduleCompanion Function({
      Value<int> id,
      Value<String> type,
      Value<double> time,
      Value<bool> enabled,
    });
typedef $$MealScheduleTableUpdateCompanionBuilder =
    MealScheduleCompanion Function({
      Value<int> id,
      Value<String> type,
      Value<double> time,
      Value<bool> enabled,
    });

class $$MealScheduleTableFilterComposer
    extends Composer<_$AppDatabase, $MealScheduleTable> {
  $$MealScheduleTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get time => $composableBuilder(
    column: $table.time,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MealScheduleTableOrderingComposer
    extends Composer<_$AppDatabase, $MealScheduleTable> {
  $$MealScheduleTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get time => $composableBuilder(
    column: $table.time,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MealScheduleTableAnnotationComposer
    extends Composer<_$AppDatabase, $MealScheduleTable> {
  $$MealScheduleTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<double> get time =>
      $composableBuilder(column: $table.time, builder: (column) => column);

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);
}

class $$MealScheduleTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MealScheduleTable,
          MealScheduleData,
          $$MealScheduleTableFilterComposer,
          $$MealScheduleTableOrderingComposer,
          $$MealScheduleTableAnnotationComposer,
          $$MealScheduleTableCreateCompanionBuilder,
          $$MealScheduleTableUpdateCompanionBuilder,
          (
            MealScheduleData,
            BaseReferences<_$AppDatabase, $MealScheduleTable, MealScheduleData>,
          ),
          MealScheduleData,
          PrefetchHooks Function()
        > {
  $$MealScheduleTableTableManager(_$AppDatabase db, $MealScheduleTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MealScheduleTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MealScheduleTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MealScheduleTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<double> time = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
              }) => MealScheduleCompanion(
                id: id,
                type: type,
                time: time,
                enabled: enabled,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<double> time = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
              }) => MealScheduleCompanion.insert(
                id: id,
                type: type,
                time: time,
                enabled: enabled,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MealScheduleTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MealScheduleTable,
      MealScheduleData,
      $$MealScheduleTableFilterComposer,
      $$MealScheduleTableOrderingComposer,
      $$MealScheduleTableAnnotationComposer,
      $$MealScheduleTableCreateCompanionBuilder,
      $$MealScheduleTableUpdateCompanionBuilder,
      (
        MealScheduleData,
        BaseReferences<_$AppDatabase, $MealScheduleTable, MealScheduleData>,
      ),
      MealScheduleData,
      PrefetchHooks Function()
    >;
typedef $$PlannedCigaretteTableCreateCompanionBuilder =
    PlannedCigaretteCompanion Function({
      Value<int> id,
      required int planId,
      required DateTime plannedTime,
      required CigaretteStatus status,
      Value<String?> notes,
      Value<String?> actionReason,
      Value<DateTime?> actualTime,
    });
typedef $$PlannedCigaretteTableUpdateCompanionBuilder =
    PlannedCigaretteCompanion Function({
      Value<int> id,
      Value<int> planId,
      Value<DateTime> plannedTime,
      Value<CigaretteStatus> status,
      Value<String?> notes,
      Value<String?> actionReason,
      Value<DateTime?> actualTime,
    });

class $$PlannedCigaretteTableFilterComposer
    extends Composer<_$AppDatabase, $PlannedCigaretteTable> {
  $$PlannedCigaretteTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get planId => $composableBuilder(
    column: $table.planId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get plannedTime => $composableBuilder(
    column: $table.plannedTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<CigaretteStatus, CigaretteStatus, String>
  get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actionReason => $composableBuilder(
    column: $table.actionReason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualTime => $composableBuilder(
    column: $table.actualTime,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PlannedCigaretteTableOrderingComposer
    extends Composer<_$AppDatabase, $PlannedCigaretteTable> {
  $$PlannedCigaretteTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get planId => $composableBuilder(
    column: $table.planId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get plannedTime => $composableBuilder(
    column: $table.plannedTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actionReason => $composableBuilder(
    column: $table.actionReason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualTime => $composableBuilder(
    column: $table.actualTime,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PlannedCigaretteTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlannedCigaretteTable> {
  $$PlannedCigaretteTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get planId =>
      $composableBuilder(column: $table.planId, builder: (column) => column);

  GeneratedColumn<DateTime> get plannedTime => $composableBuilder(
    column: $table.plannedTime,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<CigaretteStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get actionReason => $composableBuilder(
    column: $table.actionReason,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get actualTime => $composableBuilder(
    column: $table.actualTime,
    builder: (column) => column,
  );
}

class $$PlannedCigaretteTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PlannedCigaretteTable,
          PlannedCigaretteData,
          $$PlannedCigaretteTableFilterComposer,
          $$PlannedCigaretteTableOrderingComposer,
          $$PlannedCigaretteTableAnnotationComposer,
          $$PlannedCigaretteTableCreateCompanionBuilder,
          $$PlannedCigaretteTableUpdateCompanionBuilder,
          (
            PlannedCigaretteData,
            BaseReferences<
              _$AppDatabase,
              $PlannedCigaretteTable,
              PlannedCigaretteData
            >,
          ),
          PlannedCigaretteData,
          PrefetchHooks Function()
        > {
  $$PlannedCigaretteTableTableManager(
    _$AppDatabase db,
    $PlannedCigaretteTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlannedCigaretteTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlannedCigaretteTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlannedCigaretteTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> planId = const Value.absent(),
                Value<DateTime> plannedTime = const Value.absent(),
                Value<CigaretteStatus> status = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> actionReason = const Value.absent(),
                Value<DateTime?> actualTime = const Value.absent(),
              }) => PlannedCigaretteCompanion(
                id: id,
                planId: planId,
                plannedTime: plannedTime,
                status: status,
                notes: notes,
                actionReason: actionReason,
                actualTime: actualTime,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int planId,
                required DateTime plannedTime,
                required CigaretteStatus status,
                Value<String?> notes = const Value.absent(),
                Value<String?> actionReason = const Value.absent(),
                Value<DateTime?> actualTime = const Value.absent(),
              }) => PlannedCigaretteCompanion.insert(
                id: id,
                planId: planId,
                plannedTime: plannedTime,
                status: status,
                notes: notes,
                actionReason: actionReason,
                actualTime: actualTime,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PlannedCigaretteTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PlannedCigaretteTable,
      PlannedCigaretteData,
      $$PlannedCigaretteTableFilterComposer,
      $$PlannedCigaretteTableOrderingComposer,
      $$PlannedCigaretteTableAnnotationComposer,
      $$PlannedCigaretteTableCreateCompanionBuilder,
      $$PlannedCigaretteTableUpdateCompanionBuilder,
      (
        PlannedCigaretteData,
        BaseReferences<
          _$AppDatabase,
          $PlannedCigaretteTable,
          PlannedCigaretteData
        >,
      ),
      PlannedCigaretteData,
      PrefetchHooks Function()
    >;
typedef $$SmokingEventTableCreateCompanionBuilder =
    SmokingEventCompanion Function({
      Value<int> id,
      Value<DateTime> timestamp,
      Value<int?> plannedCigaretteId,
      Value<String> trigger,
      Value<String> notes,
    });
typedef $$SmokingEventTableUpdateCompanionBuilder =
    SmokingEventCompanion Function({
      Value<int> id,
      Value<DateTime> timestamp,
      Value<int?> plannedCigaretteId,
      Value<String> trigger,
      Value<String> notes,
    });

class $$SmokingEventTableFilterComposer
    extends Composer<_$AppDatabase, $SmokingEventTable> {
  $$SmokingEventTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get plannedCigaretteId => $composableBuilder(
    column: $table.plannedCigaretteId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get trigger => $composableBuilder(
    column: $table.trigger,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SmokingEventTableOrderingComposer
    extends Composer<_$AppDatabase, $SmokingEventTable> {
  $$SmokingEventTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get plannedCigaretteId => $composableBuilder(
    column: $table.plannedCigaretteId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get trigger => $composableBuilder(
    column: $table.trigger,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SmokingEventTableAnnotationComposer
    extends Composer<_$AppDatabase, $SmokingEventTable> {
  $$SmokingEventTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumn<int> get plannedCigaretteId => $composableBuilder(
    column: $table.plannedCigaretteId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get trigger =>
      $composableBuilder(column: $table.trigger, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$SmokingEventTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SmokingEventTable,
          SmokingEventData,
          $$SmokingEventTableFilterComposer,
          $$SmokingEventTableOrderingComposer,
          $$SmokingEventTableAnnotationComposer,
          $$SmokingEventTableCreateCompanionBuilder,
          $$SmokingEventTableUpdateCompanionBuilder,
          (
            SmokingEventData,
            BaseReferences<_$AppDatabase, $SmokingEventTable, SmokingEventData>,
          ),
          SmokingEventData,
          PrefetchHooks Function()
        > {
  $$SmokingEventTableTableManager(_$AppDatabase db, $SmokingEventTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SmokingEventTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SmokingEventTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SmokingEventTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> timestamp = const Value.absent(),
                Value<int?> plannedCigaretteId = const Value.absent(),
                Value<String> trigger = const Value.absent(),
                Value<String> notes = const Value.absent(),
              }) => SmokingEventCompanion(
                id: id,
                timestamp: timestamp,
                plannedCigaretteId: plannedCigaretteId,
                trigger: trigger,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> timestamp = const Value.absent(),
                Value<int?> plannedCigaretteId = const Value.absent(),
                Value<String> trigger = const Value.absent(),
                Value<String> notes = const Value.absent(),
              }) => SmokingEventCompanion.insert(
                id: id,
                timestamp: timestamp,
                plannedCigaretteId: plannedCigaretteId,
                trigger: trigger,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SmokingEventTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SmokingEventTable,
      SmokingEventData,
      $$SmokingEventTableFilterComposer,
      $$SmokingEventTableOrderingComposer,
      $$SmokingEventTableAnnotationComposer,
      $$SmokingEventTableCreateCompanionBuilder,
      $$SmokingEventTableUpdateCompanionBuilder,
      (
        SmokingEventData,
        BaseReferences<_$AppDatabase, $SmokingEventTable, SmokingEventData>,
      ),
      SmokingEventData,
      PrefetchHooks Function()
    >;
typedef $$UserProfileTableCreateCompanionBuilder =
    UserProfileCompanion Function({
      Value<int> id,
      Value<int> cigarettesPerDay,
      Value<double> pricePerPack,
      Value<String> currencyCode,
      Value<int> cigarettesPerPack,
      Value<int> firstCigaretteMinute,
      Value<int> lastCigaretteMinute,
      Value<String> taperPace,
      Value<int> goalCigarettes,
      Value<DateTime?> targetDate,
      Value<DateTime> createdAt,
    });
typedef $$UserProfileTableUpdateCompanionBuilder =
    UserProfileCompanion Function({
      Value<int> id,
      Value<int> cigarettesPerDay,
      Value<double> pricePerPack,
      Value<String> currencyCode,
      Value<int> cigarettesPerPack,
      Value<int> firstCigaretteMinute,
      Value<int> lastCigaretteMinute,
      Value<String> taperPace,
      Value<int> goalCigarettes,
      Value<DateTime?> targetDate,
      Value<DateTime> createdAt,
    });

class $$UserProfileTableFilterComposer
    extends Composer<_$AppDatabase, $UserProfileTable> {
  $$UserProfileTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cigarettesPerDay => $composableBuilder(
    column: $table.cigarettesPerDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get pricePerPack => $composableBuilder(
    column: $table.pricePerPack,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cigarettesPerPack => $composableBuilder(
    column: $table.cigarettesPerPack,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get firstCigaretteMinute => $composableBuilder(
    column: $table.firstCigaretteMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastCigaretteMinute => $composableBuilder(
    column: $table.lastCigaretteMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get taperPace => $composableBuilder(
    column: $table.taperPace,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get goalCigarettes => $composableBuilder(
    column: $table.goalCigarettes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get targetDate => $composableBuilder(
    column: $table.targetDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserProfileTableOrderingComposer
    extends Composer<_$AppDatabase, $UserProfileTable> {
  $$UserProfileTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cigarettesPerDay => $composableBuilder(
    column: $table.cigarettesPerDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get pricePerPack => $composableBuilder(
    column: $table.pricePerPack,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cigarettesPerPack => $composableBuilder(
    column: $table.cigarettesPerPack,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get firstCigaretteMinute => $composableBuilder(
    column: $table.firstCigaretteMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastCigaretteMinute => $composableBuilder(
    column: $table.lastCigaretteMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get taperPace => $composableBuilder(
    column: $table.taperPace,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get goalCigarettes => $composableBuilder(
    column: $table.goalCigarettes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get targetDate => $composableBuilder(
    column: $table.targetDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserProfileTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserProfileTable> {
  $$UserProfileTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get cigarettesPerDay => $composableBuilder(
    column: $table.cigarettesPerDay,
    builder: (column) => column,
  );

  GeneratedColumn<double> get pricePerPack => $composableBuilder(
    column: $table.pricePerPack,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cigarettesPerPack => $composableBuilder(
    column: $table.cigarettesPerPack,
    builder: (column) => column,
  );

  GeneratedColumn<int> get firstCigaretteMinute => $composableBuilder(
    column: $table.firstCigaretteMinute,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastCigaretteMinute => $composableBuilder(
    column: $table.lastCigaretteMinute,
    builder: (column) => column,
  );

  GeneratedColumn<String> get taperPace =>
      $composableBuilder(column: $table.taperPace, builder: (column) => column);

  GeneratedColumn<int> get goalCigarettes => $composableBuilder(
    column: $table.goalCigarettes,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get targetDate => $composableBuilder(
    column: $table.targetDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$UserProfileTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserProfileTable,
          UserProfileData,
          $$UserProfileTableFilterComposer,
          $$UserProfileTableOrderingComposer,
          $$UserProfileTableAnnotationComposer,
          $$UserProfileTableCreateCompanionBuilder,
          $$UserProfileTableUpdateCompanionBuilder,
          (
            UserProfileData,
            BaseReferences<_$AppDatabase, $UserProfileTable, UserProfileData>,
          ),
          UserProfileData,
          PrefetchHooks Function()
        > {
  $$UserProfileTableTableManager(_$AppDatabase db, $UserProfileTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserProfileTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserProfileTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserProfileTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> cigarettesPerDay = const Value.absent(),
                Value<double> pricePerPack = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<int> cigarettesPerPack = const Value.absent(),
                Value<int> firstCigaretteMinute = const Value.absent(),
                Value<int> lastCigaretteMinute = const Value.absent(),
                Value<String> taperPace = const Value.absent(),
                Value<int> goalCigarettes = const Value.absent(),
                Value<DateTime?> targetDate = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => UserProfileCompanion(
                id: id,
                cigarettesPerDay: cigarettesPerDay,
                pricePerPack: pricePerPack,
                currencyCode: currencyCode,
                cigarettesPerPack: cigarettesPerPack,
                firstCigaretteMinute: firstCigaretteMinute,
                lastCigaretteMinute: lastCigaretteMinute,
                taperPace: taperPace,
                goalCigarettes: goalCigarettes,
                targetDate: targetDate,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> cigarettesPerDay = const Value.absent(),
                Value<double> pricePerPack = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<int> cigarettesPerPack = const Value.absent(),
                Value<int> firstCigaretteMinute = const Value.absent(),
                Value<int> lastCigaretteMinute = const Value.absent(),
                Value<String> taperPace = const Value.absent(),
                Value<int> goalCigarettes = const Value.absent(),
                Value<DateTime?> targetDate = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => UserProfileCompanion.insert(
                id: id,
                cigarettesPerDay: cigarettesPerDay,
                pricePerPack: pricePerPack,
                currencyCode: currencyCode,
                cigarettesPerPack: cigarettesPerPack,
                firstCigaretteMinute: firstCigaretteMinute,
                lastCigaretteMinute: lastCigaretteMinute,
                taperPace: taperPace,
                goalCigarettes: goalCigarettes,
                targetDate: targetDate,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserProfileTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserProfileTable,
      UserProfileData,
      $$UserProfileTableFilterComposer,
      $$UserProfileTableOrderingComposer,
      $$UserProfileTableAnnotationComposer,
      $$UserProfileTableCreateCompanionBuilder,
      $$UserProfileTableUpdateCompanionBuilder,
      (
        UserProfileData,
        BaseReferences<_$AppDatabase, $UserProfileTable, UserProfileData>,
      ),
      UserProfileData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CravingEventTableTableManager get cravingEvent =>
      $$CravingEventTableTableManager(_db, _db.cravingEvent);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
  $$DailyPlanTableTableManager get dailyPlan =>
      $$DailyPlanTableTableManager(_db, _db.dailyPlan);
  $$FagerstromResultTableTableManager get fagerstromResult =>
      $$FagerstromResultTableTableManager(_db, _db.fagerstromResult);
  $$MealScheduleTableTableManager get mealSchedule =>
      $$MealScheduleTableTableManager(_db, _db.mealSchedule);
  $$PlannedCigaretteTableTableManager get plannedCigarette =>
      $$PlannedCigaretteTableTableManager(_db, _db.plannedCigarette);
  $$SmokingEventTableTableManager get smokingEvent =>
      $$SmokingEventTableTableManager(_db, _db.smokingEvent);
  $$UserProfileTableTableManager get userProfile =>
      $$UserProfileTableTableManager(_db, _db.userProfile);
}
