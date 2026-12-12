// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'khatma_database.dart';

// ignore_for_file: type=lint
class $KhatmasTableTable extends KhatmasTable
    with TableInfo<$KhatmasTableTable, KhatmasTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KhatmasTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<KhatmaType, String> type =
      GeneratedColumn<String>(
        'type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<KhatmaType>($KhatmasTableTable.$convertertype);
  @override
  late final GeneratedColumnWithTypeConverter<KhatmaGender, String> gender =
      GeneratedColumn<String>(
        'gender',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<KhatmaGender>($KhatmasTableTable.$convertergender);
  static const VerificationMeta _adminIdMeta = const VerificationMeta(
    'adminId',
  );
  @override
  late final GeneratedColumn<String> adminId = GeneratedColumn<String>(
    'admin_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scheduleVersionMeta = const VerificationMeta(
    'scheduleVersion',
  );
  @override
  late final GeneratedColumn<int> scheduleVersion = GeneratedColumn<int>(
    'schedule_version',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _scheduleCityMeta = const VerificationMeta(
    'scheduleCity',
  );
  @override
  late final GeneratedColumn<String> scheduleCity = GeneratedColumn<String>(
    'schedule_city',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _scheduleLatitudeMeta = const VerificationMeta(
    'scheduleLatitude',
  );
  @override
  late final GeneratedColumn<double> scheduleLatitude = GeneratedColumn<double>(
    'schedule_latitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _scheduleLongitudeMeta = const VerificationMeta(
    'scheduleLongitude',
  );
  @override
  late final GeneratedColumn<double> scheduleLongitude =
      GeneratedColumn<double>(
        'schedule_longitude',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _scheduleTimezoneIdMeta =
      const VerificationMeta('scheduleTimezoneId');
  @override
  late final GeneratedColumn<String> scheduleTimezoneId =
      GeneratedColumn<String>(
        'schedule_timezone_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _scheduleMethodMeta = const VerificationMeta(
    'scheduleMethod',
  );
  @override
  late final GeneratedColumn<String> scheduleMethod = GeneratedColumn<String>(
    'schedule_method',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _scheduleDateMeta = const VerificationMeta(
    'scheduleDate',
  );
  @override
  late final GeneratedColumn<DateTime> scheduleDate = GeneratedColumn<DateTime>(
    'schedule_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _firstStartUtcMeta = const VerificationMeta(
    'firstStartUtc',
  );
  @override
  late final GeneratedColumn<DateTime> firstStartUtc =
      GeneratedColumn<DateTime>(
        'first_start_utc',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _firstEndUtcMeta = const VerificationMeta(
    'firstEndUtc',
  );
  @override
  late final GeneratedColumn<DateTime> firstEndUtc = GeneratedColumn<DateTime>(
    'first_end_utc',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _joinCodeMeta = const VerificationMeta(
    'joinCode',
  );
  @override
  late final GeneratedColumn<String> joinCode = GeneratedColumn<String>(
    'join_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pinnedNoteMeta = const VerificationMeta(
    'pinnedNote',
  );
  @override
  late final GeneratedColumn<String> pinnedNote = GeneratedColumn<String>(
    'pinned_note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _maxMembersMeta = const VerificationMeta(
    'maxMembers',
  );
  @override
  late final GeneratedColumn<int> maxMembers = GeneratedColumn<int>(
    'max_members',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (max_members = 30)',
  );
  @override
  late final GeneratedColumnWithTypeConverter<KhatmaSync, String> sync =
      GeneratedColumn<String>(
        'sync',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<KhatmaSync>($KhatmasTableTable.$convertersync);
  static const VerificationMeta _syncErrorMeta = const VerificationMeta(
    'syncError',
  );
  @override
  late final GeneratedColumn<String> syncError = GeneratedColumn<String>(
    'sync_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    type,
    gender,
    adminId,
    startDate,
    scheduleVersion,
    scheduleCity,
    scheduleLatitude,
    scheduleLongitude,
    scheduleTimezoneId,
    scheduleMethod,
    scheduleDate,
    firstStartUtc,
    firstEndUtc,
    joinCode,
    pinnedNote,
    maxMembers,
    sync,
    syncError,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'khatmas_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<KhatmasTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('admin_id')) {
      context.handle(
        _adminIdMeta,
        adminId.isAcceptableOrUnknown(data['admin_id']!, _adminIdMeta),
      );
    } else if (isInserting) {
      context.missing(_adminIdMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('schedule_version')) {
      context.handle(
        _scheduleVersionMeta,
        scheduleVersion.isAcceptableOrUnknown(
          data['schedule_version']!,
          _scheduleVersionMeta,
        ),
      );
    }
    if (data.containsKey('schedule_city')) {
      context.handle(
        _scheduleCityMeta,
        scheduleCity.isAcceptableOrUnknown(
          data['schedule_city']!,
          _scheduleCityMeta,
        ),
      );
    }
    if (data.containsKey('schedule_latitude')) {
      context.handle(
        _scheduleLatitudeMeta,
        scheduleLatitude.isAcceptableOrUnknown(
          data['schedule_latitude']!,
          _scheduleLatitudeMeta,
        ),
      );
    }
    if (data.containsKey('schedule_longitude')) {
      context.handle(
        _scheduleLongitudeMeta,
        scheduleLongitude.isAcceptableOrUnknown(
          data['schedule_longitude']!,
          _scheduleLongitudeMeta,
        ),
      );
    }
    if (data.containsKey('schedule_timezone_id')) {
      context.handle(
        _scheduleTimezoneIdMeta,
        scheduleTimezoneId.isAcceptableOrUnknown(
          data['schedule_timezone_id']!,
          _scheduleTimezoneIdMeta,
        ),
      );
    }
    if (data.containsKey('schedule_method')) {
      context.handle(
        _scheduleMethodMeta,
        scheduleMethod.isAcceptableOrUnknown(
          data['schedule_method']!,
          _scheduleMethodMeta,
        ),
      );
    }
    if (data.containsKey('schedule_date')) {
      context.handle(
        _scheduleDateMeta,
        scheduleDate.isAcceptableOrUnknown(
          data['schedule_date']!,
          _scheduleDateMeta,
        ),
      );
    }
    if (data.containsKey('first_start_utc')) {
      context.handle(
        _firstStartUtcMeta,
        firstStartUtc.isAcceptableOrUnknown(
          data['first_start_utc']!,
          _firstStartUtcMeta,
        ),
      );
    }
    if (data.containsKey('first_end_utc')) {
      context.handle(
        _firstEndUtcMeta,
        firstEndUtc.isAcceptableOrUnknown(
          data['first_end_utc']!,
          _firstEndUtcMeta,
        ),
      );
    }
    if (data.containsKey('join_code')) {
      context.handle(
        _joinCodeMeta,
        joinCode.isAcceptableOrUnknown(data['join_code']!, _joinCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_joinCodeMeta);
    }
    if (data.containsKey('pinned_note')) {
      context.handle(
        _pinnedNoteMeta,
        pinnedNote.isAcceptableOrUnknown(data['pinned_note']!, _pinnedNoteMeta),
      );
    }
    if (data.containsKey('max_members')) {
      context.handle(
        _maxMembersMeta,
        maxMembers.isAcceptableOrUnknown(data['max_members']!, _maxMembersMeta),
      );
    } else if (isInserting) {
      context.missing(_maxMembersMeta);
    }
    if (data.containsKey('sync_error')) {
      context.handle(
        _syncErrorMeta,
        syncError.isAcceptableOrUnknown(data['sync_error']!, _syncErrorMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  KhatmasTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KhatmasTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      type: $KhatmasTableTable.$convertertype.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}type'],
        )!,
      ),
      gender: $KhatmasTableTable.$convertergender.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}gender'],
        )!,
      ),
      adminId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}admin_id'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      scheduleVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}schedule_version'],
      ),
      scheduleCity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}schedule_city'],
      ),
      scheduleLatitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}schedule_latitude'],
      ),
      scheduleLongitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}schedule_longitude'],
      ),
      scheduleTimezoneId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}schedule_timezone_id'],
      ),
      scheduleMethod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}schedule_method'],
      ),
      scheduleDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}schedule_date'],
      ),
      firstStartUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}first_start_utc'],
      ),
      firstEndUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}first_end_utc'],
      ),
      joinCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}join_code'],
      )!,
      pinnedNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pinned_note'],
      ),
      maxMembers: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}max_members'],
      )!,
      sync: $KhatmasTableTable.$convertersync.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}sync'],
        )!,
      ),
      syncError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_error'],
      ),
    );
  }

  @override
  $KhatmasTableTable createAlias(String alias) {
    return $KhatmasTableTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<KhatmaType, String, String> $convertertype =
      const EnumNameConverter<KhatmaType>(KhatmaType.values);
  static JsonTypeConverter2<KhatmaGender, String, String> $convertergender =
      const EnumNameConverter<KhatmaGender>(KhatmaGender.values);
  static JsonTypeConverter2<KhatmaSync, String, String> $convertersync =
      const EnumNameConverter<KhatmaSync>(KhatmaSync.values);
}

class KhatmasTableData extends DataClass
    implements Insertable<KhatmasTableData> {
  final String id;
  final String name;
  final KhatmaType type;
  final KhatmaGender gender;
  final String adminId;
  final DateTime startDate;
  final int? scheduleVersion;
  final String? scheduleCity;
  final double? scheduleLatitude;
  final double? scheduleLongitude;
  final String? scheduleTimezoneId;
  final String? scheduleMethod;
  final DateTime? scheduleDate;
  final DateTime? firstStartUtc;
  final DateTime? firstEndUtc;
  final String joinCode;
  final String? pinnedNote;
  final int maxMembers;
  final KhatmaSync sync;
  final String? syncError;
  const KhatmasTableData({
    required this.id,
    required this.name,
    required this.type,
    required this.gender,
    required this.adminId,
    required this.startDate,
    this.scheduleVersion,
    this.scheduleCity,
    this.scheduleLatitude,
    this.scheduleLongitude,
    this.scheduleTimezoneId,
    this.scheduleMethod,
    this.scheduleDate,
    this.firstStartUtc,
    this.firstEndUtc,
    required this.joinCode,
    this.pinnedNote,
    required this.maxMembers,
    required this.sync,
    this.syncError,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    {
      map['type'] = Variable<String>(
        $KhatmasTableTable.$convertertype.toSql(type),
      );
    }
    {
      map['gender'] = Variable<String>(
        $KhatmasTableTable.$convertergender.toSql(gender),
      );
    }
    map['admin_id'] = Variable<String>(adminId);
    map['start_date'] = Variable<DateTime>(startDate);
    if (!nullToAbsent || scheduleVersion != null) {
      map['schedule_version'] = Variable<int>(scheduleVersion);
    }
    if (!nullToAbsent || scheduleCity != null) {
      map['schedule_city'] = Variable<String>(scheduleCity);
    }
    if (!nullToAbsent || scheduleLatitude != null) {
      map['schedule_latitude'] = Variable<double>(scheduleLatitude);
    }
    if (!nullToAbsent || scheduleLongitude != null) {
      map['schedule_longitude'] = Variable<double>(scheduleLongitude);
    }
    if (!nullToAbsent || scheduleTimezoneId != null) {
      map['schedule_timezone_id'] = Variable<String>(scheduleTimezoneId);
    }
    if (!nullToAbsent || scheduleMethod != null) {
      map['schedule_method'] = Variable<String>(scheduleMethod);
    }
    if (!nullToAbsent || scheduleDate != null) {
      map['schedule_date'] = Variable<DateTime>(scheduleDate);
    }
    if (!nullToAbsent || firstStartUtc != null) {
      map['first_start_utc'] = Variable<DateTime>(firstStartUtc);
    }
    if (!nullToAbsent || firstEndUtc != null) {
      map['first_end_utc'] = Variable<DateTime>(firstEndUtc);
    }
    map['join_code'] = Variable<String>(joinCode);
    if (!nullToAbsent || pinnedNote != null) {
      map['pinned_note'] = Variable<String>(pinnedNote);
    }
    map['max_members'] = Variable<int>(maxMembers);
    {
      map['sync'] = Variable<String>(
        $KhatmasTableTable.$convertersync.toSql(sync),
      );
    }
    if (!nullToAbsent || syncError != null) {
      map['sync_error'] = Variable<String>(syncError);
    }
    return map;
  }

  KhatmasTableCompanion toCompanion(bool nullToAbsent) {
    return KhatmasTableCompanion(
      id: Value(id),
      name: Value(name),
      type: Value(type),
      gender: Value(gender),
      adminId: Value(adminId),
      startDate: Value(startDate),
      scheduleVersion: scheduleVersion == null && nullToAbsent
          ? const Value.absent()
          : Value(scheduleVersion),
      scheduleCity: scheduleCity == null && nullToAbsent
          ? const Value.absent()
          : Value(scheduleCity),
      scheduleLatitude: scheduleLatitude == null && nullToAbsent
          ? const Value.absent()
          : Value(scheduleLatitude),
      scheduleLongitude: scheduleLongitude == null && nullToAbsent
          ? const Value.absent()
          : Value(scheduleLongitude),
      scheduleTimezoneId: scheduleTimezoneId == null && nullToAbsent
          ? const Value.absent()
          : Value(scheduleTimezoneId),
      scheduleMethod: scheduleMethod == null && nullToAbsent
          ? const Value.absent()
          : Value(scheduleMethod),
      scheduleDate: scheduleDate == null && nullToAbsent
          ? const Value.absent()
          : Value(scheduleDate),
      firstStartUtc: firstStartUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(firstStartUtc),
      firstEndUtc: firstEndUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(firstEndUtc),
      joinCode: Value(joinCode),
      pinnedNote: pinnedNote == null && nullToAbsent
          ? const Value.absent()
          : Value(pinnedNote),
      maxMembers: Value(maxMembers),
      sync: Value(sync),
      syncError: syncError == null && nullToAbsent
          ? const Value.absent()
          : Value(syncError),
    );
  }

  factory KhatmasTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KhatmasTableData(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      type: $KhatmasTableTable.$convertertype.fromJson(
        serializer.fromJson<String>(json['type']),
      ),
      gender: $KhatmasTableTable.$convertergender.fromJson(
        serializer.fromJson<String>(json['gender']),
      ),
      adminId: serializer.fromJson<String>(json['adminId']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      scheduleVersion: serializer.fromJson<int?>(json['scheduleVersion']),
      scheduleCity: serializer.fromJson<String?>(json['scheduleCity']),
      scheduleLatitude: serializer.fromJson<double?>(json['scheduleLatitude']),
      scheduleLongitude: serializer.fromJson<double?>(
        json['scheduleLongitude'],
      ),
      scheduleTimezoneId: serializer.fromJson<String?>(
        json['scheduleTimezoneId'],
      ),
      scheduleMethod: serializer.fromJson<String?>(json['scheduleMethod']),
      scheduleDate: serializer.fromJson<DateTime?>(json['scheduleDate']),
      firstStartUtc: serializer.fromJson<DateTime?>(json['firstStartUtc']),
      firstEndUtc: serializer.fromJson<DateTime?>(json['firstEndUtc']),
      joinCode: serializer.fromJson<String>(json['joinCode']),
      pinnedNote: serializer.fromJson<String?>(json['pinnedNote']),
      maxMembers: serializer.fromJson<int>(json['maxMembers']),
      sync: $KhatmasTableTable.$convertersync.fromJson(
        serializer.fromJson<String>(json['sync']),
      ),
      syncError: serializer.fromJson<String?>(json['syncError']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'type': serializer.toJson<String>(
        $KhatmasTableTable.$convertertype.toJson(type),
      ),
      'gender': serializer.toJson<String>(
        $KhatmasTableTable.$convertergender.toJson(gender),
      ),
      'adminId': serializer.toJson<String>(adminId),
      'startDate': serializer.toJson<DateTime>(startDate),
      'scheduleVersion': serializer.toJson<int?>(scheduleVersion),
      'scheduleCity': serializer.toJson<String?>(scheduleCity),
      'scheduleLatitude': serializer.toJson<double?>(scheduleLatitude),
      'scheduleLongitude': serializer.toJson<double?>(scheduleLongitude),
      'scheduleTimezoneId': serializer.toJson<String?>(scheduleTimezoneId),
      'scheduleMethod': serializer.toJson<String?>(scheduleMethod),
      'scheduleDate': serializer.toJson<DateTime?>(scheduleDate),
      'firstStartUtc': serializer.toJson<DateTime?>(firstStartUtc),
      'firstEndUtc': serializer.toJson<DateTime?>(firstEndUtc),
      'joinCode': serializer.toJson<String>(joinCode),
      'pinnedNote': serializer.toJson<String?>(pinnedNote),
      'maxMembers': serializer.toJson<int>(maxMembers),
      'sync': serializer.toJson<String>(
        $KhatmasTableTable.$convertersync.toJson(sync),
      ),
      'syncError': serializer.toJson<String?>(syncError),
    };
  }

  KhatmasTableData copyWith({
    String? id,
    String? name,
    KhatmaType? type,
    KhatmaGender? gender,
    String? adminId,
    DateTime? startDate,
    Value<int?> scheduleVersion = const Value.absent(),
    Value<String?> scheduleCity = const Value.absent(),
    Value<double?> scheduleLatitude = const Value.absent(),
    Value<double?> scheduleLongitude = const Value.absent(),
    Value<String?> scheduleTimezoneId = const Value.absent(),
    Value<String?> scheduleMethod = const Value.absent(),
    Value<DateTime?> scheduleDate = const Value.absent(),
    Value<DateTime?> firstStartUtc = const Value.absent(),
    Value<DateTime?> firstEndUtc = const Value.absent(),
    String? joinCode,
    Value<String?> pinnedNote = const Value.absent(),
    int? maxMembers,
    KhatmaSync? sync,
    Value<String?> syncError = const Value.absent(),
  }) => KhatmasTableData(
    id: id ?? this.id,
    name: name ?? this.name,
    type: type ?? this.type,
    gender: gender ?? this.gender,
    adminId: adminId ?? this.adminId,
    startDate: startDate ?? this.startDate,
    scheduleVersion: scheduleVersion.present
        ? scheduleVersion.value
        : this.scheduleVersion,
    scheduleCity: scheduleCity.present ? scheduleCity.value : this.scheduleCity,
    scheduleLatitude: scheduleLatitude.present
        ? scheduleLatitude.value
        : this.scheduleLatitude,
    scheduleLongitude: scheduleLongitude.present
        ? scheduleLongitude.value
        : this.scheduleLongitude,
    scheduleTimezoneId: scheduleTimezoneId.present
        ? scheduleTimezoneId.value
        : this.scheduleTimezoneId,
    scheduleMethod: scheduleMethod.present
        ? scheduleMethod.value
        : this.scheduleMethod,
    scheduleDate: scheduleDate.present ? scheduleDate.value : this.scheduleDate,
    firstStartUtc: firstStartUtc.present
        ? firstStartUtc.value
        : this.firstStartUtc,
    firstEndUtc: firstEndUtc.present ? firstEndUtc.value : this.firstEndUtc,
    joinCode: joinCode ?? this.joinCode,
    pinnedNote: pinnedNote.present ? pinnedNote.value : this.pinnedNote,
    maxMembers: maxMembers ?? this.maxMembers,
    sync: sync ?? this.sync,
    syncError: syncError.present ? syncError.value : this.syncError,
  );
  KhatmasTableData copyWithCompanion(KhatmasTableCompanion data) {
    return KhatmasTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
      gender: data.gender.present ? data.gender.value : this.gender,
      adminId: data.adminId.present ? data.adminId.value : this.adminId,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      scheduleVersion: data.scheduleVersion.present
          ? data.scheduleVersion.value
          : this.scheduleVersion,
      scheduleCity: data.scheduleCity.present
          ? data.scheduleCity.value
          : this.scheduleCity,
      scheduleLatitude: data.scheduleLatitude.present
          ? data.scheduleLatitude.value
          : this.scheduleLatitude,
      scheduleLongitude: data.scheduleLongitude.present
          ? data.scheduleLongitude.value
          : this.scheduleLongitude,
      scheduleTimezoneId: data.scheduleTimezoneId.present
          ? data.scheduleTimezoneId.value
          : this.scheduleTimezoneId,
      scheduleMethod: data.scheduleMethod.present
          ? data.scheduleMethod.value
          : this.scheduleMethod,
      scheduleDate: data.scheduleDate.present
          ? data.scheduleDate.value
          : this.scheduleDate,
      firstStartUtc: data.firstStartUtc.present
          ? data.firstStartUtc.value
          : this.firstStartUtc,
      firstEndUtc: data.firstEndUtc.present
          ? data.firstEndUtc.value
          : this.firstEndUtc,
      joinCode: data.joinCode.present ? data.joinCode.value : this.joinCode,
      pinnedNote: data.pinnedNote.present
          ? data.pinnedNote.value
          : this.pinnedNote,
      maxMembers: data.maxMembers.present
          ? data.maxMembers.value
          : this.maxMembers,
      sync: data.sync.present ? data.sync.value : this.sync,
      syncError: data.syncError.present ? data.syncError.value : this.syncError,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KhatmasTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('gender: $gender, ')
          ..write('adminId: $adminId, ')
          ..write('startDate: $startDate, ')
          ..write('scheduleVersion: $scheduleVersion, ')
          ..write('scheduleCity: $scheduleCity, ')
          ..write('scheduleLatitude: $scheduleLatitude, ')
          ..write('scheduleLongitude: $scheduleLongitude, ')
          ..write('scheduleTimezoneId: $scheduleTimezoneId, ')
          ..write('scheduleMethod: $scheduleMethod, ')
          ..write('scheduleDate: $scheduleDate, ')
          ..write('firstStartUtc: $firstStartUtc, ')
          ..write('firstEndUtc: $firstEndUtc, ')
          ..write('joinCode: $joinCode, ')
          ..write('pinnedNote: $pinnedNote, ')
          ..write('maxMembers: $maxMembers, ')
          ..write('sync: $sync, ')
          ..write('syncError: $syncError')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    type,
    gender,
    adminId,
    startDate,
    scheduleVersion,
    scheduleCity,
    scheduleLatitude,
    scheduleLongitude,
    scheduleTimezoneId,
    scheduleMethod,
    scheduleDate,
    firstStartUtc,
    firstEndUtc,
    joinCode,
    pinnedNote,
    maxMembers,
    sync,
    syncError,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KhatmasTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.type == this.type &&
          other.gender == this.gender &&
          other.adminId == this.adminId &&
          other.startDate == this.startDate &&
          other.scheduleVersion == this.scheduleVersion &&
          other.scheduleCity == this.scheduleCity &&
          other.scheduleLatitude == this.scheduleLatitude &&
          other.scheduleLongitude == this.scheduleLongitude &&
          other.scheduleTimezoneId == this.scheduleTimezoneId &&
          other.scheduleMethod == this.scheduleMethod &&
          other.scheduleDate == this.scheduleDate &&
          other.firstStartUtc == this.firstStartUtc &&
          other.firstEndUtc == this.firstEndUtc &&
          other.joinCode == this.joinCode &&
          other.pinnedNote == this.pinnedNote &&
          other.maxMembers == this.maxMembers &&
          other.sync == this.sync &&
          other.syncError == this.syncError);
}

class KhatmasTableCompanion extends UpdateCompanion<KhatmasTableData> {
  final Value<String> id;
  final Value<String> name;
  final Value<KhatmaType> type;
  final Value<KhatmaGender> gender;
  final Value<String> adminId;
  final Value<DateTime> startDate;
  final Value<int?> scheduleVersion;
  final Value<String?> scheduleCity;
  final Value<double?> scheduleLatitude;
  final Value<double?> scheduleLongitude;
  final Value<String?> scheduleTimezoneId;
  final Value<String?> scheduleMethod;
  final Value<DateTime?> scheduleDate;
  final Value<DateTime?> firstStartUtc;
  final Value<DateTime?> firstEndUtc;
  final Value<String> joinCode;
  final Value<String?> pinnedNote;
  final Value<int> maxMembers;
  final Value<KhatmaSync> sync;
  final Value<String?> syncError;
  final Value<int> rowid;
  const KhatmasTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.gender = const Value.absent(),
    this.adminId = const Value.absent(),
    this.startDate = const Value.absent(),
    this.scheduleVersion = const Value.absent(),
    this.scheduleCity = const Value.absent(),
    this.scheduleLatitude = const Value.absent(),
    this.scheduleLongitude = const Value.absent(),
    this.scheduleTimezoneId = const Value.absent(),
    this.scheduleMethod = const Value.absent(),
    this.scheduleDate = const Value.absent(),
    this.firstStartUtc = const Value.absent(),
    this.firstEndUtc = const Value.absent(),
    this.joinCode = const Value.absent(),
    this.pinnedNote = const Value.absent(),
    this.maxMembers = const Value.absent(),
    this.sync = const Value.absent(),
    this.syncError = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  KhatmasTableCompanion.insert({
    required String id,
    required String name,
    required KhatmaType type,
    required KhatmaGender gender,
    required String adminId,
    required DateTime startDate,
    this.scheduleVersion = const Value.absent(),
    this.scheduleCity = const Value.absent(),
    this.scheduleLatitude = const Value.absent(),
    this.scheduleLongitude = const Value.absent(),
    this.scheduleTimezoneId = const Value.absent(),
    this.scheduleMethod = const Value.absent(),
    this.scheduleDate = const Value.absent(),
    this.firstStartUtc = const Value.absent(),
    this.firstEndUtc = const Value.absent(),
    required String joinCode,
    this.pinnedNote = const Value.absent(),
    required int maxMembers,
    required KhatmaSync sync,
    this.syncError = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       type = Value(type),
       gender = Value(gender),
       adminId = Value(adminId),
       startDate = Value(startDate),
       joinCode = Value(joinCode),
       maxMembers = Value(maxMembers),
       sync = Value(sync);
  static Insertable<KhatmasTableData> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? type,
    Expression<String>? gender,
    Expression<String>? adminId,
    Expression<DateTime>? startDate,
    Expression<int>? scheduleVersion,
    Expression<String>? scheduleCity,
    Expression<double>? scheduleLatitude,
    Expression<double>? scheduleLongitude,
    Expression<String>? scheduleTimezoneId,
    Expression<String>? scheduleMethod,
    Expression<DateTime>? scheduleDate,
    Expression<DateTime>? firstStartUtc,
    Expression<DateTime>? firstEndUtc,
    Expression<String>? joinCode,
    Expression<String>? pinnedNote,
    Expression<int>? maxMembers,
    Expression<String>? sync,
    Expression<String>? syncError,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (gender != null) 'gender': gender,
      if (adminId != null) 'admin_id': adminId,
      if (startDate != null) 'start_date': startDate,
      if (scheduleVersion != null) 'schedule_version': scheduleVersion,
      if (scheduleCity != null) 'schedule_city': scheduleCity,
      if (scheduleLatitude != null) 'schedule_latitude': scheduleLatitude,
      if (scheduleLongitude != null) 'schedule_longitude': scheduleLongitude,
      if (scheduleTimezoneId != null)
        'schedule_timezone_id': scheduleTimezoneId,
      if (scheduleMethod != null) 'schedule_method': scheduleMethod,
      if (scheduleDate != null) 'schedule_date': scheduleDate,
      if (firstStartUtc != null) 'first_start_utc': firstStartUtc,
      if (firstEndUtc != null) 'first_end_utc': firstEndUtc,
      if (joinCode != null) 'join_code': joinCode,
      if (pinnedNote != null) 'pinned_note': pinnedNote,
      if (maxMembers != null) 'max_members': maxMembers,
      if (sync != null) 'sync': sync,
      if (syncError != null) 'sync_error': syncError,
      if (rowid != null) 'rowid': rowid,
    });
  }

  KhatmasTableCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<KhatmaType>? type,
    Value<KhatmaGender>? gender,
    Value<String>? adminId,
    Value<DateTime>? startDate,
    Value<int?>? scheduleVersion,
    Value<String?>? scheduleCity,
    Value<double?>? scheduleLatitude,
    Value<double?>? scheduleLongitude,
    Value<String?>? scheduleTimezoneId,
    Value<String?>? scheduleMethod,
    Value<DateTime?>? scheduleDate,
    Value<DateTime?>? firstStartUtc,
    Value<DateTime?>? firstEndUtc,
    Value<String>? joinCode,
    Value<String?>? pinnedNote,
    Value<int>? maxMembers,
    Value<KhatmaSync>? sync,
    Value<String?>? syncError,
    Value<int>? rowid,
  }) {
    return KhatmasTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      gender: gender ?? this.gender,
      adminId: adminId ?? this.adminId,
      startDate: startDate ?? this.startDate,
      scheduleVersion: scheduleVersion ?? this.scheduleVersion,
      scheduleCity: scheduleCity ?? this.scheduleCity,
      scheduleLatitude: scheduleLatitude ?? this.scheduleLatitude,
      scheduleLongitude: scheduleLongitude ?? this.scheduleLongitude,
      scheduleTimezoneId: scheduleTimezoneId ?? this.scheduleTimezoneId,
      scheduleMethod: scheduleMethod ?? this.scheduleMethod,
      scheduleDate: scheduleDate ?? this.scheduleDate,
      firstStartUtc: firstStartUtc ?? this.firstStartUtc,
      firstEndUtc: firstEndUtc ?? this.firstEndUtc,
      joinCode: joinCode ?? this.joinCode,
      pinnedNote: pinnedNote ?? this.pinnedNote,
      maxMembers: maxMembers ?? this.maxMembers,
      sync: sync ?? this.sync,
      syncError: syncError ?? this.syncError,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(
        $KhatmasTableTable.$convertertype.toSql(type.value),
      );
    }
    if (gender.present) {
      map['gender'] = Variable<String>(
        $KhatmasTableTable.$convertergender.toSql(gender.value),
      );
    }
    if (adminId.present) {
      map['admin_id'] = Variable<String>(adminId.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (scheduleVersion.present) {
      map['schedule_version'] = Variable<int>(scheduleVersion.value);
    }
    if (scheduleCity.present) {
      map['schedule_city'] = Variable<String>(scheduleCity.value);
    }
    if (scheduleLatitude.present) {
      map['schedule_latitude'] = Variable<double>(scheduleLatitude.value);
    }
    if (scheduleLongitude.present) {
      map['schedule_longitude'] = Variable<double>(scheduleLongitude.value);
    }
    if (scheduleTimezoneId.present) {
      map['schedule_timezone_id'] = Variable<String>(scheduleTimezoneId.value);
    }
    if (scheduleMethod.present) {
      map['schedule_method'] = Variable<String>(scheduleMethod.value);
    }
    if (scheduleDate.present) {
      map['schedule_date'] = Variable<DateTime>(scheduleDate.value);
    }
    if (firstStartUtc.present) {
      map['first_start_utc'] = Variable<DateTime>(firstStartUtc.value);
    }
    if (firstEndUtc.present) {
      map['first_end_utc'] = Variable<DateTime>(firstEndUtc.value);
    }
    if (joinCode.present) {
      map['join_code'] = Variable<String>(joinCode.value);
    }
    if (pinnedNote.present) {
      map['pinned_note'] = Variable<String>(pinnedNote.value);
    }
    if (maxMembers.present) {
      map['max_members'] = Variable<int>(maxMembers.value);
    }
    if (sync.present) {
      map['sync'] = Variable<String>(
        $KhatmasTableTable.$convertersync.toSql(sync.value),
      );
    }
    if (syncError.present) {
      map['sync_error'] = Variable<String>(syncError.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KhatmasTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('gender: $gender, ')
          ..write('adminId: $adminId, ')
          ..write('startDate: $startDate, ')
          ..write('scheduleVersion: $scheduleVersion, ')
          ..write('scheduleCity: $scheduleCity, ')
          ..write('scheduleLatitude: $scheduleLatitude, ')
          ..write('scheduleLongitude: $scheduleLongitude, ')
          ..write('scheduleTimezoneId: $scheduleTimezoneId, ')
          ..write('scheduleMethod: $scheduleMethod, ')
          ..write('scheduleDate: $scheduleDate, ')
          ..write('firstStartUtc: $firstStartUtc, ')
          ..write('firstEndUtc: $firstEndUtc, ')
          ..write('joinCode: $joinCode, ')
          ..write('pinnedNote: $pinnedNote, ')
          ..write('maxMembers: $maxMembers, ')
          ..write('sync: $sync, ')
          ..write('syncError: $syncError, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $KhatmaSlotsTable extends KhatmaSlots
    with TableInfo<$KhatmaSlotsTable, KhatmaSlot> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KhatmaSlotsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _khatmaIdMeta = const VerificationMeta(
    'khatmaId',
  );
  @override
  late final GeneratedColumn<String> khatmaId = GeneratedColumn<String>(
    'khatma_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES khatmas_table (id)',
    ),
  );
  static const VerificationMeta _slotMeta = const VerificationMeta('slot');
  @override
  late final GeneratedColumn<int> slot = GeneratedColumn<int>(
    'slot',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uidMeta = const VerificationMeta('uid');
  @override
  late final GeneratedColumn<String> uid = GeneratedColumn<String>(
    'uid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [khatmaId, slot, uid];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'khatma_slots';
  @override
  VerificationContext validateIntegrity(
    Insertable<KhatmaSlot> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('khatma_id')) {
      context.handle(
        _khatmaIdMeta,
        khatmaId.isAcceptableOrUnknown(data['khatma_id']!, _khatmaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_khatmaIdMeta);
    }
    if (data.containsKey('slot')) {
      context.handle(
        _slotMeta,
        slot.isAcceptableOrUnknown(data['slot']!, _slotMeta),
      );
    } else if (isInserting) {
      context.missing(_slotMeta);
    }
    if (data.containsKey('uid')) {
      context.handle(
        _uidMeta,
        uid.isAcceptableOrUnknown(data['uid']!, _uidMeta),
      );
    } else if (isInserting) {
      context.missing(_uidMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {khatmaId, slot};
  @override
  KhatmaSlot map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KhatmaSlot(
      khatmaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}khatma_id'],
      )!,
      slot: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}slot'],
      )!,
      uid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uid'],
      )!,
    );
  }

  @override
  $KhatmaSlotsTable createAlias(String alias) {
    return $KhatmaSlotsTable(attachedDatabase, alias);
  }
}

class KhatmaSlot extends DataClass implements Insertable<KhatmaSlot> {
  final String khatmaId;
  final int slot;
  final String uid;
  const KhatmaSlot({
    required this.khatmaId,
    required this.slot,
    required this.uid,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['khatma_id'] = Variable<String>(khatmaId);
    map['slot'] = Variable<int>(slot);
    map['uid'] = Variable<String>(uid);
    return map;
  }

  KhatmaSlotsCompanion toCompanion(bool nullToAbsent) {
    return KhatmaSlotsCompanion(
      khatmaId: Value(khatmaId),
      slot: Value(slot),
      uid: Value(uid),
    );
  }

  factory KhatmaSlot.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KhatmaSlot(
      khatmaId: serializer.fromJson<String>(json['khatmaId']),
      slot: serializer.fromJson<int>(json['slot']),
      uid: serializer.fromJson<String>(json['uid']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'khatmaId': serializer.toJson<String>(khatmaId),
      'slot': serializer.toJson<int>(slot),
      'uid': serializer.toJson<String>(uid),
    };
  }

  KhatmaSlot copyWith({String? khatmaId, int? slot, String? uid}) => KhatmaSlot(
    khatmaId: khatmaId ?? this.khatmaId,
    slot: slot ?? this.slot,
    uid: uid ?? this.uid,
  );
  KhatmaSlot copyWithCompanion(KhatmaSlotsCompanion data) {
    return KhatmaSlot(
      khatmaId: data.khatmaId.present ? data.khatmaId.value : this.khatmaId,
      slot: data.slot.present ? data.slot.value : this.slot,
      uid: data.uid.present ? data.uid.value : this.uid,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KhatmaSlot(')
          ..write('khatmaId: $khatmaId, ')
          ..write('slot: $slot, ')
          ..write('uid: $uid')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(khatmaId, slot, uid);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KhatmaSlot &&
          other.khatmaId == this.khatmaId &&
          other.slot == this.slot &&
          other.uid == this.uid);
}

class KhatmaSlotsCompanion extends UpdateCompanion<KhatmaSlot> {
  final Value<String> khatmaId;
  final Value<int> slot;
  final Value<String> uid;
  final Value<int> rowid;
  const KhatmaSlotsCompanion({
    this.khatmaId = const Value.absent(),
    this.slot = const Value.absent(),
    this.uid = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  KhatmaSlotsCompanion.insert({
    required String khatmaId,
    required int slot,
    required String uid,
    this.rowid = const Value.absent(),
  }) : khatmaId = Value(khatmaId),
       slot = Value(slot),
       uid = Value(uid);
  static Insertable<KhatmaSlot> custom({
    Expression<String>? khatmaId,
    Expression<int>? slot,
    Expression<String>? uid,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (khatmaId != null) 'khatma_id': khatmaId,
      if (slot != null) 'slot': slot,
      if (uid != null) 'uid': uid,
      if (rowid != null) 'rowid': rowid,
    });
  }

  KhatmaSlotsCompanion copyWith({
    Value<String>? khatmaId,
    Value<int>? slot,
    Value<String>? uid,
    Value<int>? rowid,
  }) {
    return KhatmaSlotsCompanion(
      khatmaId: khatmaId ?? this.khatmaId,
      slot: slot ?? this.slot,
      uid: uid ?? this.uid,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (khatmaId.present) {
      map['khatma_id'] = Variable<String>(khatmaId.value);
    }
    if (slot.present) {
      map['slot'] = Variable<int>(slot.value);
    }
    if (uid.present) {
      map['uid'] = Variable<String>(uid.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KhatmaSlotsCompanion(')
          ..write('khatmaId: $khatmaId, ')
          ..write('slot: $slot, ')
          ..write('uid: $uid, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $KhatmaMembersTable extends KhatmaMembers
    with TableInfo<$KhatmaMembersTable, KhatmaMember> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KhatmaMembersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _khatmaIdMeta = const VerificationMeta(
    'khatmaId',
  );
  @override
  late final GeneratedColumn<String> khatmaId = GeneratedColumn<String>(
    'khatma_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES khatmas_table (id)',
    ),
  );
  static const VerificationMeta _uidMeta = const VerificationMeta('uid');
  @override
  late final GeneratedColumn<String> uid = GeneratedColumn<String>(
    'uid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _slotMeta = const VerificationMeta('slot');
  @override
  late final GeneratedColumn<int> slot = GeneratedColumn<int>(
    'slot',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _standbyMeta = const VerificationMeta(
    'standby',
  );
  @override
  late final GeneratedColumn<bool> standby = GeneratedColumn<bool>(
    'standby',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("standby" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    khatmaId,
    uid,
    slot,
    displayName,
    role,
    standby,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'khatma_members';
  @override
  VerificationContext validateIntegrity(
    Insertable<KhatmaMember> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('khatma_id')) {
      context.handle(
        _khatmaIdMeta,
        khatmaId.isAcceptableOrUnknown(data['khatma_id']!, _khatmaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_khatmaIdMeta);
    }
    if (data.containsKey('uid')) {
      context.handle(
        _uidMeta,
        uid.isAcceptableOrUnknown(data['uid']!, _uidMeta),
      );
    } else if (isInserting) {
      context.missing(_uidMeta);
    }
    if (data.containsKey('slot')) {
      context.handle(
        _slotMeta,
        slot.isAcceptableOrUnknown(data['slot']!, _slotMeta),
      );
    } else if (isInserting) {
      context.missing(_slotMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    if (data.containsKey('standby')) {
      context.handle(
        _standbyMeta,
        standby.isAcceptableOrUnknown(data['standby']!, _standbyMeta),
      );
    } else if (isInserting) {
      context.missing(_standbyMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {khatmaId, uid};
  @override
  KhatmaMember map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KhatmaMember(
      khatmaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}khatma_id'],
      )!,
      uid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uid'],
      )!,
      slot: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}slot'],
      )!,
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      )!,
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      standby: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}standby'],
      )!,
    );
  }

  @override
  $KhatmaMembersTable createAlias(String alias) {
    return $KhatmaMembersTable(attachedDatabase, alias);
  }
}

class KhatmaMember extends DataClass implements Insertable<KhatmaMember> {
  final String khatmaId;
  final String uid;
  final int slot;
  final String displayName;
  final String role;
  final bool standby;
  const KhatmaMember({
    required this.khatmaId,
    required this.uid,
    required this.slot,
    required this.displayName,
    required this.role,
    required this.standby,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['khatma_id'] = Variable<String>(khatmaId);
    map['uid'] = Variable<String>(uid);
    map['slot'] = Variable<int>(slot);
    map['display_name'] = Variable<String>(displayName);
    map['role'] = Variable<String>(role);
    map['standby'] = Variable<bool>(standby);
    return map;
  }

  KhatmaMembersCompanion toCompanion(bool nullToAbsent) {
    return KhatmaMembersCompanion(
      khatmaId: Value(khatmaId),
      uid: Value(uid),
      slot: Value(slot),
      displayName: Value(displayName),
      role: Value(role),
      standby: Value(standby),
    );
  }

  factory KhatmaMember.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KhatmaMember(
      khatmaId: serializer.fromJson<String>(json['khatmaId']),
      uid: serializer.fromJson<String>(json['uid']),
      slot: serializer.fromJson<int>(json['slot']),
      displayName: serializer.fromJson<String>(json['displayName']),
      role: serializer.fromJson<String>(json['role']),
      standby: serializer.fromJson<bool>(json['standby']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'khatmaId': serializer.toJson<String>(khatmaId),
      'uid': serializer.toJson<String>(uid),
      'slot': serializer.toJson<int>(slot),
      'displayName': serializer.toJson<String>(displayName),
      'role': serializer.toJson<String>(role),
      'standby': serializer.toJson<bool>(standby),
    };
  }

  KhatmaMember copyWith({
    String? khatmaId,
    String? uid,
    int? slot,
    String? displayName,
    String? role,
    bool? standby,
  }) => KhatmaMember(
    khatmaId: khatmaId ?? this.khatmaId,
    uid: uid ?? this.uid,
    slot: slot ?? this.slot,
    displayName: displayName ?? this.displayName,
    role: role ?? this.role,
    standby: standby ?? this.standby,
  );
  KhatmaMember copyWithCompanion(KhatmaMembersCompanion data) {
    return KhatmaMember(
      khatmaId: data.khatmaId.present ? data.khatmaId.value : this.khatmaId,
      uid: data.uid.present ? data.uid.value : this.uid,
      slot: data.slot.present ? data.slot.value : this.slot,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      role: data.role.present ? data.role.value : this.role,
      standby: data.standby.present ? data.standby.value : this.standby,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KhatmaMember(')
          ..write('khatmaId: $khatmaId, ')
          ..write('uid: $uid, ')
          ..write('slot: $slot, ')
          ..write('displayName: $displayName, ')
          ..write('role: $role, ')
          ..write('standby: $standby')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(khatmaId, uid, slot, displayName, role, standby);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KhatmaMember &&
          other.khatmaId == this.khatmaId &&
          other.uid == this.uid &&
          other.slot == this.slot &&
          other.displayName == this.displayName &&
          other.role == this.role &&
          other.standby == this.standby);
}

class KhatmaMembersCompanion extends UpdateCompanion<KhatmaMember> {
  final Value<String> khatmaId;
  final Value<String> uid;
  final Value<int> slot;
  final Value<String> displayName;
  final Value<String> role;
  final Value<bool> standby;
  final Value<int> rowid;
  const KhatmaMembersCompanion({
    this.khatmaId = const Value.absent(),
    this.uid = const Value.absent(),
    this.slot = const Value.absent(),
    this.displayName = const Value.absent(),
    this.role = const Value.absent(),
    this.standby = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  KhatmaMembersCompanion.insert({
    required String khatmaId,
    required String uid,
    required int slot,
    required String displayName,
    required String role,
    required bool standby,
    this.rowid = const Value.absent(),
  }) : khatmaId = Value(khatmaId),
       uid = Value(uid),
       slot = Value(slot),
       displayName = Value(displayName),
       role = Value(role),
       standby = Value(standby);
  static Insertable<KhatmaMember> custom({
    Expression<String>? khatmaId,
    Expression<String>? uid,
    Expression<int>? slot,
    Expression<String>? displayName,
    Expression<String>? role,
    Expression<bool>? standby,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (khatmaId != null) 'khatma_id': khatmaId,
      if (uid != null) 'uid': uid,
      if (slot != null) 'slot': slot,
      if (displayName != null) 'display_name': displayName,
      if (role != null) 'role': role,
      if (standby != null) 'standby': standby,
      if (rowid != null) 'rowid': rowid,
    });
  }

  KhatmaMembersCompanion copyWith({
    Value<String>? khatmaId,
    Value<String>? uid,
    Value<int>? slot,
    Value<String>? displayName,
    Value<String>? role,
    Value<bool>? standby,
    Value<int>? rowid,
  }) {
    return KhatmaMembersCompanion(
      khatmaId: khatmaId ?? this.khatmaId,
      uid: uid ?? this.uid,
      slot: slot ?? this.slot,
      displayName: displayName ?? this.displayName,
      role: role ?? this.role,
      standby: standby ?? this.standby,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (khatmaId.present) {
      map['khatma_id'] = Variable<String>(khatmaId.value);
    }
    if (uid.present) {
      map['uid'] = Variable<String>(uid.value);
    }
    if (slot.present) {
      map['slot'] = Variable<int>(slot.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (standby.present) {
      map['standby'] = Variable<bool>(standby.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KhatmaMembersCompanion(')
          ..write('khatmaId: $khatmaId, ')
          ..write('uid: $uid, ')
          ..write('slot: $slot, ')
          ..write('displayName: $displayName, ')
          ..write('role: $role, ')
          ..write('standby: $standby, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $KhatmaProfilesTable extends KhatmaProfiles
    with TableInfo<$KhatmaProfilesTable, KhatmaProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KhatmaProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _uidMeta = const VerificationMeta('uid');
  @override
  late final GeneratedColumn<String> uid = GeneratedColumn<String>(
    'uid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<KhatmaGender, String> gender =
      GeneratedColumn<String>(
        'gender',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<KhatmaGender>($KhatmaProfilesTable.$convertergender);
  @override
  List<GeneratedColumn> get $columns => [uid, name, gender];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'khatma_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<KhatmaProfile> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('uid')) {
      context.handle(
        _uidMeta,
        uid.isAcceptableOrUnknown(data['uid']!, _uidMeta),
      );
    } else if (isInserting) {
      context.missing(_uidMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {uid};
  @override
  KhatmaProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KhatmaProfile(
      uid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uid'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      gender: $KhatmaProfilesTable.$convertergender.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}gender'],
        )!,
      ),
    );
  }

  @override
  $KhatmaProfilesTable createAlias(String alias) {
    return $KhatmaProfilesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<KhatmaGender, String, String> $convertergender =
      const EnumNameConverter<KhatmaGender>(KhatmaGender.values);
}

class KhatmaProfile extends DataClass implements Insertable<KhatmaProfile> {
  final String uid;
  final String name;
  final KhatmaGender gender;
  const KhatmaProfile({
    required this.uid,
    required this.name,
    required this.gender,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['uid'] = Variable<String>(uid);
    map['name'] = Variable<String>(name);
    {
      map['gender'] = Variable<String>(
        $KhatmaProfilesTable.$convertergender.toSql(gender),
      );
    }
    return map;
  }

  KhatmaProfilesCompanion toCompanion(bool nullToAbsent) {
    return KhatmaProfilesCompanion(
      uid: Value(uid),
      name: Value(name),
      gender: Value(gender),
    );
  }

  factory KhatmaProfile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KhatmaProfile(
      uid: serializer.fromJson<String>(json['uid']),
      name: serializer.fromJson<String>(json['name']),
      gender: $KhatmaProfilesTable.$convertergender.fromJson(
        serializer.fromJson<String>(json['gender']),
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uid': serializer.toJson<String>(uid),
      'name': serializer.toJson<String>(name),
      'gender': serializer.toJson<String>(
        $KhatmaProfilesTable.$convertergender.toJson(gender),
      ),
    };
  }

  KhatmaProfile copyWith({String? uid, String? name, KhatmaGender? gender}) =>
      KhatmaProfile(
        uid: uid ?? this.uid,
        name: name ?? this.name,
        gender: gender ?? this.gender,
      );
  KhatmaProfile copyWithCompanion(KhatmaProfilesCompanion data) {
    return KhatmaProfile(
      uid: data.uid.present ? data.uid.value : this.uid,
      name: data.name.present ? data.name.value : this.name,
      gender: data.gender.present ? data.gender.value : this.gender,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KhatmaProfile(')
          ..write('uid: $uid, ')
          ..write('name: $name, ')
          ..write('gender: $gender')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(uid, name, gender);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KhatmaProfile &&
          other.uid == this.uid &&
          other.name == this.name &&
          other.gender == this.gender);
}

class KhatmaProfilesCompanion extends UpdateCompanion<KhatmaProfile> {
  final Value<String> uid;
  final Value<String> name;
  final Value<KhatmaGender> gender;
  final Value<int> rowid;
  const KhatmaProfilesCompanion({
    this.uid = const Value.absent(),
    this.name = const Value.absent(),
    this.gender = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  KhatmaProfilesCompanion.insert({
    required String uid,
    required String name,
    required KhatmaGender gender,
    this.rowid = const Value.absent(),
  }) : uid = Value(uid),
       name = Value(name),
       gender = Value(gender);
  static Insertable<KhatmaProfile> custom({
    Expression<String>? uid,
    Expression<String>? name,
    Expression<String>? gender,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uid != null) 'uid': uid,
      if (name != null) 'name': name,
      if (gender != null) 'gender': gender,
      if (rowid != null) 'rowid': rowid,
    });
  }

  KhatmaProfilesCompanion copyWith({
    Value<String>? uid,
    Value<String>? name,
    Value<KhatmaGender>? gender,
    Value<int>? rowid,
  }) {
    return KhatmaProfilesCompanion(
      uid: uid ?? this.uid,
      name: name ?? this.name,
      gender: gender ?? this.gender,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uid.present) {
      map['uid'] = Variable<String>(uid.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (gender.present) {
      map['gender'] = Variable<String>(
        $KhatmaProfilesTable.$convertergender.toSql(gender.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KhatmaProfilesCompanion(')
          ..write('uid: $uid, ')
          ..write('name: $name, ')
          ..write('gender: $gender, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HomeReadingsTable extends HomeReadings
    with TableInfo<$HomeReadingsTable, HomeReading> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HomeReadingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _khatmaIdMeta = const VerificationMeta(
    'khatmaId',
  );
  @override
  late final GeneratedColumn<String> khatmaId = GeneratedColumn<String>(
    'khatma_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES khatmas_table (id)',
    ),
  );
  static const VerificationMeta _assignmentIdMeta = const VerificationMeta(
    'assignmentId',
  );
  @override
  late final GeneratedColumn<String> assignmentId = GeneratedColumn<String>(
    'assignment_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cycleMeta = const VerificationMeta('cycle');
  @override
  late final GeneratedColumn<int> cycle = GeneratedColumn<int>(
    'cycle',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uidMeta = const VerificationMeta('uid');
  @override
  late final GeneratedColumn<String> uid = GeneratedColumn<String>(
    'uid',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _slotMeta = const VerificationMeta('slot');
  @override
  late final GeneratedColumn<int> slot = GeneratedColumn<int>(
    'slot',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _juzMeta = const VerificationMeta('juz');
  @override
  late final GeneratedColumn<int> juz = GeneratedColumn<int>(
    'juz',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _doneAtMeta = const VerificationMeta('doneAt');
  @override
  late final GeneratedColumn<DateTime> doneAt = GeneratedColumn<DateTime>(
    'done_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _substituteForMeta = const VerificationMeta(
    'substituteFor',
  );
  @override
  late final GeneratedColumn<String> substituteFor = GeneratedColumn<String>(
    'substitute_for',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _readerUidMeta = const VerificationMeta(
    'readerUid',
  );
  @override
  late final GeneratedColumn<String> readerUid = GeneratedColumn<String>(
    'reader_uid',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pendingSyncMeta = const VerificationMeta(
    'pendingSync',
  );
  @override
  late final GeneratedColumn<bool> pendingSync = GeneratedColumn<bool>(
    'pending_sync',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pending_sync" IN (0, 1))',
    ),
  );
  static const VerificationMeta _syncErrorMeta = const VerificationMeta(
    'syncError',
  );
  @override
  late final GeneratedColumn<String> syncError = GeneratedColumn<String>(
    'sync_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    khatmaId,
    assignmentId,
    cycle,
    uid,
    slot,
    juz,
    doneAt,
    note,
    substituteFor,
    readerUid,
    pendingSync,
    syncError,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'home_readings';
  @override
  VerificationContext validateIntegrity(
    Insertable<HomeReading> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('khatma_id')) {
      context.handle(
        _khatmaIdMeta,
        khatmaId.isAcceptableOrUnknown(data['khatma_id']!, _khatmaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_khatmaIdMeta);
    }
    if (data.containsKey('assignment_id')) {
      context.handle(
        _assignmentIdMeta,
        assignmentId.isAcceptableOrUnknown(
          data['assignment_id']!,
          _assignmentIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_assignmentIdMeta);
    }
    if (data.containsKey('cycle')) {
      context.handle(
        _cycleMeta,
        cycle.isAcceptableOrUnknown(data['cycle']!, _cycleMeta),
      );
    } else if (isInserting) {
      context.missing(_cycleMeta);
    }
    if (data.containsKey('uid')) {
      context.handle(
        _uidMeta,
        uid.isAcceptableOrUnknown(data['uid']!, _uidMeta),
      );
    }
    if (data.containsKey('slot')) {
      context.handle(
        _slotMeta,
        slot.isAcceptableOrUnknown(data['slot']!, _slotMeta),
      );
    } else if (isInserting) {
      context.missing(_slotMeta);
    }
    if (data.containsKey('juz')) {
      context.handle(
        _juzMeta,
        juz.isAcceptableOrUnknown(data['juz']!, _juzMeta),
      );
    } else if (isInserting) {
      context.missing(_juzMeta);
    }
    if (data.containsKey('done_at')) {
      context.handle(
        _doneAtMeta,
        doneAt.isAcceptableOrUnknown(data['done_at']!, _doneAtMeta),
      );
    } else if (isInserting) {
      context.missing(_doneAtMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('substitute_for')) {
      context.handle(
        _substituteForMeta,
        substituteFor.isAcceptableOrUnknown(
          data['substitute_for']!,
          _substituteForMeta,
        ),
      );
    }
    if (data.containsKey('reader_uid')) {
      context.handle(
        _readerUidMeta,
        readerUid.isAcceptableOrUnknown(data['reader_uid']!, _readerUidMeta),
      );
    }
    if (data.containsKey('pending_sync')) {
      context.handle(
        _pendingSyncMeta,
        pendingSync.isAcceptableOrUnknown(
          data['pending_sync']!,
          _pendingSyncMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_pendingSyncMeta);
    }
    if (data.containsKey('sync_error')) {
      context.handle(
        _syncErrorMeta,
        syncError.isAcceptableOrUnknown(data['sync_error']!, _syncErrorMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {khatmaId, assignmentId};
  @override
  HomeReading map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HomeReading(
      khatmaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}khatma_id'],
      )!,
      assignmentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}assignment_id'],
      )!,
      cycle: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cycle'],
      )!,
      uid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uid'],
      ),
      slot: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}slot'],
      )!,
      juz: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}juz'],
      )!,
      doneAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}done_at'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      substituteFor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}substitute_for'],
      ),
      readerUid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reader_uid'],
      ),
      pendingSync: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pending_sync'],
      )!,
      syncError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_error'],
      ),
    );
  }

  @override
  $HomeReadingsTable createAlias(String alias) {
    return $HomeReadingsTable(attachedDatabase, alias);
  }
}

class HomeReading extends DataClass implements Insertable<HomeReading> {
  final String khatmaId;
  final String assignmentId;
  final int cycle;
  final String? uid;
  final int slot;
  final int juz;
  final DateTime doneAt;
  final String? note;
  final String? substituteFor;
  final String? readerUid;
  final bool pendingSync;
  final String? syncError;
  const HomeReading({
    required this.khatmaId,
    required this.assignmentId,
    required this.cycle,
    this.uid,
    required this.slot,
    required this.juz,
    required this.doneAt,
    this.note,
    this.substituteFor,
    this.readerUid,
    required this.pendingSync,
    this.syncError,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['khatma_id'] = Variable<String>(khatmaId);
    map['assignment_id'] = Variable<String>(assignmentId);
    map['cycle'] = Variable<int>(cycle);
    if (!nullToAbsent || uid != null) {
      map['uid'] = Variable<String>(uid);
    }
    map['slot'] = Variable<int>(slot);
    map['juz'] = Variable<int>(juz);
    map['done_at'] = Variable<DateTime>(doneAt);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    if (!nullToAbsent || substituteFor != null) {
      map['substitute_for'] = Variable<String>(substituteFor);
    }
    if (!nullToAbsent || readerUid != null) {
      map['reader_uid'] = Variable<String>(readerUid);
    }
    map['pending_sync'] = Variable<bool>(pendingSync);
    if (!nullToAbsent || syncError != null) {
      map['sync_error'] = Variable<String>(syncError);
    }
    return map;
  }

  HomeReadingsCompanion toCompanion(bool nullToAbsent) {
    return HomeReadingsCompanion(
      khatmaId: Value(khatmaId),
      assignmentId: Value(assignmentId),
      cycle: Value(cycle),
      uid: uid == null && nullToAbsent ? const Value.absent() : Value(uid),
      slot: Value(slot),
      juz: Value(juz),
      doneAt: Value(doneAt),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      substituteFor: substituteFor == null && nullToAbsent
          ? const Value.absent()
          : Value(substituteFor),
      readerUid: readerUid == null && nullToAbsent
          ? const Value.absent()
          : Value(readerUid),
      pendingSync: Value(pendingSync),
      syncError: syncError == null && nullToAbsent
          ? const Value.absent()
          : Value(syncError),
    );
  }

  factory HomeReading.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HomeReading(
      khatmaId: serializer.fromJson<String>(json['khatmaId']),
      assignmentId: serializer.fromJson<String>(json['assignmentId']),
      cycle: serializer.fromJson<int>(json['cycle']),
      uid: serializer.fromJson<String?>(json['uid']),
      slot: serializer.fromJson<int>(json['slot']),
      juz: serializer.fromJson<int>(json['juz']),
      doneAt: serializer.fromJson<DateTime>(json['doneAt']),
      note: serializer.fromJson<String?>(json['note']),
      substituteFor: serializer.fromJson<String?>(json['substituteFor']),
      readerUid: serializer.fromJson<String?>(json['readerUid']),
      pendingSync: serializer.fromJson<bool>(json['pendingSync']),
      syncError: serializer.fromJson<String?>(json['syncError']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'khatmaId': serializer.toJson<String>(khatmaId),
      'assignmentId': serializer.toJson<String>(assignmentId),
      'cycle': serializer.toJson<int>(cycle),
      'uid': serializer.toJson<String?>(uid),
      'slot': serializer.toJson<int>(slot),
      'juz': serializer.toJson<int>(juz),
      'doneAt': serializer.toJson<DateTime>(doneAt),
      'note': serializer.toJson<String?>(note),
      'substituteFor': serializer.toJson<String?>(substituteFor),
      'readerUid': serializer.toJson<String?>(readerUid),
      'pendingSync': serializer.toJson<bool>(pendingSync),
      'syncError': serializer.toJson<String?>(syncError),
    };
  }

  HomeReading copyWith({
    String? khatmaId,
    String? assignmentId,
    int? cycle,
    Value<String?> uid = const Value.absent(),
    int? slot,
    int? juz,
    DateTime? doneAt,
    Value<String?> note = const Value.absent(),
    Value<String?> substituteFor = const Value.absent(),
    Value<String?> readerUid = const Value.absent(),
    bool? pendingSync,
    Value<String?> syncError = const Value.absent(),
  }) => HomeReading(
    khatmaId: khatmaId ?? this.khatmaId,
    assignmentId: assignmentId ?? this.assignmentId,
    cycle: cycle ?? this.cycle,
    uid: uid.present ? uid.value : this.uid,
    slot: slot ?? this.slot,
    juz: juz ?? this.juz,
    doneAt: doneAt ?? this.doneAt,
    note: note.present ? note.value : this.note,
    substituteFor: substituteFor.present
        ? substituteFor.value
        : this.substituteFor,
    readerUid: readerUid.present ? readerUid.value : this.readerUid,
    pendingSync: pendingSync ?? this.pendingSync,
    syncError: syncError.present ? syncError.value : this.syncError,
  );
  HomeReading copyWithCompanion(HomeReadingsCompanion data) {
    return HomeReading(
      khatmaId: data.khatmaId.present ? data.khatmaId.value : this.khatmaId,
      assignmentId: data.assignmentId.present
          ? data.assignmentId.value
          : this.assignmentId,
      cycle: data.cycle.present ? data.cycle.value : this.cycle,
      uid: data.uid.present ? data.uid.value : this.uid,
      slot: data.slot.present ? data.slot.value : this.slot,
      juz: data.juz.present ? data.juz.value : this.juz,
      doneAt: data.doneAt.present ? data.doneAt.value : this.doneAt,
      note: data.note.present ? data.note.value : this.note,
      substituteFor: data.substituteFor.present
          ? data.substituteFor.value
          : this.substituteFor,
      readerUid: data.readerUid.present ? data.readerUid.value : this.readerUid,
      pendingSync: data.pendingSync.present
          ? data.pendingSync.value
          : this.pendingSync,
      syncError: data.syncError.present ? data.syncError.value : this.syncError,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HomeReading(')
          ..write('khatmaId: $khatmaId, ')
          ..write('assignmentId: $assignmentId, ')
          ..write('cycle: $cycle, ')
          ..write('uid: $uid, ')
          ..write('slot: $slot, ')
          ..write('juz: $juz, ')
          ..write('doneAt: $doneAt, ')
          ..write('note: $note, ')
          ..write('substituteFor: $substituteFor, ')
          ..write('readerUid: $readerUid, ')
          ..write('pendingSync: $pendingSync, ')
          ..write('syncError: $syncError')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    khatmaId,
    assignmentId,
    cycle,
    uid,
    slot,
    juz,
    doneAt,
    note,
    substituteFor,
    readerUid,
    pendingSync,
    syncError,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HomeReading &&
          other.khatmaId == this.khatmaId &&
          other.assignmentId == this.assignmentId &&
          other.cycle == this.cycle &&
          other.uid == this.uid &&
          other.slot == this.slot &&
          other.juz == this.juz &&
          other.doneAt == this.doneAt &&
          other.note == this.note &&
          other.substituteFor == this.substituteFor &&
          other.readerUid == this.readerUid &&
          other.pendingSync == this.pendingSync &&
          other.syncError == this.syncError);
}

class HomeReadingsCompanion extends UpdateCompanion<HomeReading> {
  final Value<String> khatmaId;
  final Value<String> assignmentId;
  final Value<int> cycle;
  final Value<String?> uid;
  final Value<int> slot;
  final Value<int> juz;
  final Value<DateTime> doneAt;
  final Value<String?> note;
  final Value<String?> substituteFor;
  final Value<String?> readerUid;
  final Value<bool> pendingSync;
  final Value<String?> syncError;
  final Value<int> rowid;
  const HomeReadingsCompanion({
    this.khatmaId = const Value.absent(),
    this.assignmentId = const Value.absent(),
    this.cycle = const Value.absent(),
    this.uid = const Value.absent(),
    this.slot = const Value.absent(),
    this.juz = const Value.absent(),
    this.doneAt = const Value.absent(),
    this.note = const Value.absent(),
    this.substituteFor = const Value.absent(),
    this.readerUid = const Value.absent(),
    this.pendingSync = const Value.absent(),
    this.syncError = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HomeReadingsCompanion.insert({
    required String khatmaId,
    required String assignmentId,
    required int cycle,
    this.uid = const Value.absent(),
    required int slot,
    required int juz,
    required DateTime doneAt,
    this.note = const Value.absent(),
    this.substituteFor = const Value.absent(),
    this.readerUid = const Value.absent(),
    required bool pendingSync,
    this.syncError = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : khatmaId = Value(khatmaId),
       assignmentId = Value(assignmentId),
       cycle = Value(cycle),
       slot = Value(slot),
       juz = Value(juz),
       doneAt = Value(doneAt),
       pendingSync = Value(pendingSync);
  static Insertable<HomeReading> custom({
    Expression<String>? khatmaId,
    Expression<String>? assignmentId,
    Expression<int>? cycle,
    Expression<String>? uid,
    Expression<int>? slot,
    Expression<int>? juz,
    Expression<DateTime>? doneAt,
    Expression<String>? note,
    Expression<String>? substituteFor,
    Expression<String>? readerUid,
    Expression<bool>? pendingSync,
    Expression<String>? syncError,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (khatmaId != null) 'khatma_id': khatmaId,
      if (assignmentId != null) 'assignment_id': assignmentId,
      if (cycle != null) 'cycle': cycle,
      if (uid != null) 'uid': uid,
      if (slot != null) 'slot': slot,
      if (juz != null) 'juz': juz,
      if (doneAt != null) 'done_at': doneAt,
      if (note != null) 'note': note,
      if (substituteFor != null) 'substitute_for': substituteFor,
      if (readerUid != null) 'reader_uid': readerUid,
      if (pendingSync != null) 'pending_sync': pendingSync,
      if (syncError != null) 'sync_error': syncError,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HomeReadingsCompanion copyWith({
    Value<String>? khatmaId,
    Value<String>? assignmentId,
    Value<int>? cycle,
    Value<String?>? uid,
    Value<int>? slot,
    Value<int>? juz,
    Value<DateTime>? doneAt,
    Value<String?>? note,
    Value<String?>? substituteFor,
    Value<String?>? readerUid,
    Value<bool>? pendingSync,
    Value<String?>? syncError,
    Value<int>? rowid,
  }) {
    return HomeReadingsCompanion(
      khatmaId: khatmaId ?? this.khatmaId,
      assignmentId: assignmentId ?? this.assignmentId,
      cycle: cycle ?? this.cycle,
      uid: uid ?? this.uid,
      slot: slot ?? this.slot,
      juz: juz ?? this.juz,
      doneAt: doneAt ?? this.doneAt,
      note: note ?? this.note,
      substituteFor: substituteFor ?? this.substituteFor,
      readerUid: readerUid ?? this.readerUid,
      pendingSync: pendingSync ?? this.pendingSync,
      syncError: syncError ?? this.syncError,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (khatmaId.present) {
      map['khatma_id'] = Variable<String>(khatmaId.value);
    }
    if (assignmentId.present) {
      map['assignment_id'] = Variable<String>(assignmentId.value);
    }
    if (cycle.present) {
      map['cycle'] = Variable<int>(cycle.value);
    }
    if (uid.present) {
      map['uid'] = Variable<String>(uid.value);
    }
    if (slot.present) {
      map['slot'] = Variable<int>(slot.value);
    }
    if (juz.present) {
      map['juz'] = Variable<int>(juz.value);
    }
    if (doneAt.present) {
      map['done_at'] = Variable<DateTime>(doneAt.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (substituteFor.present) {
      map['substitute_for'] = Variable<String>(substituteFor.value);
    }
    if (readerUid.present) {
      map['reader_uid'] = Variable<String>(readerUid.value);
    }
    if (pendingSync.present) {
      map['pending_sync'] = Variable<bool>(pendingSync.value);
    }
    if (syncError.present) {
      map['sync_error'] = Variable<String>(syncError.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HomeReadingsCompanion(')
          ..write('khatmaId: $khatmaId, ')
          ..write('assignmentId: $assignmentId, ')
          ..write('cycle: $cycle, ')
          ..write('uid: $uid, ')
          ..write('slot: $slot, ')
          ..write('juz: $juz, ')
          ..write('doneAt: $doneAt, ')
          ..write('note: $note, ')
          ..write('substituteFor: $substituteFor, ')
          ..write('readerUid: $readerUid, ')
          ..write('pendingSync: $pendingSync, ')
          ..write('syncError: $syncError, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VacantAssignmentsTable extends VacantAssignments
    with TableInfo<$VacantAssignmentsTable, VacantAssignment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VacantAssignmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _khatmaIdMeta = const VerificationMeta(
    'khatmaId',
  );
  @override
  late final GeneratedColumn<String> khatmaId = GeneratedColumn<String>(
    'khatma_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES khatmas_table (id)',
    ),
  );
  static const VerificationMeta _cycleMeta = const VerificationMeta('cycle');
  @override
  late final GeneratedColumn<int> cycle = GeneratedColumn<int>(
    'cycle',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _slotMeta = const VerificationMeta('slot');
  @override
  late final GeneratedColumn<int> slot = GeneratedColumn<int>(
    'slot',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _readerUidMeta = const VerificationMeta(
    'readerUid',
  );
  @override
  late final GeneratedColumn<String> readerUid = GeneratedColumn<String>(
    'reader_uid',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isVacantMeta = const VerificationMeta(
    'isVacant',
  );
  @override
  late final GeneratedColumn<bool> isVacant = GeneratedColumn<bool>(
    'is_vacant',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_vacant" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    khatmaId,
    cycle,
    slot,
    readerUid,
    isVacant,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vacant_assignments';
  @override
  VerificationContext validateIntegrity(
    Insertable<VacantAssignment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('khatma_id')) {
      context.handle(
        _khatmaIdMeta,
        khatmaId.isAcceptableOrUnknown(data['khatma_id']!, _khatmaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_khatmaIdMeta);
    }
    if (data.containsKey('cycle')) {
      context.handle(
        _cycleMeta,
        cycle.isAcceptableOrUnknown(data['cycle']!, _cycleMeta),
      );
    } else if (isInserting) {
      context.missing(_cycleMeta);
    }
    if (data.containsKey('slot')) {
      context.handle(
        _slotMeta,
        slot.isAcceptableOrUnknown(data['slot']!, _slotMeta),
      );
    } else if (isInserting) {
      context.missing(_slotMeta);
    }
    if (data.containsKey('reader_uid')) {
      context.handle(
        _readerUidMeta,
        readerUid.isAcceptableOrUnknown(data['reader_uid']!, _readerUidMeta),
      );
    }
    if (data.containsKey('is_vacant')) {
      context.handle(
        _isVacantMeta,
        isVacant.isAcceptableOrUnknown(data['is_vacant']!, _isVacantMeta),
      );
    } else if (isInserting) {
      context.missing(_isVacantMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {khatmaId, cycle, slot};
  @override
  VacantAssignment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VacantAssignment(
      khatmaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}khatma_id'],
      )!,
      cycle: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cycle'],
      )!,
      slot: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}slot'],
      )!,
      readerUid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reader_uid'],
      ),
      isVacant: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_vacant'],
      )!,
    );
  }

  @override
  $VacantAssignmentsTable createAlias(String alias) {
    return $VacantAssignmentsTable(attachedDatabase, alias);
  }
}

class VacantAssignment extends DataClass
    implements Insertable<VacantAssignment> {
  final String khatmaId;
  final int cycle;
  final int slot;
  final String? readerUid;
  final bool isVacant;
  const VacantAssignment({
    required this.khatmaId,
    required this.cycle,
    required this.slot,
    this.readerUid,
    required this.isVacant,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['khatma_id'] = Variable<String>(khatmaId);
    map['cycle'] = Variable<int>(cycle);
    map['slot'] = Variable<int>(slot);
    if (!nullToAbsent || readerUid != null) {
      map['reader_uid'] = Variable<String>(readerUid);
    }
    map['is_vacant'] = Variable<bool>(isVacant);
    return map;
  }

  VacantAssignmentsCompanion toCompanion(bool nullToAbsent) {
    return VacantAssignmentsCompanion(
      khatmaId: Value(khatmaId),
      cycle: Value(cycle),
      slot: Value(slot),
      readerUid: readerUid == null && nullToAbsent
          ? const Value.absent()
          : Value(readerUid),
      isVacant: Value(isVacant),
    );
  }

  factory VacantAssignment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VacantAssignment(
      khatmaId: serializer.fromJson<String>(json['khatmaId']),
      cycle: serializer.fromJson<int>(json['cycle']),
      slot: serializer.fromJson<int>(json['slot']),
      readerUid: serializer.fromJson<String?>(json['readerUid']),
      isVacant: serializer.fromJson<bool>(json['isVacant']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'khatmaId': serializer.toJson<String>(khatmaId),
      'cycle': serializer.toJson<int>(cycle),
      'slot': serializer.toJson<int>(slot),
      'readerUid': serializer.toJson<String?>(readerUid),
      'isVacant': serializer.toJson<bool>(isVacant),
    };
  }

  VacantAssignment copyWith({
    String? khatmaId,
    int? cycle,
    int? slot,
    Value<String?> readerUid = const Value.absent(),
    bool? isVacant,
  }) => VacantAssignment(
    khatmaId: khatmaId ?? this.khatmaId,
    cycle: cycle ?? this.cycle,
    slot: slot ?? this.slot,
    readerUid: readerUid.present ? readerUid.value : this.readerUid,
    isVacant: isVacant ?? this.isVacant,
  );
  VacantAssignment copyWithCompanion(VacantAssignmentsCompanion data) {
    return VacantAssignment(
      khatmaId: data.khatmaId.present ? data.khatmaId.value : this.khatmaId,
      cycle: data.cycle.present ? data.cycle.value : this.cycle,
      slot: data.slot.present ? data.slot.value : this.slot,
      readerUid: data.readerUid.present ? data.readerUid.value : this.readerUid,
      isVacant: data.isVacant.present ? data.isVacant.value : this.isVacant,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VacantAssignment(')
          ..write('khatmaId: $khatmaId, ')
          ..write('cycle: $cycle, ')
          ..write('slot: $slot, ')
          ..write('readerUid: $readerUid, ')
          ..write('isVacant: $isVacant')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(khatmaId, cycle, slot, readerUid, isVacant);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VacantAssignment &&
          other.khatmaId == this.khatmaId &&
          other.cycle == this.cycle &&
          other.slot == this.slot &&
          other.readerUid == this.readerUid &&
          other.isVacant == this.isVacant);
}

class VacantAssignmentsCompanion extends UpdateCompanion<VacantAssignment> {
  final Value<String> khatmaId;
  final Value<int> cycle;
  final Value<int> slot;
  final Value<String?> readerUid;
  final Value<bool> isVacant;
  final Value<int> rowid;
  const VacantAssignmentsCompanion({
    this.khatmaId = const Value.absent(),
    this.cycle = const Value.absent(),
    this.slot = const Value.absent(),
    this.readerUid = const Value.absent(),
    this.isVacant = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VacantAssignmentsCompanion.insert({
    required String khatmaId,
    required int cycle,
    required int slot,
    this.readerUid = const Value.absent(),
    required bool isVacant,
    this.rowid = const Value.absent(),
  }) : khatmaId = Value(khatmaId),
       cycle = Value(cycle),
       slot = Value(slot),
       isVacant = Value(isVacant);
  static Insertable<VacantAssignment> custom({
    Expression<String>? khatmaId,
    Expression<int>? cycle,
    Expression<int>? slot,
    Expression<String>? readerUid,
    Expression<bool>? isVacant,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (khatmaId != null) 'khatma_id': khatmaId,
      if (cycle != null) 'cycle': cycle,
      if (slot != null) 'slot': slot,
      if (readerUid != null) 'reader_uid': readerUid,
      if (isVacant != null) 'is_vacant': isVacant,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VacantAssignmentsCompanion copyWith({
    Value<String>? khatmaId,
    Value<int>? cycle,
    Value<int>? slot,
    Value<String?>? readerUid,
    Value<bool>? isVacant,
    Value<int>? rowid,
  }) {
    return VacantAssignmentsCompanion(
      khatmaId: khatmaId ?? this.khatmaId,
      cycle: cycle ?? this.cycle,
      slot: slot ?? this.slot,
      readerUid: readerUid ?? this.readerUid,
      isVacant: isVacant ?? this.isVacant,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (khatmaId.present) {
      map['khatma_id'] = Variable<String>(khatmaId.value);
    }
    if (cycle.present) {
      map['cycle'] = Variable<int>(cycle.value);
    }
    if (slot.present) {
      map['slot'] = Variable<int>(slot.value);
    }
    if (readerUid.present) {
      map['reader_uid'] = Variable<String>(readerUid.value);
    }
    if (isVacant.present) {
      map['is_vacant'] = Variable<bool>(isVacant.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VacantAssignmentsCompanion(')
          ..write('khatmaId: $khatmaId, ')
          ..write('cycle: $cycle, ')
          ..write('slot: $slot, ')
          ..write('readerUid: $readerUid, ')
          ..write('isVacant: $isVacant, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WirdJournalsTable extends WirdJournals
    with TableInfo<$WirdJournalsTable, WirdJournal> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WirdJournalsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _khatmaIdMeta = const VerificationMeta(
    'khatmaId',
  );
  @override
  late final GeneratedColumn<String> khatmaId = GeneratedColumn<String>(
    'khatma_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cycleMeta = const VerificationMeta('cycle');
  @override
  late final GeneratedColumn<int> cycle = GeneratedColumn<int>(
    'cycle',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uidMeta = const VerificationMeta('uid');
  @override
  late final GeneratedColumn<String> uid = GeneratedColumn<String>(
    'uid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _helpJuzMeta = const VerificationMeta(
    'helpJuz',
  );
  @override
  late final GeneratedColumn<int> helpJuz = GeneratedColumn<int>(
    'help_juz',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pendingSyncMeta = const VerificationMeta(
    'pendingSync',
  );
  @override
  late final GeneratedColumn<bool> pendingSync = GeneratedColumn<bool>(
    'pending_sync',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pending_sync" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    khatmaId,
    cycle,
    uid,
    note,
    helpJuz,
    pendingSync,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'wird_journals';
  @override
  VerificationContext validateIntegrity(
    Insertable<WirdJournal> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('khatma_id')) {
      context.handle(
        _khatmaIdMeta,
        khatmaId.isAcceptableOrUnknown(data['khatma_id']!, _khatmaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_khatmaIdMeta);
    }
    if (data.containsKey('cycle')) {
      context.handle(
        _cycleMeta,
        cycle.isAcceptableOrUnknown(data['cycle']!, _cycleMeta),
      );
    } else if (isInserting) {
      context.missing(_cycleMeta);
    }
    if (data.containsKey('uid')) {
      context.handle(
        _uidMeta,
        uid.isAcceptableOrUnknown(data['uid']!, _uidMeta),
      );
    } else if (isInserting) {
      context.missing(_uidMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('help_juz')) {
      context.handle(
        _helpJuzMeta,
        helpJuz.isAcceptableOrUnknown(data['help_juz']!, _helpJuzMeta),
      );
    }
    if (data.containsKey('pending_sync')) {
      context.handle(
        _pendingSyncMeta,
        pendingSync.isAcceptableOrUnknown(
          data['pending_sync']!,
          _pendingSyncMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {khatmaId, cycle, uid};
  @override
  WirdJournal map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WirdJournal(
      khatmaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}khatma_id'],
      )!,
      cycle: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cycle'],
      )!,
      uid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uid'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      helpJuz: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}help_juz'],
      ),
      pendingSync: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pending_sync'],
      )!,
    );
  }

  @override
  $WirdJournalsTable createAlias(String alias) {
    return $WirdJournalsTable(attachedDatabase, alias);
  }
}

class WirdJournal extends DataClass implements Insertable<WirdJournal> {
  final String khatmaId;
  final int cycle;
  final String uid;
  final String note;
  final int? helpJuz;
  final bool pendingSync;
  const WirdJournal({
    required this.khatmaId,
    required this.cycle,
    required this.uid,
    required this.note,
    this.helpJuz,
    required this.pendingSync,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['khatma_id'] = Variable<String>(khatmaId);
    map['cycle'] = Variable<int>(cycle);
    map['uid'] = Variable<String>(uid);
    map['note'] = Variable<String>(note);
    if (!nullToAbsent || helpJuz != null) {
      map['help_juz'] = Variable<int>(helpJuz);
    }
    map['pending_sync'] = Variable<bool>(pendingSync);
    return map;
  }

  WirdJournalsCompanion toCompanion(bool nullToAbsent) {
    return WirdJournalsCompanion(
      khatmaId: Value(khatmaId),
      cycle: Value(cycle),
      uid: Value(uid),
      note: Value(note),
      helpJuz: helpJuz == null && nullToAbsent
          ? const Value.absent()
          : Value(helpJuz),
      pendingSync: Value(pendingSync),
    );
  }

  factory WirdJournal.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WirdJournal(
      khatmaId: serializer.fromJson<String>(json['khatmaId']),
      cycle: serializer.fromJson<int>(json['cycle']),
      uid: serializer.fromJson<String>(json['uid']),
      note: serializer.fromJson<String>(json['note']),
      helpJuz: serializer.fromJson<int?>(json['helpJuz']),
      pendingSync: serializer.fromJson<bool>(json['pendingSync']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'khatmaId': serializer.toJson<String>(khatmaId),
      'cycle': serializer.toJson<int>(cycle),
      'uid': serializer.toJson<String>(uid),
      'note': serializer.toJson<String>(note),
      'helpJuz': serializer.toJson<int?>(helpJuz),
      'pendingSync': serializer.toJson<bool>(pendingSync),
    };
  }

  WirdJournal copyWith({
    String? khatmaId,
    int? cycle,
    String? uid,
    String? note,
    Value<int?> helpJuz = const Value.absent(),
    bool? pendingSync,
  }) => WirdJournal(
    khatmaId: khatmaId ?? this.khatmaId,
    cycle: cycle ?? this.cycle,
    uid: uid ?? this.uid,
    note: note ?? this.note,
    helpJuz: helpJuz.present ? helpJuz.value : this.helpJuz,
    pendingSync: pendingSync ?? this.pendingSync,
  );
  WirdJournal copyWithCompanion(WirdJournalsCompanion data) {
    return WirdJournal(
      khatmaId: data.khatmaId.present ? data.khatmaId.value : this.khatmaId,
      cycle: data.cycle.present ? data.cycle.value : this.cycle,
      uid: data.uid.present ? data.uid.value : this.uid,
      note: data.note.present ? data.note.value : this.note,
      helpJuz: data.helpJuz.present ? data.helpJuz.value : this.helpJuz,
      pendingSync: data.pendingSync.present
          ? data.pendingSync.value
          : this.pendingSync,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WirdJournal(')
          ..write('khatmaId: $khatmaId, ')
          ..write('cycle: $cycle, ')
          ..write('uid: $uid, ')
          ..write('note: $note, ')
          ..write('helpJuz: $helpJuz, ')
          ..write('pendingSync: $pendingSync')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(khatmaId, cycle, uid, note, helpJuz, pendingSync);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WirdJournal &&
          other.khatmaId == this.khatmaId &&
          other.cycle == this.cycle &&
          other.uid == this.uid &&
          other.note == this.note &&
          other.helpJuz == this.helpJuz &&
          other.pendingSync == this.pendingSync);
}

class WirdJournalsCompanion extends UpdateCompanion<WirdJournal> {
  final Value<String> khatmaId;
  final Value<int> cycle;
  final Value<String> uid;
  final Value<String> note;
  final Value<int?> helpJuz;
  final Value<bool> pendingSync;
  final Value<int> rowid;
  const WirdJournalsCompanion({
    this.khatmaId = const Value.absent(),
    this.cycle = const Value.absent(),
    this.uid = const Value.absent(),
    this.note = const Value.absent(),
    this.helpJuz = const Value.absent(),
    this.pendingSync = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WirdJournalsCompanion.insert({
    required String khatmaId,
    required int cycle,
    required String uid,
    this.note = const Value.absent(),
    this.helpJuz = const Value.absent(),
    this.pendingSync = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : khatmaId = Value(khatmaId),
       cycle = Value(cycle),
       uid = Value(uid);
  static Insertable<WirdJournal> custom({
    Expression<String>? khatmaId,
    Expression<int>? cycle,
    Expression<String>? uid,
    Expression<String>? note,
    Expression<int>? helpJuz,
    Expression<bool>? pendingSync,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (khatmaId != null) 'khatma_id': khatmaId,
      if (cycle != null) 'cycle': cycle,
      if (uid != null) 'uid': uid,
      if (note != null) 'note': note,
      if (helpJuz != null) 'help_juz': helpJuz,
      if (pendingSync != null) 'pending_sync': pendingSync,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WirdJournalsCompanion copyWith({
    Value<String>? khatmaId,
    Value<int>? cycle,
    Value<String>? uid,
    Value<String>? note,
    Value<int?>? helpJuz,
    Value<bool>? pendingSync,
    Value<int>? rowid,
  }) {
    return WirdJournalsCompanion(
      khatmaId: khatmaId ?? this.khatmaId,
      cycle: cycle ?? this.cycle,
      uid: uid ?? this.uid,
      note: note ?? this.note,
      helpJuz: helpJuz ?? this.helpJuz,
      pendingSync: pendingSync ?? this.pendingSync,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (khatmaId.present) {
      map['khatma_id'] = Variable<String>(khatmaId.value);
    }
    if (cycle.present) {
      map['cycle'] = Variable<int>(cycle.value);
    }
    if (uid.present) {
      map['uid'] = Variable<String>(uid.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (helpJuz.present) {
      map['help_juz'] = Variable<int>(helpJuz.value);
    }
    if (pendingSync.present) {
      map['pending_sync'] = Variable<bool>(pendingSync.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WirdJournalsCompanion(')
          ..write('khatmaId: $khatmaId, ')
          ..write('cycle: $cycle, ')
          ..write('uid: $uid, ')
          ..write('note: $note, ')
          ..write('helpJuz: $helpJuz, ')
          ..write('pendingSync: $pendingSync, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AccountProfilesTable extends AccountProfiles
    with TableInfo<$AccountProfilesTable, AccountProfileData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AccountProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _uidMeta = const VerificationMeta('uid');
  @override
  late final GeneratedColumn<String> uid = GeneratedColumn<String>(
    'uid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [uid, name];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'account_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<AccountProfileData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('uid')) {
      context.handle(
        _uidMeta,
        uid.isAcceptableOrUnknown(data['uid']!, _uidMeta),
      );
    } else if (isInserting) {
      context.missing(_uidMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {uid};
  @override
  AccountProfileData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AccountProfileData(
      uid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uid'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
    );
  }

  @override
  $AccountProfilesTable createAlias(String alias) {
    return $AccountProfilesTable(attachedDatabase, alias);
  }
}

class AccountProfileData extends DataClass
    implements Insertable<AccountProfileData> {
  final String uid;
  final String name;
  const AccountProfileData({required this.uid, required this.name});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['uid'] = Variable<String>(uid);
    map['name'] = Variable<String>(name);
    return map;
  }

  AccountProfilesCompanion toCompanion(bool nullToAbsent) {
    return AccountProfilesCompanion(uid: Value(uid), name: Value(name));
  }

  factory AccountProfileData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AccountProfileData(
      uid: serializer.fromJson<String>(json['uid']),
      name: serializer.fromJson<String>(json['name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uid': serializer.toJson<String>(uid),
      'name': serializer.toJson<String>(name),
    };
  }

  AccountProfileData copyWith({String? uid, String? name}) =>
      AccountProfileData(uid: uid ?? this.uid, name: name ?? this.name);
  AccountProfileData copyWithCompanion(AccountProfilesCompanion data) {
    return AccountProfileData(
      uid: data.uid.present ? data.uid.value : this.uid,
      name: data.name.present ? data.name.value : this.name,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AccountProfileData(')
          ..write('uid: $uid, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(uid, name);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AccountProfileData &&
          other.uid == this.uid &&
          other.name == this.name);
}

class AccountProfilesCompanion extends UpdateCompanion<AccountProfileData> {
  final Value<String> uid;
  final Value<String> name;
  final Value<int> rowid;
  const AccountProfilesCompanion({
    this.uid = const Value.absent(),
    this.name = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AccountProfilesCompanion.insert({
    required String uid,
    required String name,
    this.rowid = const Value.absent(),
  }) : uid = Value(uid),
       name = Value(name);
  static Insertable<AccountProfileData> custom({
    Expression<String>? uid,
    Expression<String>? name,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uid != null) 'uid': uid,
      if (name != null) 'name': name,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AccountProfilesCompanion copyWith({
    Value<String>? uid,
    Value<String>? name,
    Value<int>? rowid,
  }) {
    return AccountProfilesCompanion(
      uid: uid ?? this.uid,
      name: name ?? this.name,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uid.present) {
      map['uid'] = Variable<String>(uid.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AccountProfilesCompanion(')
          ..write('uid: $uid, ')
          ..write('name: $name, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StatsAssignmentsTable extends StatsAssignments
    with TableInfo<$StatsAssignmentsTable, StatsAssignmentData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StatsAssignmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _uidMeta = const VerificationMeta('uid');
  @override
  late final GeneratedColumn<String> uid = GeneratedColumn<String>(
    'uid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _khatmaIdMeta = const VerificationMeta(
    'khatmaId',
  );
  @override
  late final GeneratedColumn<String> khatmaId = GeneratedColumn<String>(
    'khatma_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cycleMeta = const VerificationMeta('cycle');
  @override
  late final GeneratedColumn<int> cycle = GeneratedColumn<int>(
    'cycle',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _substituteForMeta = const VerificationMeta(
    'substituteFor',
  );
  @override
  late final GeneratedColumn<String> substituteFor = GeneratedColumn<String>(
    'substitute_for',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> deadline =
      GeneratedColumn<int>(
        'deadline',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($StatsAssignmentsTable.$converterdeadline);
  @override
  List<GeneratedColumn> get $columns => [
    uid,
    khatmaId,
    cycle,
    substituteFor,
    deadline,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'stats_assignments';
  @override
  VerificationContext validateIntegrity(
    Insertable<StatsAssignmentData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('uid')) {
      context.handle(
        _uidMeta,
        uid.isAcceptableOrUnknown(data['uid']!, _uidMeta),
      );
    } else if (isInserting) {
      context.missing(_uidMeta);
    }
    if (data.containsKey('khatma_id')) {
      context.handle(
        _khatmaIdMeta,
        khatmaId.isAcceptableOrUnknown(data['khatma_id']!, _khatmaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_khatmaIdMeta);
    }
    if (data.containsKey('cycle')) {
      context.handle(
        _cycleMeta,
        cycle.isAcceptableOrUnknown(data['cycle']!, _cycleMeta),
      );
    } else if (isInserting) {
      context.missing(_cycleMeta);
    }
    if (data.containsKey('substitute_for')) {
      context.handle(
        _substituteForMeta,
        substituteFor.isAcceptableOrUnknown(
          data['substitute_for']!,
          _substituteForMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_substituteForMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {uid, khatmaId, cycle, substituteFor};
  @override
  StatsAssignmentData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StatsAssignmentData(
      uid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uid'],
      )!,
      khatmaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}khatma_id'],
      )!,
      cycle: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cycle'],
      )!,
      substituteFor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}substitute_for'],
      )!,
      deadline: $StatsAssignmentsTable.$converterdeadline.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}deadline'],
        )!,
      ),
    );
  }

  @override
  $StatsAssignmentsTable createAlias(String alias) {
    return $StatsAssignmentsTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $converterdeadline =
      const StatsDateTimeConverter();
}

class StatsAssignmentData extends DataClass
    implements Insertable<StatsAssignmentData> {
  final String uid;
  final String khatmaId;
  final int cycle;
  final String substituteFor;
  final DateTime deadline;
  const StatsAssignmentData({
    required this.uid,
    required this.khatmaId,
    required this.cycle,
    required this.substituteFor,
    required this.deadline,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['uid'] = Variable<String>(uid);
    map['khatma_id'] = Variable<String>(khatmaId);
    map['cycle'] = Variable<int>(cycle);
    map['substitute_for'] = Variable<String>(substituteFor);
    {
      map['deadline'] = Variable<int>(
        $StatsAssignmentsTable.$converterdeadline.toSql(deadline),
      );
    }
    return map;
  }

  StatsAssignmentsCompanion toCompanion(bool nullToAbsent) {
    return StatsAssignmentsCompanion(
      uid: Value(uid),
      khatmaId: Value(khatmaId),
      cycle: Value(cycle),
      substituteFor: Value(substituteFor),
      deadline: Value(deadline),
    );
  }

  factory StatsAssignmentData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StatsAssignmentData(
      uid: serializer.fromJson<String>(json['uid']),
      khatmaId: serializer.fromJson<String>(json['khatmaId']),
      cycle: serializer.fromJson<int>(json['cycle']),
      substituteFor: serializer.fromJson<String>(json['substituteFor']),
      deadline: serializer.fromJson<DateTime>(json['deadline']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uid': serializer.toJson<String>(uid),
      'khatmaId': serializer.toJson<String>(khatmaId),
      'cycle': serializer.toJson<int>(cycle),
      'substituteFor': serializer.toJson<String>(substituteFor),
      'deadline': serializer.toJson<DateTime>(deadline),
    };
  }

  StatsAssignmentData copyWith({
    String? uid,
    String? khatmaId,
    int? cycle,
    String? substituteFor,
    DateTime? deadline,
  }) => StatsAssignmentData(
    uid: uid ?? this.uid,
    khatmaId: khatmaId ?? this.khatmaId,
    cycle: cycle ?? this.cycle,
    substituteFor: substituteFor ?? this.substituteFor,
    deadline: deadline ?? this.deadline,
  );
  StatsAssignmentData copyWithCompanion(StatsAssignmentsCompanion data) {
    return StatsAssignmentData(
      uid: data.uid.present ? data.uid.value : this.uid,
      khatmaId: data.khatmaId.present ? data.khatmaId.value : this.khatmaId,
      cycle: data.cycle.present ? data.cycle.value : this.cycle,
      substituteFor: data.substituteFor.present
          ? data.substituteFor.value
          : this.substituteFor,
      deadline: data.deadline.present ? data.deadline.value : this.deadline,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StatsAssignmentData(')
          ..write('uid: $uid, ')
          ..write('khatmaId: $khatmaId, ')
          ..write('cycle: $cycle, ')
          ..write('substituteFor: $substituteFor, ')
          ..write('deadline: $deadline')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(uid, khatmaId, cycle, substituteFor, deadline);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StatsAssignmentData &&
          other.uid == this.uid &&
          other.khatmaId == this.khatmaId &&
          other.cycle == this.cycle &&
          other.substituteFor == this.substituteFor &&
          other.deadline == this.deadline);
}

class StatsAssignmentsCompanion extends UpdateCompanion<StatsAssignmentData> {
  final Value<String> uid;
  final Value<String> khatmaId;
  final Value<int> cycle;
  final Value<String> substituteFor;
  final Value<DateTime> deadline;
  final Value<int> rowid;
  const StatsAssignmentsCompanion({
    this.uid = const Value.absent(),
    this.khatmaId = const Value.absent(),
    this.cycle = const Value.absent(),
    this.substituteFor = const Value.absent(),
    this.deadline = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StatsAssignmentsCompanion.insert({
    required String uid,
    required String khatmaId,
    required int cycle,
    required String substituteFor,
    required DateTime deadline,
    this.rowid = const Value.absent(),
  }) : uid = Value(uid),
       khatmaId = Value(khatmaId),
       cycle = Value(cycle),
       substituteFor = Value(substituteFor),
       deadline = Value(deadline);
  static Insertable<StatsAssignmentData> custom({
    Expression<String>? uid,
    Expression<String>? khatmaId,
    Expression<int>? cycle,
    Expression<String>? substituteFor,
    Expression<int>? deadline,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uid != null) 'uid': uid,
      if (khatmaId != null) 'khatma_id': khatmaId,
      if (cycle != null) 'cycle': cycle,
      if (substituteFor != null) 'substitute_for': substituteFor,
      if (deadline != null) 'deadline': deadline,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StatsAssignmentsCompanion copyWith({
    Value<String>? uid,
    Value<String>? khatmaId,
    Value<int>? cycle,
    Value<String>? substituteFor,
    Value<DateTime>? deadline,
    Value<int>? rowid,
  }) {
    return StatsAssignmentsCompanion(
      uid: uid ?? this.uid,
      khatmaId: khatmaId ?? this.khatmaId,
      cycle: cycle ?? this.cycle,
      substituteFor: substituteFor ?? this.substituteFor,
      deadline: deadline ?? this.deadline,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uid.present) {
      map['uid'] = Variable<String>(uid.value);
    }
    if (khatmaId.present) {
      map['khatma_id'] = Variable<String>(khatmaId.value);
    }
    if (cycle.present) {
      map['cycle'] = Variable<int>(cycle.value);
    }
    if (substituteFor.present) {
      map['substitute_for'] = Variable<String>(substituteFor.value);
    }
    if (deadline.present) {
      map['deadline'] = Variable<int>(
        $StatsAssignmentsTable.$converterdeadline.toSql(deadline.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StatsAssignmentsCompanion(')
          ..write('uid: $uid, ')
          ..write('khatmaId: $khatmaId, ')
          ..write('cycle: $cycle, ')
          ..write('substituteFor: $substituteFor, ')
          ..write('deadline: $deadline, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StatsReadingsTable extends StatsReadings
    with TableInfo<$StatsReadingsTable, StatsReadingData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StatsReadingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _uidMeta = const VerificationMeta('uid');
  @override
  late final GeneratedColumn<String> uid = GeneratedColumn<String>(
    'uid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _khatmaIdMeta = const VerificationMeta(
    'khatmaId',
  );
  @override
  late final GeneratedColumn<String> khatmaId = GeneratedColumn<String>(
    'khatma_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _readingIdMeta = const VerificationMeta(
    'readingId',
  );
  @override
  late final GeneratedColumn<String> readingId = GeneratedColumn<String>(
    'reading_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cycleMeta = const VerificationMeta('cycle');
  @override
  late final GeneratedColumn<int> cycle = GeneratedColumn<int>(
    'cycle',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _substituteForMeta = const VerificationMeta(
    'substituteFor',
  );
  @override
  late final GeneratedColumn<String> substituteFor = GeneratedColumn<String>(
    'substitute_for',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, int> doneAt =
      GeneratedColumn<int>(
        'done_at',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($StatsReadingsTable.$converterdoneAt);
  @override
  List<GeneratedColumn> get $columns => [
    uid,
    khatmaId,
    readingId,
    cycle,
    substituteFor,
    doneAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'stats_readings';
  @override
  VerificationContext validateIntegrity(
    Insertable<StatsReadingData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('uid')) {
      context.handle(
        _uidMeta,
        uid.isAcceptableOrUnknown(data['uid']!, _uidMeta),
      );
    } else if (isInserting) {
      context.missing(_uidMeta);
    }
    if (data.containsKey('khatma_id')) {
      context.handle(
        _khatmaIdMeta,
        khatmaId.isAcceptableOrUnknown(data['khatma_id']!, _khatmaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_khatmaIdMeta);
    }
    if (data.containsKey('reading_id')) {
      context.handle(
        _readingIdMeta,
        readingId.isAcceptableOrUnknown(data['reading_id']!, _readingIdMeta),
      );
    } else if (isInserting) {
      context.missing(_readingIdMeta);
    }
    if (data.containsKey('cycle')) {
      context.handle(
        _cycleMeta,
        cycle.isAcceptableOrUnknown(data['cycle']!, _cycleMeta),
      );
    } else if (isInserting) {
      context.missing(_cycleMeta);
    }
    if (data.containsKey('substitute_for')) {
      context.handle(
        _substituteForMeta,
        substituteFor.isAcceptableOrUnknown(
          data['substitute_for']!,
          _substituteForMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {uid, khatmaId, readingId};
  @override
  StatsReadingData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StatsReadingData(
      uid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uid'],
      )!,
      khatmaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}khatma_id'],
      )!,
      readingId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reading_id'],
      )!,
      cycle: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cycle'],
      )!,
      substituteFor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}substitute_for'],
      ),
      doneAt: $StatsReadingsTable.$converterdoneAt.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}done_at'],
        )!,
      ),
    );
  }

  @override
  $StatsReadingsTable createAlias(String alias) {
    return $StatsReadingsTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, int> $converterdoneAt =
      const StatsDateTimeConverter();
}

class StatsReadingData extends DataClass
    implements Insertable<StatsReadingData> {
  final String uid;
  final String khatmaId;
  final String readingId;
  final int cycle;
  final String? substituteFor;
  final DateTime doneAt;
  const StatsReadingData({
    required this.uid,
    required this.khatmaId,
    required this.readingId,
    required this.cycle,
    this.substituteFor,
    required this.doneAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['uid'] = Variable<String>(uid);
    map['khatma_id'] = Variable<String>(khatmaId);
    map['reading_id'] = Variable<String>(readingId);
    map['cycle'] = Variable<int>(cycle);
    if (!nullToAbsent || substituteFor != null) {
      map['substitute_for'] = Variable<String>(substituteFor);
    }
    {
      map['done_at'] = Variable<int>(
        $StatsReadingsTable.$converterdoneAt.toSql(doneAt),
      );
    }
    return map;
  }

  StatsReadingsCompanion toCompanion(bool nullToAbsent) {
    return StatsReadingsCompanion(
      uid: Value(uid),
      khatmaId: Value(khatmaId),
      readingId: Value(readingId),
      cycle: Value(cycle),
      substituteFor: substituteFor == null && nullToAbsent
          ? const Value.absent()
          : Value(substituteFor),
      doneAt: Value(doneAt),
    );
  }

  factory StatsReadingData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StatsReadingData(
      uid: serializer.fromJson<String>(json['uid']),
      khatmaId: serializer.fromJson<String>(json['khatmaId']),
      readingId: serializer.fromJson<String>(json['readingId']),
      cycle: serializer.fromJson<int>(json['cycle']),
      substituteFor: serializer.fromJson<String?>(json['substituteFor']),
      doneAt: serializer.fromJson<DateTime>(json['doneAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uid': serializer.toJson<String>(uid),
      'khatmaId': serializer.toJson<String>(khatmaId),
      'readingId': serializer.toJson<String>(readingId),
      'cycle': serializer.toJson<int>(cycle),
      'substituteFor': serializer.toJson<String?>(substituteFor),
      'doneAt': serializer.toJson<DateTime>(doneAt),
    };
  }

  StatsReadingData copyWith({
    String? uid,
    String? khatmaId,
    String? readingId,
    int? cycle,
    Value<String?> substituteFor = const Value.absent(),
    DateTime? doneAt,
  }) => StatsReadingData(
    uid: uid ?? this.uid,
    khatmaId: khatmaId ?? this.khatmaId,
    readingId: readingId ?? this.readingId,
    cycle: cycle ?? this.cycle,
    substituteFor: substituteFor.present
        ? substituteFor.value
        : this.substituteFor,
    doneAt: doneAt ?? this.doneAt,
  );
  StatsReadingData copyWithCompanion(StatsReadingsCompanion data) {
    return StatsReadingData(
      uid: data.uid.present ? data.uid.value : this.uid,
      khatmaId: data.khatmaId.present ? data.khatmaId.value : this.khatmaId,
      readingId: data.readingId.present ? data.readingId.value : this.readingId,
      cycle: data.cycle.present ? data.cycle.value : this.cycle,
      substituteFor: data.substituteFor.present
          ? data.substituteFor.value
          : this.substituteFor,
      doneAt: data.doneAt.present ? data.doneAt.value : this.doneAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StatsReadingData(')
          ..write('uid: $uid, ')
          ..write('khatmaId: $khatmaId, ')
          ..write('readingId: $readingId, ')
          ..write('cycle: $cycle, ')
          ..write('substituteFor: $substituteFor, ')
          ..write('doneAt: $doneAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(uid, khatmaId, readingId, cycle, substituteFor, doneAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StatsReadingData &&
          other.uid == this.uid &&
          other.khatmaId == this.khatmaId &&
          other.readingId == this.readingId &&
          other.cycle == this.cycle &&
          other.substituteFor == this.substituteFor &&
          other.doneAt == this.doneAt);
}

class StatsReadingsCompanion extends UpdateCompanion<StatsReadingData> {
  final Value<String> uid;
  final Value<String> khatmaId;
  final Value<String> readingId;
  final Value<int> cycle;
  final Value<String?> substituteFor;
  final Value<DateTime> doneAt;
  final Value<int> rowid;
  const StatsReadingsCompanion({
    this.uid = const Value.absent(),
    this.khatmaId = const Value.absent(),
    this.readingId = const Value.absent(),
    this.cycle = const Value.absent(),
    this.substituteFor = const Value.absent(),
    this.doneAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StatsReadingsCompanion.insert({
    required String uid,
    required String khatmaId,
    required String readingId,
    required int cycle,
    this.substituteFor = const Value.absent(),
    required DateTime doneAt,
    this.rowid = const Value.absent(),
  }) : uid = Value(uid),
       khatmaId = Value(khatmaId),
       readingId = Value(readingId),
       cycle = Value(cycle),
       doneAt = Value(doneAt);
  static Insertable<StatsReadingData> custom({
    Expression<String>? uid,
    Expression<String>? khatmaId,
    Expression<String>? readingId,
    Expression<int>? cycle,
    Expression<String>? substituteFor,
    Expression<int>? doneAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uid != null) 'uid': uid,
      if (khatmaId != null) 'khatma_id': khatmaId,
      if (readingId != null) 'reading_id': readingId,
      if (cycle != null) 'cycle': cycle,
      if (substituteFor != null) 'substitute_for': substituteFor,
      if (doneAt != null) 'done_at': doneAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StatsReadingsCompanion copyWith({
    Value<String>? uid,
    Value<String>? khatmaId,
    Value<String>? readingId,
    Value<int>? cycle,
    Value<String?>? substituteFor,
    Value<DateTime>? doneAt,
    Value<int>? rowid,
  }) {
    return StatsReadingsCompanion(
      uid: uid ?? this.uid,
      khatmaId: khatmaId ?? this.khatmaId,
      readingId: readingId ?? this.readingId,
      cycle: cycle ?? this.cycle,
      substituteFor: substituteFor ?? this.substituteFor,
      doneAt: doneAt ?? this.doneAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uid.present) {
      map['uid'] = Variable<String>(uid.value);
    }
    if (khatmaId.present) {
      map['khatma_id'] = Variable<String>(khatmaId.value);
    }
    if (readingId.present) {
      map['reading_id'] = Variable<String>(readingId.value);
    }
    if (cycle.present) {
      map['cycle'] = Variable<int>(cycle.value);
    }
    if (substituteFor.present) {
      map['substitute_for'] = Variable<String>(substituteFor.value);
    }
    if (doneAt.present) {
      map['done_at'] = Variable<int>(
        $StatsReadingsTable.$converterdoneAt.toSql(doneAt.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StatsReadingsCompanion(')
          ..write('uid: $uid, ')
          ..write('khatmaId: $khatmaId, ')
          ..write('readingId: $readingId, ')
          ..write('cycle: $cycle, ')
          ..write('substituteFor: $substituteFor, ')
          ..write('doneAt: $doneAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StatsCoverageTable extends StatsCoverage
    with TableInfo<$StatsCoverageTable, StatsCoverageData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StatsCoverageTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _uidMeta = const VerificationMeta('uid');
  @override
  late final GeneratedColumn<String> uid = GeneratedColumn<String>(
    'uid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completeMeta = const VerificationMeta(
    'complete',
  );
  @override
  late final GeneratedColumn<bool> complete = GeneratedColumn<bool>(
    'complete',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("complete" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [uid, complete];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'stats_coverage';
  @override
  VerificationContext validateIntegrity(
    Insertable<StatsCoverageData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('uid')) {
      context.handle(
        _uidMeta,
        uid.isAcceptableOrUnknown(data['uid']!, _uidMeta),
      );
    } else if (isInserting) {
      context.missing(_uidMeta);
    }
    if (data.containsKey('complete')) {
      context.handle(
        _completeMeta,
        complete.isAcceptableOrUnknown(data['complete']!, _completeMeta),
      );
    } else if (isInserting) {
      context.missing(_completeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {uid};
  @override
  StatsCoverageData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StatsCoverageData(
      uid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uid'],
      )!,
      complete: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}complete'],
      )!,
    );
  }

  @override
  $StatsCoverageTable createAlias(String alias) {
    return $StatsCoverageTable(attachedDatabase, alias);
  }
}

class StatsCoverageData extends DataClass
    implements Insertable<StatsCoverageData> {
  final String uid;
  final bool complete;
  const StatsCoverageData({required this.uid, required this.complete});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['uid'] = Variable<String>(uid);
    map['complete'] = Variable<bool>(complete);
    return map;
  }

  StatsCoverageCompanion toCompanion(bool nullToAbsent) {
    return StatsCoverageCompanion(uid: Value(uid), complete: Value(complete));
  }

  factory StatsCoverageData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StatsCoverageData(
      uid: serializer.fromJson<String>(json['uid']),
      complete: serializer.fromJson<bool>(json['complete']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uid': serializer.toJson<String>(uid),
      'complete': serializer.toJson<bool>(complete),
    };
  }

  StatsCoverageData copyWith({String? uid, bool? complete}) =>
      StatsCoverageData(
        uid: uid ?? this.uid,
        complete: complete ?? this.complete,
      );
  StatsCoverageData copyWithCompanion(StatsCoverageCompanion data) {
    return StatsCoverageData(
      uid: data.uid.present ? data.uid.value : this.uid,
      complete: data.complete.present ? data.complete.value : this.complete,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StatsCoverageData(')
          ..write('uid: $uid, ')
          ..write('complete: $complete')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(uid, complete);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StatsCoverageData &&
          other.uid == this.uid &&
          other.complete == this.complete);
}

class StatsCoverageCompanion extends UpdateCompanion<StatsCoverageData> {
  final Value<String> uid;
  final Value<bool> complete;
  final Value<int> rowid;
  const StatsCoverageCompanion({
    this.uid = const Value.absent(),
    this.complete = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StatsCoverageCompanion.insert({
    required String uid,
    required bool complete,
    this.rowid = const Value.absent(),
  }) : uid = Value(uid),
       complete = Value(complete);
  static Insertable<StatsCoverageData> custom({
    Expression<String>? uid,
    Expression<bool>? complete,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uid != null) 'uid': uid,
      if (complete != null) 'complete': complete,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StatsCoverageCompanion copyWith({
    Value<String>? uid,
    Value<bool>? complete,
    Value<int>? rowid,
  }) {
    return StatsCoverageCompanion(
      uid: uid ?? this.uid,
      complete: complete ?? this.complete,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uid.present) {
      map['uid'] = Variable<String>(uid.value);
    }
    if (complete.present) {
      map['complete'] = Variable<bool>(complete.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StatsCoverageCompanion(')
          ..write('uid: $uid, ')
          ..write('complete: $complete, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MemberRosterHeadersTable extends MemberRosterHeaders
    with TableInfo<$MemberRosterHeadersTable, MemberRosterHeader> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MemberRosterHeadersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _khatmaIdMeta = const VerificationMeta(
    'khatmaId',
  );
  @override
  late final GeneratedColumn<String> khatmaId = GeneratedColumn<String>(
    'khatma_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _adminIdMeta = const VerificationMeta(
    'adminId',
  );
  @override
  late final GeneratedColumn<String> adminId = GeneratedColumn<String>(
    'admin_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<KhatmaType, String> type =
      GeneratedColumn<String>(
        'type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<KhatmaType>($MemberRosterHeadersTable.$convertertype);
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cyclesPassedMeta = const VerificationMeta(
    'cyclesPassed',
  );
  @override
  late final GeneratedColumn<int> cyclesPassed = GeneratedColumn<int>(
    'cycles_passed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _activeCountMeta = const VerificationMeta(
    'activeCount',
  );
  @override
  late final GeneratedColumn<int> activeCount = GeneratedColumn<int>(
    'active_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _waitlistCountMeta = const VerificationMeta(
    'waitlistCount',
  );
  @override
  late final GeneratedColumn<int> waitlistCount = GeneratedColumn<int>(
    'waitlist_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    khatmaId,
    adminId,
    type,
    startDate,
    cyclesPassed,
    activeCount,
    waitlistCount,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'member_roster_headers';
  @override
  VerificationContext validateIntegrity(
    Insertable<MemberRosterHeader> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('khatma_id')) {
      context.handle(
        _khatmaIdMeta,
        khatmaId.isAcceptableOrUnknown(data['khatma_id']!, _khatmaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_khatmaIdMeta);
    }
    if (data.containsKey('admin_id')) {
      context.handle(
        _adminIdMeta,
        adminId.isAcceptableOrUnknown(data['admin_id']!, _adminIdMeta),
      );
    } else if (isInserting) {
      context.missing(_adminIdMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('cycles_passed')) {
      context.handle(
        _cyclesPassedMeta,
        cyclesPassed.isAcceptableOrUnknown(
          data['cycles_passed']!,
          _cyclesPassedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_cyclesPassedMeta);
    }
    if (data.containsKey('active_count')) {
      context.handle(
        _activeCountMeta,
        activeCount.isAcceptableOrUnknown(
          data['active_count']!,
          _activeCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_activeCountMeta);
    }
    if (data.containsKey('waitlist_count')) {
      context.handle(
        _waitlistCountMeta,
        waitlistCount.isAcceptableOrUnknown(
          data['waitlist_count']!,
          _waitlistCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_waitlistCountMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {adminId, khatmaId};
  @override
  MemberRosterHeader map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MemberRosterHeader(
      khatmaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}khatma_id'],
      )!,
      adminId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}admin_id'],
      )!,
      type: $MemberRosterHeadersTable.$convertertype.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}type'],
        )!,
      ),
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      cyclesPassed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cycles_passed'],
      )!,
      activeCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}active_count'],
      )!,
      waitlistCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}waitlist_count'],
      )!,
    );
  }

  @override
  $MemberRosterHeadersTable createAlias(String alias) {
    return $MemberRosterHeadersTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<KhatmaType, String, String> $convertertype =
      const EnumNameConverter<KhatmaType>(KhatmaType.values);
}

class MemberRosterHeader extends DataClass
    implements Insertable<MemberRosterHeader> {
  final String khatmaId;
  final String adminId;
  final KhatmaType type;
  final DateTime startDate;
  final int cyclesPassed;
  final int activeCount;
  final int waitlistCount;
  const MemberRosterHeader({
    required this.khatmaId,
    required this.adminId,
    required this.type,
    required this.startDate,
    required this.cyclesPassed,
    required this.activeCount,
    required this.waitlistCount,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['khatma_id'] = Variable<String>(khatmaId);
    map['admin_id'] = Variable<String>(adminId);
    {
      map['type'] = Variable<String>(
        $MemberRosterHeadersTable.$convertertype.toSql(type),
      );
    }
    map['start_date'] = Variable<DateTime>(startDate);
    map['cycles_passed'] = Variable<int>(cyclesPassed);
    map['active_count'] = Variable<int>(activeCount);
    map['waitlist_count'] = Variable<int>(waitlistCount);
    return map;
  }

  MemberRosterHeadersCompanion toCompanion(bool nullToAbsent) {
    return MemberRosterHeadersCompanion(
      khatmaId: Value(khatmaId),
      adminId: Value(adminId),
      type: Value(type),
      startDate: Value(startDate),
      cyclesPassed: Value(cyclesPassed),
      activeCount: Value(activeCount),
      waitlistCount: Value(waitlistCount),
    );
  }

  factory MemberRosterHeader.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MemberRosterHeader(
      khatmaId: serializer.fromJson<String>(json['khatmaId']),
      adminId: serializer.fromJson<String>(json['adminId']),
      type: $MemberRosterHeadersTable.$convertertype.fromJson(
        serializer.fromJson<String>(json['type']),
      ),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      cyclesPassed: serializer.fromJson<int>(json['cyclesPassed']),
      activeCount: serializer.fromJson<int>(json['activeCount']),
      waitlistCount: serializer.fromJson<int>(json['waitlistCount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'khatmaId': serializer.toJson<String>(khatmaId),
      'adminId': serializer.toJson<String>(adminId),
      'type': serializer.toJson<String>(
        $MemberRosterHeadersTable.$convertertype.toJson(type),
      ),
      'startDate': serializer.toJson<DateTime>(startDate),
      'cyclesPassed': serializer.toJson<int>(cyclesPassed),
      'activeCount': serializer.toJson<int>(activeCount),
      'waitlistCount': serializer.toJson<int>(waitlistCount),
    };
  }

  MemberRosterHeader copyWith({
    String? khatmaId,
    String? adminId,
    KhatmaType? type,
    DateTime? startDate,
    int? cyclesPassed,
    int? activeCount,
    int? waitlistCount,
  }) => MemberRosterHeader(
    khatmaId: khatmaId ?? this.khatmaId,
    adminId: adminId ?? this.adminId,
    type: type ?? this.type,
    startDate: startDate ?? this.startDate,
    cyclesPassed: cyclesPassed ?? this.cyclesPassed,
    activeCount: activeCount ?? this.activeCount,
    waitlistCount: waitlistCount ?? this.waitlistCount,
  );
  MemberRosterHeader copyWithCompanion(MemberRosterHeadersCompanion data) {
    return MemberRosterHeader(
      khatmaId: data.khatmaId.present ? data.khatmaId.value : this.khatmaId,
      adminId: data.adminId.present ? data.adminId.value : this.adminId,
      type: data.type.present ? data.type.value : this.type,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      cyclesPassed: data.cyclesPassed.present
          ? data.cyclesPassed.value
          : this.cyclesPassed,
      activeCount: data.activeCount.present
          ? data.activeCount.value
          : this.activeCount,
      waitlistCount: data.waitlistCount.present
          ? data.waitlistCount.value
          : this.waitlistCount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MemberRosterHeader(')
          ..write('khatmaId: $khatmaId, ')
          ..write('adminId: $adminId, ')
          ..write('type: $type, ')
          ..write('startDate: $startDate, ')
          ..write('cyclesPassed: $cyclesPassed, ')
          ..write('activeCount: $activeCount, ')
          ..write('waitlistCount: $waitlistCount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    khatmaId,
    adminId,
    type,
    startDate,
    cyclesPassed,
    activeCount,
    waitlistCount,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MemberRosterHeader &&
          other.khatmaId == this.khatmaId &&
          other.adminId == this.adminId &&
          other.type == this.type &&
          other.startDate == this.startDate &&
          other.cyclesPassed == this.cyclesPassed &&
          other.activeCount == this.activeCount &&
          other.waitlistCount == this.waitlistCount);
}

class MemberRosterHeadersCompanion extends UpdateCompanion<MemberRosterHeader> {
  final Value<String> khatmaId;
  final Value<String> adminId;
  final Value<KhatmaType> type;
  final Value<DateTime> startDate;
  final Value<int> cyclesPassed;
  final Value<int> activeCount;
  final Value<int> waitlistCount;
  final Value<int> rowid;
  const MemberRosterHeadersCompanion({
    this.khatmaId = const Value.absent(),
    this.adminId = const Value.absent(),
    this.type = const Value.absent(),
    this.startDate = const Value.absent(),
    this.cyclesPassed = const Value.absent(),
    this.activeCount = const Value.absent(),
    this.waitlistCount = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MemberRosterHeadersCompanion.insert({
    required String khatmaId,
    required String adminId,
    required KhatmaType type,
    required DateTime startDate,
    required int cyclesPassed,
    required int activeCount,
    required int waitlistCount,
    this.rowid = const Value.absent(),
  }) : khatmaId = Value(khatmaId),
       adminId = Value(adminId),
       type = Value(type),
       startDate = Value(startDate),
       cyclesPassed = Value(cyclesPassed),
       activeCount = Value(activeCount),
       waitlistCount = Value(waitlistCount);
  static Insertable<MemberRosterHeader> custom({
    Expression<String>? khatmaId,
    Expression<String>? adminId,
    Expression<String>? type,
    Expression<DateTime>? startDate,
    Expression<int>? cyclesPassed,
    Expression<int>? activeCount,
    Expression<int>? waitlistCount,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (khatmaId != null) 'khatma_id': khatmaId,
      if (adminId != null) 'admin_id': adminId,
      if (type != null) 'type': type,
      if (startDate != null) 'start_date': startDate,
      if (cyclesPassed != null) 'cycles_passed': cyclesPassed,
      if (activeCount != null) 'active_count': activeCount,
      if (waitlistCount != null) 'waitlist_count': waitlistCount,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MemberRosterHeadersCompanion copyWith({
    Value<String>? khatmaId,
    Value<String>? adminId,
    Value<KhatmaType>? type,
    Value<DateTime>? startDate,
    Value<int>? cyclesPassed,
    Value<int>? activeCount,
    Value<int>? waitlistCount,
    Value<int>? rowid,
  }) {
    return MemberRosterHeadersCompanion(
      khatmaId: khatmaId ?? this.khatmaId,
      adminId: adminId ?? this.adminId,
      type: type ?? this.type,
      startDate: startDate ?? this.startDate,
      cyclesPassed: cyclesPassed ?? this.cyclesPassed,
      activeCount: activeCount ?? this.activeCount,
      waitlistCount: waitlistCount ?? this.waitlistCount,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (khatmaId.present) {
      map['khatma_id'] = Variable<String>(khatmaId.value);
    }
    if (adminId.present) {
      map['admin_id'] = Variable<String>(adminId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(
        $MemberRosterHeadersTable.$convertertype.toSql(type.value),
      );
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (cyclesPassed.present) {
      map['cycles_passed'] = Variable<int>(cyclesPassed.value);
    }
    if (activeCount.present) {
      map['active_count'] = Variable<int>(activeCount.value);
    }
    if (waitlistCount.present) {
      map['waitlist_count'] = Variable<int>(waitlistCount.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MemberRosterHeadersCompanion(')
          ..write('khatmaId: $khatmaId, ')
          ..write('adminId: $adminId, ')
          ..write('type: $type, ')
          ..write('startDate: $startDate, ')
          ..write('cyclesPassed: $cyclesPassed, ')
          ..write('activeCount: $activeCount, ')
          ..write('waitlistCount: $waitlistCount, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MemberRosterEntriesTable extends MemberRosterEntries
    with TableInfo<$MemberRosterEntriesTable, MemberRosterEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MemberRosterEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _khatmaIdMeta = const VerificationMeta(
    'khatmaId',
  );
  @override
  late final GeneratedColumn<String> khatmaId = GeneratedColumn<String>(
    'khatma_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _adminIdMeta = const VerificationMeta(
    'adminId',
  );
  @override
  late final GeneratedColumn<String> adminId = GeneratedColumn<String>(
    'admin_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uidMeta = const VerificationMeta('uid');
  @override
  late final GeneratedColumn<String> uid = GeneratedColumn<String>(
    'uid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _standbyMeta = const VerificationMeta(
    'standby',
  );
  @override
  late final GeneratedColumn<bool> standby = GeneratedColumn<bool>(
    'standby',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("standby" IN (0, 1))',
    ),
  );
  static const VerificationMeta _slotMeta = const VerificationMeta('slot');
  @override
  late final GeneratedColumn<int> slot = GeneratedColumn<int>(
    'slot',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _joinedAtMeta = const VerificationMeta(
    'joinedAt',
  );
  @override
  late final GeneratedColumn<DateTime> joinedAt = GeneratedColumn<DateTime>(
    'joined_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _completedReadingsMeta = const VerificationMeta(
    'completedReadings',
  );
  @override
  late final GeneratedColumn<int> completedReadings = GeneratedColumn<int>(
    'completed_readings',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    khatmaId,
    adminId,
    uid,
    displayName,
    role,
    standby,
    slot,
    joinedAt,
    completedReadings,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'member_roster_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<MemberRosterEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('khatma_id')) {
      context.handle(
        _khatmaIdMeta,
        khatmaId.isAcceptableOrUnknown(data['khatma_id']!, _khatmaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_khatmaIdMeta);
    }
    if (data.containsKey('admin_id')) {
      context.handle(
        _adminIdMeta,
        adminId.isAcceptableOrUnknown(data['admin_id']!, _adminIdMeta),
      );
    } else if (isInserting) {
      context.missing(_adminIdMeta);
    }
    if (data.containsKey('uid')) {
      context.handle(
        _uidMeta,
        uid.isAcceptableOrUnknown(data['uid']!, _uidMeta),
      );
    } else if (isInserting) {
      context.missing(_uidMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    if (data.containsKey('standby')) {
      context.handle(
        _standbyMeta,
        standby.isAcceptableOrUnknown(data['standby']!, _standbyMeta),
      );
    } else if (isInserting) {
      context.missing(_standbyMeta);
    }
    if (data.containsKey('slot')) {
      context.handle(
        _slotMeta,
        slot.isAcceptableOrUnknown(data['slot']!, _slotMeta),
      );
    }
    if (data.containsKey('joined_at')) {
      context.handle(
        _joinedAtMeta,
        joinedAt.isAcceptableOrUnknown(data['joined_at']!, _joinedAtMeta),
      );
    }
    if (data.containsKey('completed_readings')) {
      context.handle(
        _completedReadingsMeta,
        completedReadings.isAcceptableOrUnknown(
          data['completed_readings']!,
          _completedReadingsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_completedReadingsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {adminId, khatmaId, uid};
  @override
  MemberRosterEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MemberRosterEntry(
      khatmaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}khatma_id'],
      )!,
      adminId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}admin_id'],
      )!,
      uid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uid'],
      )!,
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      )!,
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      standby: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}standby'],
      )!,
      slot: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}slot'],
      ),
      joinedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}joined_at'],
      ),
      completedReadings: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}completed_readings'],
      )!,
    );
  }

  @override
  $MemberRosterEntriesTable createAlias(String alias) {
    return $MemberRosterEntriesTable(attachedDatabase, alias);
  }
}

class MemberRosterEntry extends DataClass
    implements Insertable<MemberRosterEntry> {
  final String khatmaId;
  final String adminId;
  final String uid;
  final String displayName;
  final String role;
  final bool standby;
  final int? slot;
  final DateTime? joinedAt;
  final int completedReadings;
  const MemberRosterEntry({
    required this.khatmaId,
    required this.adminId,
    required this.uid,
    required this.displayName,
    required this.role,
    required this.standby,
    this.slot,
    this.joinedAt,
    required this.completedReadings,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['khatma_id'] = Variable<String>(khatmaId);
    map['admin_id'] = Variable<String>(adminId);
    map['uid'] = Variable<String>(uid);
    map['display_name'] = Variable<String>(displayName);
    map['role'] = Variable<String>(role);
    map['standby'] = Variable<bool>(standby);
    if (!nullToAbsent || slot != null) {
      map['slot'] = Variable<int>(slot);
    }
    if (!nullToAbsent || joinedAt != null) {
      map['joined_at'] = Variable<DateTime>(joinedAt);
    }
    map['completed_readings'] = Variable<int>(completedReadings);
    return map;
  }

  MemberRosterEntriesCompanion toCompanion(bool nullToAbsent) {
    return MemberRosterEntriesCompanion(
      khatmaId: Value(khatmaId),
      adminId: Value(adminId),
      uid: Value(uid),
      displayName: Value(displayName),
      role: Value(role),
      standby: Value(standby),
      slot: slot == null && nullToAbsent ? const Value.absent() : Value(slot),
      joinedAt: joinedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(joinedAt),
      completedReadings: Value(completedReadings),
    );
  }

  factory MemberRosterEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MemberRosterEntry(
      khatmaId: serializer.fromJson<String>(json['khatmaId']),
      adminId: serializer.fromJson<String>(json['adminId']),
      uid: serializer.fromJson<String>(json['uid']),
      displayName: serializer.fromJson<String>(json['displayName']),
      role: serializer.fromJson<String>(json['role']),
      standby: serializer.fromJson<bool>(json['standby']),
      slot: serializer.fromJson<int?>(json['slot']),
      joinedAt: serializer.fromJson<DateTime?>(json['joinedAt']),
      completedReadings: serializer.fromJson<int>(json['completedReadings']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'khatmaId': serializer.toJson<String>(khatmaId),
      'adminId': serializer.toJson<String>(adminId),
      'uid': serializer.toJson<String>(uid),
      'displayName': serializer.toJson<String>(displayName),
      'role': serializer.toJson<String>(role),
      'standby': serializer.toJson<bool>(standby),
      'slot': serializer.toJson<int?>(slot),
      'joinedAt': serializer.toJson<DateTime?>(joinedAt),
      'completedReadings': serializer.toJson<int>(completedReadings),
    };
  }

  MemberRosterEntry copyWith({
    String? khatmaId,
    String? adminId,
    String? uid,
    String? displayName,
    String? role,
    bool? standby,
    Value<int?> slot = const Value.absent(),
    Value<DateTime?> joinedAt = const Value.absent(),
    int? completedReadings,
  }) => MemberRosterEntry(
    khatmaId: khatmaId ?? this.khatmaId,
    adminId: adminId ?? this.adminId,
    uid: uid ?? this.uid,
    displayName: displayName ?? this.displayName,
    role: role ?? this.role,
    standby: standby ?? this.standby,
    slot: slot.present ? slot.value : this.slot,
    joinedAt: joinedAt.present ? joinedAt.value : this.joinedAt,
    completedReadings: completedReadings ?? this.completedReadings,
  );
  MemberRosterEntry copyWithCompanion(MemberRosterEntriesCompanion data) {
    return MemberRosterEntry(
      khatmaId: data.khatmaId.present ? data.khatmaId.value : this.khatmaId,
      adminId: data.adminId.present ? data.adminId.value : this.adminId,
      uid: data.uid.present ? data.uid.value : this.uid,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      role: data.role.present ? data.role.value : this.role,
      standby: data.standby.present ? data.standby.value : this.standby,
      slot: data.slot.present ? data.slot.value : this.slot,
      joinedAt: data.joinedAt.present ? data.joinedAt.value : this.joinedAt,
      completedReadings: data.completedReadings.present
          ? data.completedReadings.value
          : this.completedReadings,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MemberRosterEntry(')
          ..write('khatmaId: $khatmaId, ')
          ..write('adminId: $adminId, ')
          ..write('uid: $uid, ')
          ..write('displayName: $displayName, ')
          ..write('role: $role, ')
          ..write('standby: $standby, ')
          ..write('slot: $slot, ')
          ..write('joinedAt: $joinedAt, ')
          ..write('completedReadings: $completedReadings')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    khatmaId,
    adminId,
    uid,
    displayName,
    role,
    standby,
    slot,
    joinedAt,
    completedReadings,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MemberRosterEntry &&
          other.khatmaId == this.khatmaId &&
          other.adminId == this.adminId &&
          other.uid == this.uid &&
          other.displayName == this.displayName &&
          other.role == this.role &&
          other.standby == this.standby &&
          other.slot == this.slot &&
          other.joinedAt == this.joinedAt &&
          other.completedReadings == this.completedReadings);
}

class MemberRosterEntriesCompanion extends UpdateCompanion<MemberRosterEntry> {
  final Value<String> khatmaId;
  final Value<String> adminId;
  final Value<String> uid;
  final Value<String> displayName;
  final Value<String> role;
  final Value<bool> standby;
  final Value<int?> slot;
  final Value<DateTime?> joinedAt;
  final Value<int> completedReadings;
  final Value<int> rowid;
  const MemberRosterEntriesCompanion({
    this.khatmaId = const Value.absent(),
    this.adminId = const Value.absent(),
    this.uid = const Value.absent(),
    this.displayName = const Value.absent(),
    this.role = const Value.absent(),
    this.standby = const Value.absent(),
    this.slot = const Value.absent(),
    this.joinedAt = const Value.absent(),
    this.completedReadings = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MemberRosterEntriesCompanion.insert({
    required String khatmaId,
    required String adminId,
    required String uid,
    required String displayName,
    required String role,
    required bool standby,
    this.slot = const Value.absent(),
    this.joinedAt = const Value.absent(),
    required int completedReadings,
    this.rowid = const Value.absent(),
  }) : khatmaId = Value(khatmaId),
       adminId = Value(adminId),
       uid = Value(uid),
       displayName = Value(displayName),
       role = Value(role),
       standby = Value(standby),
       completedReadings = Value(completedReadings);
  static Insertable<MemberRosterEntry> custom({
    Expression<String>? khatmaId,
    Expression<String>? adminId,
    Expression<String>? uid,
    Expression<String>? displayName,
    Expression<String>? role,
    Expression<bool>? standby,
    Expression<int>? slot,
    Expression<DateTime>? joinedAt,
    Expression<int>? completedReadings,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (khatmaId != null) 'khatma_id': khatmaId,
      if (adminId != null) 'admin_id': adminId,
      if (uid != null) 'uid': uid,
      if (displayName != null) 'display_name': displayName,
      if (role != null) 'role': role,
      if (standby != null) 'standby': standby,
      if (slot != null) 'slot': slot,
      if (joinedAt != null) 'joined_at': joinedAt,
      if (completedReadings != null) 'completed_readings': completedReadings,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MemberRosterEntriesCompanion copyWith({
    Value<String>? khatmaId,
    Value<String>? adminId,
    Value<String>? uid,
    Value<String>? displayName,
    Value<String>? role,
    Value<bool>? standby,
    Value<int?>? slot,
    Value<DateTime?>? joinedAt,
    Value<int>? completedReadings,
    Value<int>? rowid,
  }) {
    return MemberRosterEntriesCompanion(
      khatmaId: khatmaId ?? this.khatmaId,
      adminId: adminId ?? this.adminId,
      uid: uid ?? this.uid,
      displayName: displayName ?? this.displayName,
      role: role ?? this.role,
      standby: standby ?? this.standby,
      slot: slot ?? this.slot,
      joinedAt: joinedAt ?? this.joinedAt,
      completedReadings: completedReadings ?? this.completedReadings,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (khatmaId.present) {
      map['khatma_id'] = Variable<String>(khatmaId.value);
    }
    if (adminId.present) {
      map['admin_id'] = Variable<String>(adminId.value);
    }
    if (uid.present) {
      map['uid'] = Variable<String>(uid.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (standby.present) {
      map['standby'] = Variable<bool>(standby.value);
    }
    if (slot.present) {
      map['slot'] = Variable<int>(slot.value);
    }
    if (joinedAt.present) {
      map['joined_at'] = Variable<DateTime>(joinedAt.value);
    }
    if (completedReadings.present) {
      map['completed_readings'] = Variable<int>(completedReadings.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MemberRosterEntriesCompanion(')
          ..write('khatmaId: $khatmaId, ')
          ..write('adminId: $adminId, ')
          ..write('uid: $uid, ')
          ..write('displayName: $displayName, ')
          ..write('role: $role, ')
          ..write('standby: $standby, ')
          ..write('slot: $slot, ')
          ..write('joinedAt: $joinedAt, ')
          ..write('completedReadings: $completedReadings, ')
          ..write('rowid: $rowid')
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
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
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
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  AppSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSetting(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSetting extends DataClass implements Insertable<AppSetting> {
  final String key;
  final String value;
  const AppSetting({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(key: Value(key), value: Value(value));
  }

  factory AppSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSetting(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  AppSetting copyWith({String? key, String? value}) =>
      AppSetting(key: key ?? this.key, value: value ?? this.value);
  AppSetting copyWithCompanion(AppSettingsCompanion data) {
    return AppSetting(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSetting(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSetting &&
          other.key == this.key &&
          other.value == this.value);
}

class AppSettingsCompanion extends UpdateCompanion<AppSetting> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const AppSettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<AppSetting> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppSettingsCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return AppSettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DuaAcknowledgementsTable extends DuaAcknowledgements
    with TableInfo<$DuaAcknowledgementsTable, DuaAcknowledgement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DuaAcknowledgementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _uidMeta = const VerificationMeta('uid');
  @override
  late final GeneratedColumn<String> uid = GeneratedColumn<String>(
    'uid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _khatmaIdMeta = const VerificationMeta(
    'khatmaId',
  );
  @override
  late final GeneratedColumn<String> khatmaId = GeneratedColumn<String>(
    'khatma_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cycleMeta = const VerificationMeta('cycle');
  @override
  late final GeneratedColumn<int> cycle = GeneratedColumn<int>(
    'cycle',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DuaTrigger, String> triggerType =
      GeneratedColumn<String>(
        'trigger_type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DuaTrigger>(
        $DuaAcknowledgementsTable.$convertertriggerType,
      );
  @override
  List<GeneratedColumn> get $columns => [uid, khatmaId, cycle, triggerType];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dua_acknowledgements';
  @override
  VerificationContext validateIntegrity(
    Insertable<DuaAcknowledgement> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('uid')) {
      context.handle(
        _uidMeta,
        uid.isAcceptableOrUnknown(data['uid']!, _uidMeta),
      );
    } else if (isInserting) {
      context.missing(_uidMeta);
    }
    if (data.containsKey('khatma_id')) {
      context.handle(
        _khatmaIdMeta,
        khatmaId.isAcceptableOrUnknown(data['khatma_id']!, _khatmaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_khatmaIdMeta);
    }
    if (data.containsKey('cycle')) {
      context.handle(
        _cycleMeta,
        cycle.isAcceptableOrUnknown(data['cycle']!, _cycleMeta),
      );
    } else if (isInserting) {
      context.missing(_cycleMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {uid, khatmaId, cycle, triggerType};
  @override
  DuaAcknowledgement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DuaAcknowledgement(
      uid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uid'],
      )!,
      khatmaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}khatma_id'],
      )!,
      cycle: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cycle'],
      )!,
      triggerType: $DuaAcknowledgementsTable.$convertertriggerType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}trigger_type'],
        )!,
      ),
    );
  }

  @override
  $DuaAcknowledgementsTable createAlias(String alias) {
    return $DuaAcknowledgementsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<DuaTrigger, String, String> $convertertriggerType =
      const EnumNameConverter<DuaTrigger>(DuaTrigger.values);
}

class DuaAcknowledgement extends DataClass
    implements Insertable<DuaAcknowledgement> {
  final String uid;
  final String khatmaId;
  final int cycle;
  final DuaTrigger triggerType;
  const DuaAcknowledgement({
    required this.uid,
    required this.khatmaId,
    required this.cycle,
    required this.triggerType,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['uid'] = Variable<String>(uid);
    map['khatma_id'] = Variable<String>(khatmaId);
    map['cycle'] = Variable<int>(cycle);
    {
      map['trigger_type'] = Variable<String>(
        $DuaAcknowledgementsTable.$convertertriggerType.toSql(triggerType),
      );
    }
    return map;
  }

  DuaAcknowledgementsCompanion toCompanion(bool nullToAbsent) {
    return DuaAcknowledgementsCompanion(
      uid: Value(uid),
      khatmaId: Value(khatmaId),
      cycle: Value(cycle),
      triggerType: Value(triggerType),
    );
  }

  factory DuaAcknowledgement.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DuaAcknowledgement(
      uid: serializer.fromJson<String>(json['uid']),
      khatmaId: serializer.fromJson<String>(json['khatmaId']),
      cycle: serializer.fromJson<int>(json['cycle']),
      triggerType: $DuaAcknowledgementsTable.$convertertriggerType.fromJson(
        serializer.fromJson<String>(json['triggerType']),
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uid': serializer.toJson<String>(uid),
      'khatmaId': serializer.toJson<String>(khatmaId),
      'cycle': serializer.toJson<int>(cycle),
      'triggerType': serializer.toJson<String>(
        $DuaAcknowledgementsTable.$convertertriggerType.toJson(triggerType),
      ),
    };
  }

  DuaAcknowledgement copyWith({
    String? uid,
    String? khatmaId,
    int? cycle,
    DuaTrigger? triggerType,
  }) => DuaAcknowledgement(
    uid: uid ?? this.uid,
    khatmaId: khatmaId ?? this.khatmaId,
    cycle: cycle ?? this.cycle,
    triggerType: triggerType ?? this.triggerType,
  );
  DuaAcknowledgement copyWithCompanion(DuaAcknowledgementsCompanion data) {
    return DuaAcknowledgement(
      uid: data.uid.present ? data.uid.value : this.uid,
      khatmaId: data.khatmaId.present ? data.khatmaId.value : this.khatmaId,
      cycle: data.cycle.present ? data.cycle.value : this.cycle,
      triggerType: data.triggerType.present
          ? data.triggerType.value
          : this.triggerType,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DuaAcknowledgement(')
          ..write('uid: $uid, ')
          ..write('khatmaId: $khatmaId, ')
          ..write('cycle: $cycle, ')
          ..write('triggerType: $triggerType')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(uid, khatmaId, cycle, triggerType);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DuaAcknowledgement &&
          other.uid == this.uid &&
          other.khatmaId == this.khatmaId &&
          other.cycle == this.cycle &&
          other.triggerType == this.triggerType);
}

class DuaAcknowledgementsCompanion extends UpdateCompanion<DuaAcknowledgement> {
  final Value<String> uid;
  final Value<String> khatmaId;
  final Value<int> cycle;
  final Value<DuaTrigger> triggerType;
  final Value<int> rowid;
  const DuaAcknowledgementsCompanion({
    this.uid = const Value.absent(),
    this.khatmaId = const Value.absent(),
    this.cycle = const Value.absent(),
    this.triggerType = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DuaAcknowledgementsCompanion.insert({
    required String uid,
    required String khatmaId,
    required int cycle,
    required DuaTrigger triggerType,
    this.rowid = const Value.absent(),
  }) : uid = Value(uid),
       khatmaId = Value(khatmaId),
       cycle = Value(cycle),
       triggerType = Value(triggerType);
  static Insertable<DuaAcknowledgement> custom({
    Expression<String>? uid,
    Expression<String>? khatmaId,
    Expression<int>? cycle,
    Expression<String>? triggerType,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uid != null) 'uid': uid,
      if (khatmaId != null) 'khatma_id': khatmaId,
      if (cycle != null) 'cycle': cycle,
      if (triggerType != null) 'trigger_type': triggerType,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DuaAcknowledgementsCompanion copyWith({
    Value<String>? uid,
    Value<String>? khatmaId,
    Value<int>? cycle,
    Value<DuaTrigger>? triggerType,
    Value<int>? rowid,
  }) {
    return DuaAcknowledgementsCompanion(
      uid: uid ?? this.uid,
      khatmaId: khatmaId ?? this.khatmaId,
      cycle: cycle ?? this.cycle,
      triggerType: triggerType ?? this.triggerType,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uid.present) {
      map['uid'] = Variable<String>(uid.value);
    }
    if (khatmaId.present) {
      map['khatma_id'] = Variable<String>(khatmaId.value);
    }
    if (cycle.present) {
      map['cycle'] = Variable<int>(cycle.value);
    }
    if (triggerType.present) {
      map['trigger_type'] = Variable<String>(
        $DuaAcknowledgementsTable.$convertertriggerType.toSql(
          triggerType.value,
        ),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DuaAcknowledgementsCompanion(')
          ..write('uid: $uid, ')
          ..write('khatmaId: $khatmaId, ')
          ..write('cycle: $cycle, ')
          ..write('triggerType: $triggerType, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$KhatmaDatabase extends GeneratedDatabase {
  _$KhatmaDatabase(QueryExecutor e) : super(e);
  $KhatmaDatabaseManager get managers => $KhatmaDatabaseManager(this);
  late final $KhatmasTableTable khatmasTable = $KhatmasTableTable(this);
  late final $KhatmaSlotsTable khatmaSlots = $KhatmaSlotsTable(this);
  late final $KhatmaMembersTable khatmaMembers = $KhatmaMembersTable(this);
  late final $KhatmaProfilesTable khatmaProfiles = $KhatmaProfilesTable(this);
  late final $HomeReadingsTable homeReadings = $HomeReadingsTable(this);
  late final $VacantAssignmentsTable vacantAssignments =
      $VacantAssignmentsTable(this);
  late final $WirdJournalsTable wirdJournals = $WirdJournalsTable(this);
  late final $AccountProfilesTable accountProfiles = $AccountProfilesTable(
    this,
  );
  late final $StatsAssignmentsTable statsAssignments = $StatsAssignmentsTable(
    this,
  );
  late final $StatsReadingsTable statsReadings = $StatsReadingsTable(this);
  late final $StatsCoverageTable statsCoverage = $StatsCoverageTable(this);
  late final $MemberRosterHeadersTable memberRosterHeaders =
      $MemberRosterHeadersTable(this);
  late final $MemberRosterEntriesTable memberRosterEntries =
      $MemberRosterEntriesTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  late final $DuaAcknowledgementsTable duaAcknowledgements =
      $DuaAcknowledgementsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    khatmasTable,
    khatmaSlots,
    khatmaMembers,
    khatmaProfiles,
    homeReadings,
    vacantAssignments,
    wirdJournals,
    accountProfiles,
    statsAssignments,
    statsReadings,
    statsCoverage,
    memberRosterHeaders,
    memberRosterEntries,
    appSettings,
    duaAcknowledgements,
  ];
}

typedef $$KhatmasTableTableCreateCompanionBuilder =
    KhatmasTableCompanion Function({
      required String id,
      required String name,
      required KhatmaType type,
      required KhatmaGender gender,
      required String adminId,
      required DateTime startDate,
      Value<int?> scheduleVersion,
      Value<String?> scheduleCity,
      Value<double?> scheduleLatitude,
      Value<double?> scheduleLongitude,
      Value<String?> scheduleTimezoneId,
      Value<String?> scheduleMethod,
      Value<DateTime?> scheduleDate,
      Value<DateTime?> firstStartUtc,
      Value<DateTime?> firstEndUtc,
      required String joinCode,
      Value<String?> pinnedNote,
      required int maxMembers,
      required KhatmaSync sync,
      Value<String?> syncError,
      Value<int> rowid,
    });
typedef $$KhatmasTableTableUpdateCompanionBuilder =
    KhatmasTableCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<KhatmaType> type,
      Value<KhatmaGender> gender,
      Value<String> adminId,
      Value<DateTime> startDate,
      Value<int?> scheduleVersion,
      Value<String?> scheduleCity,
      Value<double?> scheduleLatitude,
      Value<double?> scheduleLongitude,
      Value<String?> scheduleTimezoneId,
      Value<String?> scheduleMethod,
      Value<DateTime?> scheduleDate,
      Value<DateTime?> firstStartUtc,
      Value<DateTime?> firstEndUtc,
      Value<String> joinCode,
      Value<String?> pinnedNote,
      Value<int> maxMembers,
      Value<KhatmaSync> sync,
      Value<String?> syncError,
      Value<int> rowid,
    });

final class $$KhatmasTableTableReferences
    extends
        BaseReferences<_$KhatmaDatabase, $KhatmasTableTable, KhatmasTableData> {
  $$KhatmasTableTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$KhatmaSlotsTable, List<KhatmaSlot>>
  _khatmaSlotsRefsTable(_$KhatmaDatabase db) => MultiTypedResultKey.fromTable(
    db.khatmaSlots,
    aliasName: 'khatmas_table__id__khatma_slots__khatma_id',
  );

  $$KhatmaSlotsTableProcessedTableManager get khatmaSlotsRefs {
    final manager = $$KhatmaSlotsTableTableManager(
      $_db,
      $_db.khatmaSlots,
    ).filter((f) => f.khatmaId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_khatmaSlotsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$KhatmaMembersTable, List<KhatmaMember>>
  _khatmaMembersRefsTable(_$KhatmaDatabase db) => MultiTypedResultKey.fromTable(
    db.khatmaMembers,
    aliasName: 'khatmas_table__id__khatma_members__khatma_id',
  );

  $$KhatmaMembersTableProcessedTableManager get khatmaMembersRefs {
    final manager = $$KhatmaMembersTableTableManager(
      $_db,
      $_db.khatmaMembers,
    ).filter((f) => f.khatmaId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_khatmaMembersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$HomeReadingsTable, List<HomeReading>>
  _homeReadingsRefsTable(_$KhatmaDatabase db) => MultiTypedResultKey.fromTable(
    db.homeReadings,
    aliasName: 'khatmas_table__id__home_readings__khatma_id',
  );

  $$HomeReadingsTableProcessedTableManager get homeReadingsRefs {
    final manager = $$HomeReadingsTableTableManager(
      $_db,
      $_db.homeReadings,
    ).filter((f) => f.khatmaId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_homeReadingsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$VacantAssignmentsTable, List<VacantAssignment>>
  _vacantAssignmentsRefsTable(_$KhatmaDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.vacantAssignments,
        aliasName: 'khatmas_table__id__vacant_assignments__khatma_id',
      );

  $$VacantAssignmentsTableProcessedTableManager get vacantAssignmentsRefs {
    final manager = $$VacantAssignmentsTableTableManager(
      $_db,
      $_db.vacantAssignments,
    ).filter((f) => f.khatmaId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _vacantAssignmentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$KhatmasTableTableFilterComposer
    extends Composer<_$KhatmaDatabase, $KhatmasTableTable> {
  $$KhatmasTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<KhatmaType, KhatmaType, String> get type =>
      $composableBuilder(
        column: $table.type,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<KhatmaGender, KhatmaGender, String>
  get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get adminId => $composableBuilder(
    column: $table.adminId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get scheduleVersion => $composableBuilder(
    column: $table.scheduleVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scheduleCity => $composableBuilder(
    column: $table.scheduleCity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get scheduleLatitude => $composableBuilder(
    column: $table.scheduleLatitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get scheduleLongitude => $composableBuilder(
    column: $table.scheduleLongitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scheduleTimezoneId => $composableBuilder(
    column: $table.scheduleTimezoneId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scheduleMethod => $composableBuilder(
    column: $table.scheduleMethod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get scheduleDate => $composableBuilder(
    column: $table.scheduleDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get firstStartUtc => $composableBuilder(
    column: $table.firstStartUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get firstEndUtc => $composableBuilder(
    column: $table.firstEndUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get joinCode => $composableBuilder(
    column: $table.joinCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pinnedNote => $composableBuilder(
    column: $table.pinnedNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maxMembers => $composableBuilder(
    column: $table.maxMembers,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<KhatmaSync, KhatmaSync, String> get sync =>
      $composableBuilder(
        column: $table.sync,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get syncError => $composableBuilder(
    column: $table.syncError,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> khatmaSlotsRefs(
    Expression<bool> Function($$KhatmaSlotsTableFilterComposer f) f,
  ) {
    final $$KhatmaSlotsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.khatmaSlots,
      getReferencedColumn: (t) => t.khatmaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KhatmaSlotsTableFilterComposer(
            $db: $db,
            $table: $db.khatmaSlots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> khatmaMembersRefs(
    Expression<bool> Function($$KhatmaMembersTableFilterComposer f) f,
  ) {
    final $$KhatmaMembersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.khatmaMembers,
      getReferencedColumn: (t) => t.khatmaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KhatmaMembersTableFilterComposer(
            $db: $db,
            $table: $db.khatmaMembers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> homeReadingsRefs(
    Expression<bool> Function($$HomeReadingsTableFilterComposer f) f,
  ) {
    final $$HomeReadingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.homeReadings,
      getReferencedColumn: (t) => t.khatmaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeReadingsTableFilterComposer(
            $db: $db,
            $table: $db.homeReadings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> vacantAssignmentsRefs(
    Expression<bool> Function($$VacantAssignmentsTableFilterComposer f) f,
  ) {
    final $$VacantAssignmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.vacantAssignments,
      getReferencedColumn: (t) => t.khatmaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VacantAssignmentsTableFilterComposer(
            $db: $db,
            $table: $db.vacantAssignments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$KhatmasTableTableOrderingComposer
    extends Composer<_$KhatmaDatabase, $KhatmasTableTable> {
  $$KhatmasTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get adminId => $composableBuilder(
    column: $table.adminId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get scheduleVersion => $composableBuilder(
    column: $table.scheduleVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scheduleCity => $composableBuilder(
    column: $table.scheduleCity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get scheduleLatitude => $composableBuilder(
    column: $table.scheduleLatitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get scheduleLongitude => $composableBuilder(
    column: $table.scheduleLongitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scheduleTimezoneId => $composableBuilder(
    column: $table.scheduleTimezoneId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scheduleMethod => $composableBuilder(
    column: $table.scheduleMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get scheduleDate => $composableBuilder(
    column: $table.scheduleDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get firstStartUtc => $composableBuilder(
    column: $table.firstStartUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get firstEndUtc => $composableBuilder(
    column: $table.firstEndUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get joinCode => $composableBuilder(
    column: $table.joinCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pinnedNote => $composableBuilder(
    column: $table.pinnedNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maxMembers => $composableBuilder(
    column: $table.maxMembers,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sync => $composableBuilder(
    column: $table.sync,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncError => $composableBuilder(
    column: $table.syncError,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$KhatmasTableTableAnnotationComposer
    extends Composer<_$KhatmaDatabase, $KhatmasTableTable> {
  $$KhatmasTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumnWithTypeConverter<KhatmaType, String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumnWithTypeConverter<KhatmaGender, String> get gender =>
      $composableBuilder(column: $table.gender, builder: (column) => column);

  GeneratedColumn<String> get adminId =>
      $composableBuilder(column: $table.adminId, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<int> get scheduleVersion => $composableBuilder(
    column: $table.scheduleVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scheduleCity => $composableBuilder(
    column: $table.scheduleCity,
    builder: (column) => column,
  );

  GeneratedColumn<double> get scheduleLatitude => $composableBuilder(
    column: $table.scheduleLatitude,
    builder: (column) => column,
  );

  GeneratedColumn<double> get scheduleLongitude => $composableBuilder(
    column: $table.scheduleLongitude,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scheduleTimezoneId => $composableBuilder(
    column: $table.scheduleTimezoneId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scheduleMethod => $composableBuilder(
    column: $table.scheduleMethod,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get scheduleDate => $composableBuilder(
    column: $table.scheduleDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get firstStartUtc => $composableBuilder(
    column: $table.firstStartUtc,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get firstEndUtc => $composableBuilder(
    column: $table.firstEndUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get joinCode =>
      $composableBuilder(column: $table.joinCode, builder: (column) => column);

  GeneratedColumn<String> get pinnedNote => $composableBuilder(
    column: $table.pinnedNote,
    builder: (column) => column,
  );

  GeneratedColumn<int> get maxMembers => $composableBuilder(
    column: $table.maxMembers,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<KhatmaSync, String> get sync =>
      $composableBuilder(column: $table.sync, builder: (column) => column);

  GeneratedColumn<String> get syncError =>
      $composableBuilder(column: $table.syncError, builder: (column) => column);

  Expression<T> khatmaSlotsRefs<T extends Object>(
    Expression<T> Function($$KhatmaSlotsTableAnnotationComposer a) f,
  ) {
    final $$KhatmaSlotsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.khatmaSlots,
      getReferencedColumn: (t) => t.khatmaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KhatmaSlotsTableAnnotationComposer(
            $db: $db,
            $table: $db.khatmaSlots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> khatmaMembersRefs<T extends Object>(
    Expression<T> Function($$KhatmaMembersTableAnnotationComposer a) f,
  ) {
    final $$KhatmaMembersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.khatmaMembers,
      getReferencedColumn: (t) => t.khatmaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KhatmaMembersTableAnnotationComposer(
            $db: $db,
            $table: $db.khatmaMembers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> homeReadingsRefs<T extends Object>(
    Expression<T> Function($$HomeReadingsTableAnnotationComposer a) f,
  ) {
    final $$HomeReadingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.homeReadings,
      getReferencedColumn: (t) => t.khatmaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeReadingsTableAnnotationComposer(
            $db: $db,
            $table: $db.homeReadings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> vacantAssignmentsRefs<T extends Object>(
    Expression<T> Function($$VacantAssignmentsTableAnnotationComposer a) f,
  ) {
    final $$VacantAssignmentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.vacantAssignments,
          getReferencedColumn: (t) => t.khatmaId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$VacantAssignmentsTableAnnotationComposer(
                $db: $db,
                $table: $db.vacantAssignments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$KhatmasTableTableTableManager
    extends
        RootTableManager<
          _$KhatmaDatabase,
          $KhatmasTableTable,
          KhatmasTableData,
          $$KhatmasTableTableFilterComposer,
          $$KhatmasTableTableOrderingComposer,
          $$KhatmasTableTableAnnotationComposer,
          $$KhatmasTableTableCreateCompanionBuilder,
          $$KhatmasTableTableUpdateCompanionBuilder,
          (KhatmasTableData, $$KhatmasTableTableReferences),
          KhatmasTableData,
          PrefetchHooks Function({
            bool khatmaSlotsRefs,
            bool khatmaMembersRefs,
            bool homeReadingsRefs,
            bool vacantAssignmentsRefs,
          })
        > {
  $$KhatmasTableTableTableManager(_$KhatmaDatabase db, $KhatmasTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$KhatmasTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$KhatmasTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$KhatmasTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<KhatmaType> type = const Value.absent(),
                Value<KhatmaGender> gender = const Value.absent(),
                Value<String> adminId = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<int?> scheduleVersion = const Value.absent(),
                Value<String?> scheduleCity = const Value.absent(),
                Value<double?> scheduleLatitude = const Value.absent(),
                Value<double?> scheduleLongitude = const Value.absent(),
                Value<String?> scheduleTimezoneId = const Value.absent(),
                Value<String?> scheduleMethod = const Value.absent(),
                Value<DateTime?> scheduleDate = const Value.absent(),
                Value<DateTime?> firstStartUtc = const Value.absent(),
                Value<DateTime?> firstEndUtc = const Value.absent(),
                Value<String> joinCode = const Value.absent(),
                Value<String?> pinnedNote = const Value.absent(),
                Value<int> maxMembers = const Value.absent(),
                Value<KhatmaSync> sync = const Value.absent(),
                Value<String?> syncError = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => KhatmasTableCompanion(
                id: id,
                name: name,
                type: type,
                gender: gender,
                adminId: adminId,
                startDate: startDate,
                scheduleVersion: scheduleVersion,
                scheduleCity: scheduleCity,
                scheduleLatitude: scheduleLatitude,
                scheduleLongitude: scheduleLongitude,
                scheduleTimezoneId: scheduleTimezoneId,
                scheduleMethod: scheduleMethod,
                scheduleDate: scheduleDate,
                firstStartUtc: firstStartUtc,
                firstEndUtc: firstEndUtc,
                joinCode: joinCode,
                pinnedNote: pinnedNote,
                maxMembers: maxMembers,
                sync: sync,
                syncError: syncError,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required KhatmaType type,
                required KhatmaGender gender,
                required String adminId,
                required DateTime startDate,
                Value<int?> scheduleVersion = const Value.absent(),
                Value<String?> scheduleCity = const Value.absent(),
                Value<double?> scheduleLatitude = const Value.absent(),
                Value<double?> scheduleLongitude = const Value.absent(),
                Value<String?> scheduleTimezoneId = const Value.absent(),
                Value<String?> scheduleMethod = const Value.absent(),
                Value<DateTime?> scheduleDate = const Value.absent(),
                Value<DateTime?> firstStartUtc = const Value.absent(),
                Value<DateTime?> firstEndUtc = const Value.absent(),
                required String joinCode,
                Value<String?> pinnedNote = const Value.absent(),
                required int maxMembers,
                required KhatmaSync sync,
                Value<String?> syncError = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => KhatmasTableCompanion.insert(
                id: id,
                name: name,
                type: type,
                gender: gender,
                adminId: adminId,
                startDate: startDate,
                scheduleVersion: scheduleVersion,
                scheduleCity: scheduleCity,
                scheduleLatitude: scheduleLatitude,
                scheduleLongitude: scheduleLongitude,
                scheduleTimezoneId: scheduleTimezoneId,
                scheduleMethod: scheduleMethod,
                scheduleDate: scheduleDate,
                firstStartUtc: firstStartUtc,
                firstEndUtc: firstEndUtc,
                joinCode: joinCode,
                pinnedNote: pinnedNote,
                maxMembers: maxMembers,
                sync: sync,
                syncError: syncError,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$KhatmasTableTable, KhatmasTableData>(table),
                  $$KhatmasTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                khatmaSlotsRefs = false,
                khatmaMembersRefs = false,
                homeReadingsRefs = false,
                vacantAssignmentsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (khatmaSlotsRefs) db.khatmaSlots,
                    if (khatmaMembersRefs) db.khatmaMembers,
                    if (homeReadingsRefs) db.homeReadings,
                    if (vacantAssignmentsRefs) db.vacantAssignments,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (khatmaSlotsRefs)
                        await $_getPrefetchedDataByColumns<
                          KhatmasTableData,
                          $KhatmasTableTable,
                          KhatmaSlot,
                          $KhatmaSlotsTable
                        >(
                          currentTable: table,
                          referencedTable: $$KhatmasTableTableReferences
                              ._khatmaSlotsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$KhatmasTableTableReferences(
                                db,
                                table,
                                p0,
                              ).khatmaSlotsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'khatma_id',
                          typedResults: items,
                        ),
                      if (khatmaMembersRefs)
                        await $_getPrefetchedDataByColumns<
                          KhatmasTableData,
                          $KhatmasTableTable,
                          KhatmaMember,
                          $KhatmaMembersTable
                        >(
                          currentTable: table,
                          referencedTable: $$KhatmasTableTableReferences
                              ._khatmaMembersRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$KhatmasTableTableReferences(
                                db,
                                table,
                                p0,
                              ).khatmaMembersRefs,
                          currentColumn: 'id',
                          referencedColumn: 'khatma_id',
                          typedResults: items,
                        ),
                      if (homeReadingsRefs)
                        await $_getPrefetchedDataByColumns<
                          KhatmasTableData,
                          $KhatmasTableTable,
                          HomeReading,
                          $HomeReadingsTable
                        >(
                          currentTable: table,
                          referencedTable: $$KhatmasTableTableReferences
                              ._homeReadingsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$KhatmasTableTableReferences(
                                db,
                                table,
                                p0,
                              ).homeReadingsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'khatma_id',
                          typedResults: items,
                        ),
                      if (vacantAssignmentsRefs)
                        await $_getPrefetchedDataByColumns<
                          KhatmasTableData,
                          $KhatmasTableTable,
                          VacantAssignment,
                          $VacantAssignmentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$KhatmasTableTableReferences
                              ._vacantAssignmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$KhatmasTableTableReferences(
                                db,
                                table,
                                p0,
                              ).vacantAssignmentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'khatma_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$KhatmasTableTableProcessedTableManager =
    ProcessedTableManager<
      _$KhatmaDatabase,
      $KhatmasTableTable,
      KhatmasTableData,
      $$KhatmasTableTableFilterComposer,
      $$KhatmasTableTableOrderingComposer,
      $$KhatmasTableTableAnnotationComposer,
      $$KhatmasTableTableCreateCompanionBuilder,
      $$KhatmasTableTableUpdateCompanionBuilder,
      (KhatmasTableData, $$KhatmasTableTableReferences),
      KhatmasTableData,
      PrefetchHooks Function({
        bool khatmaSlotsRefs,
        bool khatmaMembersRefs,
        bool homeReadingsRefs,
        bool vacantAssignmentsRefs,
      })
    >;
typedef $$KhatmaSlotsTableCreateCompanionBuilder =
    KhatmaSlotsCompanion Function({
      required String khatmaId,
      required int slot,
      required String uid,
      Value<int> rowid,
    });
typedef $$KhatmaSlotsTableUpdateCompanionBuilder =
    KhatmaSlotsCompanion Function({
      Value<String> khatmaId,
      Value<int> slot,
      Value<String> uid,
      Value<int> rowid,
    });

final class $$KhatmaSlotsTableReferences
    extends BaseReferences<_$KhatmaDatabase, $KhatmaSlotsTable, KhatmaSlot> {
  $$KhatmaSlotsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $KhatmasTableTable _khatmaIdTable(_$KhatmaDatabase db) =>
      db.khatmasTable.createAlias('khatma_slots__khatma_id__khatmas_table__id');

  $$KhatmasTableTableProcessedTableManager get khatmaId {
    final $_column = $_itemColumn<String>('khatma_id')!;

    final manager = $$KhatmasTableTableTableManager(
      $_db,
      $_db.khatmasTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_khatmaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$KhatmaSlotsTableFilterComposer
    extends Composer<_$KhatmaDatabase, $KhatmaSlotsTable> {
  $$KhatmaSlotsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get slot => $composableBuilder(
    column: $table.slot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnFilters(column),
  );

  $$KhatmasTableTableFilterComposer get khatmaId {
    final $$KhatmasTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.khatmaId,
      referencedTable: $db.khatmasTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KhatmasTableTableFilterComposer(
            $db: $db,
            $table: $db.khatmasTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$KhatmaSlotsTableOrderingComposer
    extends Composer<_$KhatmaDatabase, $KhatmaSlotsTable> {
  $$KhatmaSlotsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get slot => $composableBuilder(
    column: $table.slot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnOrderings(column),
  );

  $$KhatmasTableTableOrderingComposer get khatmaId {
    final $$KhatmasTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.khatmaId,
      referencedTable: $db.khatmasTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KhatmasTableTableOrderingComposer(
            $db: $db,
            $table: $db.khatmasTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$KhatmaSlotsTableAnnotationComposer
    extends Composer<_$KhatmaDatabase, $KhatmaSlotsTable> {
  $$KhatmaSlotsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get slot =>
      $composableBuilder(column: $table.slot, builder: (column) => column);

  GeneratedColumn<String> get uid =>
      $composableBuilder(column: $table.uid, builder: (column) => column);

  $$KhatmasTableTableAnnotationComposer get khatmaId {
    final $$KhatmasTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.khatmaId,
      referencedTable: $db.khatmasTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KhatmasTableTableAnnotationComposer(
            $db: $db,
            $table: $db.khatmasTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$KhatmaSlotsTableTableManager
    extends
        RootTableManager<
          _$KhatmaDatabase,
          $KhatmaSlotsTable,
          KhatmaSlot,
          $$KhatmaSlotsTableFilterComposer,
          $$KhatmaSlotsTableOrderingComposer,
          $$KhatmaSlotsTableAnnotationComposer,
          $$KhatmaSlotsTableCreateCompanionBuilder,
          $$KhatmaSlotsTableUpdateCompanionBuilder,
          (KhatmaSlot, $$KhatmaSlotsTableReferences),
          KhatmaSlot,
          PrefetchHooks Function({bool khatmaId})
        > {
  $$KhatmaSlotsTableTableManager(_$KhatmaDatabase db, $KhatmaSlotsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$KhatmaSlotsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$KhatmaSlotsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$KhatmaSlotsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> khatmaId = const Value.absent(),
                Value<int> slot = const Value.absent(),
                Value<String> uid = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => KhatmaSlotsCompanion(
                khatmaId: khatmaId,
                slot: slot,
                uid: uid,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String khatmaId,
                required int slot,
                required String uid,
                Value<int> rowid = const Value.absent(),
              }) => KhatmaSlotsCompanion.insert(
                khatmaId: khatmaId,
                slot: slot,
                uid: uid,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$KhatmaSlotsTable, KhatmaSlot>(table),
                  $$KhatmaSlotsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({khatmaId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (khatmaId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.khatmaId,
                        referencedTable: $$KhatmaSlotsTableReferences
                            ._khatmaIdTable(db),
                        referencedColumn: $$KhatmaSlotsTableReferences
                            ._khatmaIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$KhatmaSlotsTableProcessedTableManager =
    ProcessedTableManager<
      _$KhatmaDatabase,
      $KhatmaSlotsTable,
      KhatmaSlot,
      $$KhatmaSlotsTableFilterComposer,
      $$KhatmaSlotsTableOrderingComposer,
      $$KhatmaSlotsTableAnnotationComposer,
      $$KhatmaSlotsTableCreateCompanionBuilder,
      $$KhatmaSlotsTableUpdateCompanionBuilder,
      (KhatmaSlot, $$KhatmaSlotsTableReferences),
      KhatmaSlot,
      PrefetchHooks Function({bool khatmaId})
    >;
typedef $$KhatmaMembersTableCreateCompanionBuilder =
    KhatmaMembersCompanion Function({
      required String khatmaId,
      required String uid,
      required int slot,
      required String displayName,
      required String role,
      required bool standby,
      Value<int> rowid,
    });
typedef $$KhatmaMembersTableUpdateCompanionBuilder =
    KhatmaMembersCompanion Function({
      Value<String> khatmaId,
      Value<String> uid,
      Value<int> slot,
      Value<String> displayName,
      Value<String> role,
      Value<bool> standby,
      Value<int> rowid,
    });

final class $$KhatmaMembersTableReferences
    extends
        BaseReferences<_$KhatmaDatabase, $KhatmaMembersTable, KhatmaMember> {
  $$KhatmaMembersTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $KhatmasTableTable _khatmaIdTable(_$KhatmaDatabase db) => db
      .khatmasTable
      .createAlias('khatma_members__khatma_id__khatmas_table__id');

  $$KhatmasTableTableProcessedTableManager get khatmaId {
    final $_column = $_itemColumn<String>('khatma_id')!;

    final manager = $$KhatmasTableTableTableManager(
      $_db,
      $_db.khatmasTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_khatmaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$KhatmaMembersTableFilterComposer
    extends Composer<_$KhatmaDatabase, $KhatmaMembersTable> {
  $$KhatmaMembersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get slot => $composableBuilder(
    column: $table.slot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get standby => $composableBuilder(
    column: $table.standby,
    builder: (column) => ColumnFilters(column),
  );

  $$KhatmasTableTableFilterComposer get khatmaId {
    final $$KhatmasTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.khatmaId,
      referencedTable: $db.khatmasTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KhatmasTableTableFilterComposer(
            $db: $db,
            $table: $db.khatmasTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$KhatmaMembersTableOrderingComposer
    extends Composer<_$KhatmaDatabase, $KhatmaMembersTable> {
  $$KhatmaMembersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get slot => $composableBuilder(
    column: $table.slot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get standby => $composableBuilder(
    column: $table.standby,
    builder: (column) => ColumnOrderings(column),
  );

  $$KhatmasTableTableOrderingComposer get khatmaId {
    final $$KhatmasTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.khatmaId,
      referencedTable: $db.khatmasTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KhatmasTableTableOrderingComposer(
            $db: $db,
            $table: $db.khatmasTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$KhatmaMembersTableAnnotationComposer
    extends Composer<_$KhatmaDatabase, $KhatmaMembersTable> {
  $$KhatmaMembersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get uid =>
      $composableBuilder(column: $table.uid, builder: (column) => column);

  GeneratedColumn<int> get slot =>
      $composableBuilder(column: $table.slot, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<bool> get standby =>
      $composableBuilder(column: $table.standby, builder: (column) => column);

  $$KhatmasTableTableAnnotationComposer get khatmaId {
    final $$KhatmasTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.khatmaId,
      referencedTable: $db.khatmasTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KhatmasTableTableAnnotationComposer(
            $db: $db,
            $table: $db.khatmasTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$KhatmaMembersTableTableManager
    extends
        RootTableManager<
          _$KhatmaDatabase,
          $KhatmaMembersTable,
          KhatmaMember,
          $$KhatmaMembersTableFilterComposer,
          $$KhatmaMembersTableOrderingComposer,
          $$KhatmaMembersTableAnnotationComposer,
          $$KhatmaMembersTableCreateCompanionBuilder,
          $$KhatmaMembersTableUpdateCompanionBuilder,
          (KhatmaMember, $$KhatmaMembersTableReferences),
          KhatmaMember,
          PrefetchHooks Function({bool khatmaId})
        > {
  $$KhatmaMembersTableTableManager(
    _$KhatmaDatabase db,
    $KhatmaMembersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$KhatmaMembersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$KhatmaMembersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$KhatmaMembersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> khatmaId = const Value.absent(),
                Value<String> uid = const Value.absent(),
                Value<int> slot = const Value.absent(),
                Value<String> displayName = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<bool> standby = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => KhatmaMembersCompanion(
                khatmaId: khatmaId,
                uid: uid,
                slot: slot,
                displayName: displayName,
                role: role,
                standby: standby,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String khatmaId,
                required String uid,
                required int slot,
                required String displayName,
                required String role,
                required bool standby,
                Value<int> rowid = const Value.absent(),
              }) => KhatmaMembersCompanion.insert(
                khatmaId: khatmaId,
                uid: uid,
                slot: slot,
                displayName: displayName,
                role: role,
                standby: standby,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$KhatmaMembersTable, KhatmaMember>(table),
                  $$KhatmaMembersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({khatmaId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (khatmaId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.khatmaId,
                        referencedTable: $$KhatmaMembersTableReferences
                            ._khatmaIdTable(db),
                        referencedColumn: $$KhatmaMembersTableReferences
                            ._khatmaIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$KhatmaMembersTableProcessedTableManager =
    ProcessedTableManager<
      _$KhatmaDatabase,
      $KhatmaMembersTable,
      KhatmaMember,
      $$KhatmaMembersTableFilterComposer,
      $$KhatmaMembersTableOrderingComposer,
      $$KhatmaMembersTableAnnotationComposer,
      $$KhatmaMembersTableCreateCompanionBuilder,
      $$KhatmaMembersTableUpdateCompanionBuilder,
      (KhatmaMember, $$KhatmaMembersTableReferences),
      KhatmaMember,
      PrefetchHooks Function({bool khatmaId})
    >;
typedef $$KhatmaProfilesTableCreateCompanionBuilder =
    KhatmaProfilesCompanion Function({
      required String uid,
      required String name,
      required KhatmaGender gender,
      Value<int> rowid,
    });
typedef $$KhatmaProfilesTableUpdateCompanionBuilder =
    KhatmaProfilesCompanion Function({
      Value<String> uid,
      Value<String> name,
      Value<KhatmaGender> gender,
      Value<int> rowid,
    });

class $$KhatmaProfilesTableFilterComposer
    extends Composer<_$KhatmaDatabase, $KhatmaProfilesTable> {
  $$KhatmaProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<KhatmaGender, KhatmaGender, String>
  get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );
}

class $$KhatmaProfilesTableOrderingComposer
    extends Composer<_$KhatmaDatabase, $KhatmaProfilesTable> {
  $$KhatmaProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$KhatmaProfilesTableAnnotationComposer
    extends Composer<_$KhatmaDatabase, $KhatmaProfilesTable> {
  $$KhatmaProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get uid =>
      $composableBuilder(column: $table.uid, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumnWithTypeConverter<KhatmaGender, String> get gender =>
      $composableBuilder(column: $table.gender, builder: (column) => column);
}

class $$KhatmaProfilesTableTableManager
    extends
        RootTableManager<
          _$KhatmaDatabase,
          $KhatmaProfilesTable,
          KhatmaProfile,
          $$KhatmaProfilesTableFilterComposer,
          $$KhatmaProfilesTableOrderingComposer,
          $$KhatmaProfilesTableAnnotationComposer,
          $$KhatmaProfilesTableCreateCompanionBuilder,
          $$KhatmaProfilesTableUpdateCompanionBuilder,
          (
            KhatmaProfile,
            BaseReferences<
              _$KhatmaDatabase,
              $KhatmaProfilesTable,
              KhatmaProfile
            >,
          ),
          KhatmaProfile,
          PrefetchHooks Function()
        > {
  $$KhatmaProfilesTableTableManager(
    _$KhatmaDatabase db,
    $KhatmaProfilesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$KhatmaProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$KhatmaProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$KhatmaProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> uid = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<KhatmaGender> gender = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => KhatmaProfilesCompanion(
                uid: uid,
                name: name,
                gender: gender,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String uid,
                required String name,
                required KhatmaGender gender,
                Value<int> rowid = const Value.absent(),
              }) => KhatmaProfilesCompanion.insert(
                uid: uid,
                name: name,
                gender: gender,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$KhatmaProfilesTable, KhatmaProfile>(table),
                  BaseReferences<
                    _$KhatmaDatabase,
                    $KhatmaProfilesTable,
                    KhatmaProfile
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$KhatmaProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$KhatmaDatabase,
      $KhatmaProfilesTable,
      KhatmaProfile,
      $$KhatmaProfilesTableFilterComposer,
      $$KhatmaProfilesTableOrderingComposer,
      $$KhatmaProfilesTableAnnotationComposer,
      $$KhatmaProfilesTableCreateCompanionBuilder,
      $$KhatmaProfilesTableUpdateCompanionBuilder,
      (
        KhatmaProfile,
        BaseReferences<_$KhatmaDatabase, $KhatmaProfilesTable, KhatmaProfile>,
      ),
      KhatmaProfile,
      PrefetchHooks Function()
    >;
typedef $$HomeReadingsTableCreateCompanionBuilder =
    HomeReadingsCompanion Function({
      required String khatmaId,
      required String assignmentId,
      required int cycle,
      Value<String?> uid,
      required int slot,
      required int juz,
      required DateTime doneAt,
      Value<String?> note,
      Value<String?> substituteFor,
      Value<String?> readerUid,
      required bool pendingSync,
      Value<String?> syncError,
      Value<int> rowid,
    });
typedef $$HomeReadingsTableUpdateCompanionBuilder =
    HomeReadingsCompanion Function({
      Value<String> khatmaId,
      Value<String> assignmentId,
      Value<int> cycle,
      Value<String?> uid,
      Value<int> slot,
      Value<int> juz,
      Value<DateTime> doneAt,
      Value<String?> note,
      Value<String?> substituteFor,
      Value<String?> readerUid,
      Value<bool> pendingSync,
      Value<String?> syncError,
      Value<int> rowid,
    });

final class $$HomeReadingsTableReferences
    extends BaseReferences<_$KhatmaDatabase, $HomeReadingsTable, HomeReading> {
  $$HomeReadingsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $KhatmasTableTable _khatmaIdTable(_$KhatmaDatabase db) => db
      .khatmasTable
      .createAlias('home_readings__khatma_id__khatmas_table__id');

  $$KhatmasTableTableProcessedTableManager get khatmaId {
    final $_column = $_itemColumn<String>('khatma_id')!;

    final manager = $$KhatmasTableTableTableManager(
      $_db,
      $_db.khatmasTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_khatmaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$HomeReadingsTableFilterComposer
    extends Composer<_$KhatmaDatabase, $HomeReadingsTable> {
  $$HomeReadingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get assignmentId => $composableBuilder(
    column: $table.assignmentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cycle => $composableBuilder(
    column: $table.cycle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get slot => $composableBuilder(
    column: $table.slot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get juz => $composableBuilder(
    column: $table.juz,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get doneAt => $composableBuilder(
    column: $table.doneAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get substituteFor => $composableBuilder(
    column: $table.substituteFor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get readerUid => $composableBuilder(
    column: $table.readerUid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get pendingSync => $composableBuilder(
    column: $table.pendingSync,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncError => $composableBuilder(
    column: $table.syncError,
    builder: (column) => ColumnFilters(column),
  );

  $$KhatmasTableTableFilterComposer get khatmaId {
    final $$KhatmasTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.khatmaId,
      referencedTable: $db.khatmasTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KhatmasTableTableFilterComposer(
            $db: $db,
            $table: $db.khatmasTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HomeReadingsTableOrderingComposer
    extends Composer<_$KhatmaDatabase, $HomeReadingsTable> {
  $$HomeReadingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get assignmentId => $composableBuilder(
    column: $table.assignmentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cycle => $composableBuilder(
    column: $table.cycle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get slot => $composableBuilder(
    column: $table.slot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get juz => $composableBuilder(
    column: $table.juz,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get doneAt => $composableBuilder(
    column: $table.doneAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get substituteFor => $composableBuilder(
    column: $table.substituteFor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get readerUid => $composableBuilder(
    column: $table.readerUid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pendingSync => $composableBuilder(
    column: $table.pendingSync,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncError => $composableBuilder(
    column: $table.syncError,
    builder: (column) => ColumnOrderings(column),
  );

  $$KhatmasTableTableOrderingComposer get khatmaId {
    final $$KhatmasTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.khatmaId,
      referencedTable: $db.khatmasTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KhatmasTableTableOrderingComposer(
            $db: $db,
            $table: $db.khatmasTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HomeReadingsTableAnnotationComposer
    extends Composer<_$KhatmaDatabase, $HomeReadingsTable> {
  $$HomeReadingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get assignmentId => $composableBuilder(
    column: $table.assignmentId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cycle =>
      $composableBuilder(column: $table.cycle, builder: (column) => column);

  GeneratedColumn<String> get uid =>
      $composableBuilder(column: $table.uid, builder: (column) => column);

  GeneratedColumn<int> get slot =>
      $composableBuilder(column: $table.slot, builder: (column) => column);

  GeneratedColumn<int> get juz =>
      $composableBuilder(column: $table.juz, builder: (column) => column);

  GeneratedColumn<DateTime> get doneAt =>
      $composableBuilder(column: $table.doneAt, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<String> get substituteFor => $composableBuilder(
    column: $table.substituteFor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get readerUid =>
      $composableBuilder(column: $table.readerUid, builder: (column) => column);

  GeneratedColumn<bool> get pendingSync => $composableBuilder(
    column: $table.pendingSync,
    builder: (column) => column,
  );

  GeneratedColumn<String> get syncError =>
      $composableBuilder(column: $table.syncError, builder: (column) => column);

  $$KhatmasTableTableAnnotationComposer get khatmaId {
    final $$KhatmasTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.khatmaId,
      referencedTable: $db.khatmasTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KhatmasTableTableAnnotationComposer(
            $db: $db,
            $table: $db.khatmasTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HomeReadingsTableTableManager
    extends
        RootTableManager<
          _$KhatmaDatabase,
          $HomeReadingsTable,
          HomeReading,
          $$HomeReadingsTableFilterComposer,
          $$HomeReadingsTableOrderingComposer,
          $$HomeReadingsTableAnnotationComposer,
          $$HomeReadingsTableCreateCompanionBuilder,
          $$HomeReadingsTableUpdateCompanionBuilder,
          (HomeReading, $$HomeReadingsTableReferences),
          HomeReading,
          PrefetchHooks Function({bool khatmaId})
        > {
  $$HomeReadingsTableTableManager(_$KhatmaDatabase db, $HomeReadingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HomeReadingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HomeReadingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HomeReadingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> khatmaId = const Value.absent(),
                Value<String> assignmentId = const Value.absent(),
                Value<int> cycle = const Value.absent(),
                Value<String?> uid = const Value.absent(),
                Value<int> slot = const Value.absent(),
                Value<int> juz = const Value.absent(),
                Value<DateTime> doneAt = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<String?> substituteFor = const Value.absent(),
                Value<String?> readerUid = const Value.absent(),
                Value<bool> pendingSync = const Value.absent(),
                Value<String?> syncError = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HomeReadingsCompanion(
                khatmaId: khatmaId,
                assignmentId: assignmentId,
                cycle: cycle,
                uid: uid,
                slot: slot,
                juz: juz,
                doneAt: doneAt,
                note: note,
                substituteFor: substituteFor,
                readerUid: readerUid,
                pendingSync: pendingSync,
                syncError: syncError,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String khatmaId,
                required String assignmentId,
                required int cycle,
                Value<String?> uid = const Value.absent(),
                required int slot,
                required int juz,
                required DateTime doneAt,
                Value<String?> note = const Value.absent(),
                Value<String?> substituteFor = const Value.absent(),
                Value<String?> readerUid = const Value.absent(),
                required bool pendingSync,
                Value<String?> syncError = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HomeReadingsCompanion.insert(
                khatmaId: khatmaId,
                assignmentId: assignmentId,
                cycle: cycle,
                uid: uid,
                slot: slot,
                juz: juz,
                doneAt: doneAt,
                note: note,
                substituteFor: substituteFor,
                readerUid: readerUid,
                pendingSync: pendingSync,
                syncError: syncError,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$HomeReadingsTable, HomeReading>(table),
                  $$HomeReadingsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({khatmaId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (khatmaId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.khatmaId,
                        referencedTable: $$HomeReadingsTableReferences
                            ._khatmaIdTable(db),
                        referencedColumn: $$HomeReadingsTableReferences
                            ._khatmaIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$HomeReadingsTableProcessedTableManager =
    ProcessedTableManager<
      _$KhatmaDatabase,
      $HomeReadingsTable,
      HomeReading,
      $$HomeReadingsTableFilterComposer,
      $$HomeReadingsTableOrderingComposer,
      $$HomeReadingsTableAnnotationComposer,
      $$HomeReadingsTableCreateCompanionBuilder,
      $$HomeReadingsTableUpdateCompanionBuilder,
      (HomeReading, $$HomeReadingsTableReferences),
      HomeReading,
      PrefetchHooks Function({bool khatmaId})
    >;
typedef $$VacantAssignmentsTableCreateCompanionBuilder =
    VacantAssignmentsCompanion Function({
      required String khatmaId,
      required int cycle,
      required int slot,
      Value<String?> readerUid,
      required bool isVacant,
      Value<int> rowid,
    });
typedef $$VacantAssignmentsTableUpdateCompanionBuilder =
    VacantAssignmentsCompanion Function({
      Value<String> khatmaId,
      Value<int> cycle,
      Value<int> slot,
      Value<String?> readerUid,
      Value<bool> isVacant,
      Value<int> rowid,
    });

final class $$VacantAssignmentsTableReferences
    extends
        BaseReferences<
          _$KhatmaDatabase,
          $VacantAssignmentsTable,
          VacantAssignment
        > {
  $$VacantAssignmentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $KhatmasTableTable _khatmaIdTable(_$KhatmaDatabase db) => db
      .khatmasTable
      .createAlias('vacant_assignments__khatma_id__khatmas_table__id');

  $$KhatmasTableTableProcessedTableManager get khatmaId {
    final $_column = $_itemColumn<String>('khatma_id')!;

    final manager = $$KhatmasTableTableTableManager(
      $_db,
      $_db.khatmasTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_khatmaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$VacantAssignmentsTableFilterComposer
    extends Composer<_$KhatmaDatabase, $VacantAssignmentsTable> {
  $$VacantAssignmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get cycle => $composableBuilder(
    column: $table.cycle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get slot => $composableBuilder(
    column: $table.slot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get readerUid => $composableBuilder(
    column: $table.readerUid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isVacant => $composableBuilder(
    column: $table.isVacant,
    builder: (column) => ColumnFilters(column),
  );

  $$KhatmasTableTableFilterComposer get khatmaId {
    final $$KhatmasTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.khatmaId,
      referencedTable: $db.khatmasTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KhatmasTableTableFilterComposer(
            $db: $db,
            $table: $db.khatmasTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VacantAssignmentsTableOrderingComposer
    extends Composer<_$KhatmaDatabase, $VacantAssignmentsTable> {
  $$VacantAssignmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get cycle => $composableBuilder(
    column: $table.cycle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get slot => $composableBuilder(
    column: $table.slot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get readerUid => $composableBuilder(
    column: $table.readerUid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isVacant => $composableBuilder(
    column: $table.isVacant,
    builder: (column) => ColumnOrderings(column),
  );

  $$KhatmasTableTableOrderingComposer get khatmaId {
    final $$KhatmasTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.khatmaId,
      referencedTable: $db.khatmasTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KhatmasTableTableOrderingComposer(
            $db: $db,
            $table: $db.khatmasTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VacantAssignmentsTableAnnotationComposer
    extends Composer<_$KhatmaDatabase, $VacantAssignmentsTable> {
  $$VacantAssignmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get cycle =>
      $composableBuilder(column: $table.cycle, builder: (column) => column);

  GeneratedColumn<int> get slot =>
      $composableBuilder(column: $table.slot, builder: (column) => column);

  GeneratedColumn<String> get readerUid =>
      $composableBuilder(column: $table.readerUid, builder: (column) => column);

  GeneratedColumn<bool> get isVacant =>
      $composableBuilder(column: $table.isVacant, builder: (column) => column);

  $$KhatmasTableTableAnnotationComposer get khatmaId {
    final $$KhatmasTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.khatmaId,
      referencedTable: $db.khatmasTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KhatmasTableTableAnnotationComposer(
            $db: $db,
            $table: $db.khatmasTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VacantAssignmentsTableTableManager
    extends
        RootTableManager<
          _$KhatmaDatabase,
          $VacantAssignmentsTable,
          VacantAssignment,
          $$VacantAssignmentsTableFilterComposer,
          $$VacantAssignmentsTableOrderingComposer,
          $$VacantAssignmentsTableAnnotationComposer,
          $$VacantAssignmentsTableCreateCompanionBuilder,
          $$VacantAssignmentsTableUpdateCompanionBuilder,
          (VacantAssignment, $$VacantAssignmentsTableReferences),
          VacantAssignment,
          PrefetchHooks Function({bool khatmaId})
        > {
  $$VacantAssignmentsTableTableManager(
    _$KhatmaDatabase db,
    $VacantAssignmentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VacantAssignmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VacantAssignmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VacantAssignmentsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> khatmaId = const Value.absent(),
                Value<int> cycle = const Value.absent(),
                Value<int> slot = const Value.absent(),
                Value<String?> readerUid = const Value.absent(),
                Value<bool> isVacant = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VacantAssignmentsCompanion(
                khatmaId: khatmaId,
                cycle: cycle,
                slot: slot,
                readerUid: readerUid,
                isVacant: isVacant,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String khatmaId,
                required int cycle,
                required int slot,
                Value<String?> readerUid = const Value.absent(),
                required bool isVacant,
                Value<int> rowid = const Value.absent(),
              }) => VacantAssignmentsCompanion.insert(
                khatmaId: khatmaId,
                cycle: cycle,
                slot: slot,
                readerUid: readerUid,
                isVacant: isVacant,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VacantAssignmentsTable, VacantAssignment>(table),
                  $$VacantAssignmentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({khatmaId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (khatmaId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.khatmaId,
                        referencedTable: $$VacantAssignmentsTableReferences
                            ._khatmaIdTable(db),
                        referencedColumn: $$VacantAssignmentsTableReferences
                            ._khatmaIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$VacantAssignmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$KhatmaDatabase,
      $VacantAssignmentsTable,
      VacantAssignment,
      $$VacantAssignmentsTableFilterComposer,
      $$VacantAssignmentsTableOrderingComposer,
      $$VacantAssignmentsTableAnnotationComposer,
      $$VacantAssignmentsTableCreateCompanionBuilder,
      $$VacantAssignmentsTableUpdateCompanionBuilder,
      (VacantAssignment, $$VacantAssignmentsTableReferences),
      VacantAssignment,
      PrefetchHooks Function({bool khatmaId})
    >;
typedef $$WirdJournalsTableCreateCompanionBuilder =
    WirdJournalsCompanion Function({
      required String khatmaId,
      required int cycle,
      required String uid,
      Value<String> note,
      Value<int?> helpJuz,
      Value<bool> pendingSync,
      Value<int> rowid,
    });
typedef $$WirdJournalsTableUpdateCompanionBuilder =
    WirdJournalsCompanion Function({
      Value<String> khatmaId,
      Value<int> cycle,
      Value<String> uid,
      Value<String> note,
      Value<int?> helpJuz,
      Value<bool> pendingSync,
      Value<int> rowid,
    });

class $$WirdJournalsTableFilterComposer
    extends Composer<_$KhatmaDatabase, $WirdJournalsTable> {
  $$WirdJournalsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get khatmaId => $composableBuilder(
    column: $table.khatmaId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cycle => $composableBuilder(
    column: $table.cycle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get helpJuz => $composableBuilder(
    column: $table.helpJuz,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get pendingSync => $composableBuilder(
    column: $table.pendingSync,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WirdJournalsTableOrderingComposer
    extends Composer<_$KhatmaDatabase, $WirdJournalsTable> {
  $$WirdJournalsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get khatmaId => $composableBuilder(
    column: $table.khatmaId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cycle => $composableBuilder(
    column: $table.cycle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get helpJuz => $composableBuilder(
    column: $table.helpJuz,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pendingSync => $composableBuilder(
    column: $table.pendingSync,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WirdJournalsTableAnnotationComposer
    extends Composer<_$KhatmaDatabase, $WirdJournalsTable> {
  $$WirdJournalsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get khatmaId =>
      $composableBuilder(column: $table.khatmaId, builder: (column) => column);

  GeneratedColumn<int> get cycle =>
      $composableBuilder(column: $table.cycle, builder: (column) => column);

  GeneratedColumn<String> get uid =>
      $composableBuilder(column: $table.uid, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get helpJuz =>
      $composableBuilder(column: $table.helpJuz, builder: (column) => column);

  GeneratedColumn<bool> get pendingSync => $composableBuilder(
    column: $table.pendingSync,
    builder: (column) => column,
  );
}

class $$WirdJournalsTableTableManager
    extends
        RootTableManager<
          _$KhatmaDatabase,
          $WirdJournalsTable,
          WirdJournal,
          $$WirdJournalsTableFilterComposer,
          $$WirdJournalsTableOrderingComposer,
          $$WirdJournalsTableAnnotationComposer,
          $$WirdJournalsTableCreateCompanionBuilder,
          $$WirdJournalsTableUpdateCompanionBuilder,
          (
            WirdJournal,
            BaseReferences<_$KhatmaDatabase, $WirdJournalsTable, WirdJournal>,
          ),
          WirdJournal,
          PrefetchHooks Function()
        > {
  $$WirdJournalsTableTableManager(_$KhatmaDatabase db, $WirdJournalsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WirdJournalsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WirdJournalsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WirdJournalsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> khatmaId = const Value.absent(),
                Value<int> cycle = const Value.absent(),
                Value<String> uid = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<int?> helpJuz = const Value.absent(),
                Value<bool> pendingSync = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WirdJournalsCompanion(
                khatmaId: khatmaId,
                cycle: cycle,
                uid: uid,
                note: note,
                helpJuz: helpJuz,
                pendingSync: pendingSync,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String khatmaId,
                required int cycle,
                required String uid,
                Value<String> note = const Value.absent(),
                Value<int?> helpJuz = const Value.absent(),
                Value<bool> pendingSync = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WirdJournalsCompanion.insert(
                khatmaId: khatmaId,
                cycle: cycle,
                uid: uid,
                note: note,
                helpJuz: helpJuz,
                pendingSync: pendingSync,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WirdJournalsTable, WirdJournal>(table),
                  BaseReferences<
                    _$KhatmaDatabase,
                    $WirdJournalsTable,
                    WirdJournal
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WirdJournalsTableProcessedTableManager =
    ProcessedTableManager<
      _$KhatmaDatabase,
      $WirdJournalsTable,
      WirdJournal,
      $$WirdJournalsTableFilterComposer,
      $$WirdJournalsTableOrderingComposer,
      $$WirdJournalsTableAnnotationComposer,
      $$WirdJournalsTableCreateCompanionBuilder,
      $$WirdJournalsTableUpdateCompanionBuilder,
      (
        WirdJournal,
        BaseReferences<_$KhatmaDatabase, $WirdJournalsTable, WirdJournal>,
      ),
      WirdJournal,
      PrefetchHooks Function()
    >;
typedef $$AccountProfilesTableCreateCompanionBuilder =
    AccountProfilesCompanion Function({
      required String uid,
      required String name,
      Value<int> rowid,
    });
typedef $$AccountProfilesTableUpdateCompanionBuilder =
    AccountProfilesCompanion Function({
      Value<String> uid,
      Value<String> name,
      Value<int> rowid,
    });

class $$AccountProfilesTableFilterComposer
    extends Composer<_$KhatmaDatabase, $AccountProfilesTable> {
  $$AccountProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AccountProfilesTableOrderingComposer
    extends Composer<_$KhatmaDatabase, $AccountProfilesTable> {
  $$AccountProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AccountProfilesTableAnnotationComposer
    extends Composer<_$KhatmaDatabase, $AccountProfilesTable> {
  $$AccountProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get uid =>
      $composableBuilder(column: $table.uid, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);
}

class $$AccountProfilesTableTableManager
    extends
        RootTableManager<
          _$KhatmaDatabase,
          $AccountProfilesTable,
          AccountProfileData,
          $$AccountProfilesTableFilterComposer,
          $$AccountProfilesTableOrderingComposer,
          $$AccountProfilesTableAnnotationComposer,
          $$AccountProfilesTableCreateCompanionBuilder,
          $$AccountProfilesTableUpdateCompanionBuilder,
          (
            AccountProfileData,
            BaseReferences<
              _$KhatmaDatabase,
              $AccountProfilesTable,
              AccountProfileData
            >,
          ),
          AccountProfileData,
          PrefetchHooks Function()
        > {
  $$AccountProfilesTableTableManager(
    _$KhatmaDatabase db,
    $AccountProfilesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AccountProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AccountProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AccountProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> uid = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => AccountProfilesCompanion(uid: uid, name: name, rowid: rowid),
          createCompanionCallback:
              ({
                required String uid,
                required String name,
                Value<int> rowid = const Value.absent(),
              }) => AccountProfilesCompanion.insert(
                uid: uid,
                name: name,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AccountProfilesTable, AccountProfileData>(table),
                  BaseReferences<
                    _$KhatmaDatabase,
                    $AccountProfilesTable,
                    AccountProfileData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AccountProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$KhatmaDatabase,
      $AccountProfilesTable,
      AccountProfileData,
      $$AccountProfilesTableFilterComposer,
      $$AccountProfilesTableOrderingComposer,
      $$AccountProfilesTableAnnotationComposer,
      $$AccountProfilesTableCreateCompanionBuilder,
      $$AccountProfilesTableUpdateCompanionBuilder,
      (
        AccountProfileData,
        BaseReferences<
          _$KhatmaDatabase,
          $AccountProfilesTable,
          AccountProfileData
        >,
      ),
      AccountProfileData,
      PrefetchHooks Function()
    >;
typedef $$StatsAssignmentsTableCreateCompanionBuilder =
    StatsAssignmentsCompanion Function({
      required String uid,
      required String khatmaId,
      required int cycle,
      required String substituteFor,
      required DateTime deadline,
      Value<int> rowid,
    });
typedef $$StatsAssignmentsTableUpdateCompanionBuilder =
    StatsAssignmentsCompanion Function({
      Value<String> uid,
      Value<String> khatmaId,
      Value<int> cycle,
      Value<String> substituteFor,
      Value<DateTime> deadline,
      Value<int> rowid,
    });

class $$StatsAssignmentsTableFilterComposer
    extends Composer<_$KhatmaDatabase, $StatsAssignmentsTable> {
  $$StatsAssignmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get khatmaId => $composableBuilder(
    column: $table.khatmaId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cycle => $composableBuilder(
    column: $table.cycle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get substituteFor => $composableBuilder(
    column: $table.substituteFor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get deadline =>
      $composableBuilder(
        column: $table.deadline,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );
}

class $$StatsAssignmentsTableOrderingComposer
    extends Composer<_$KhatmaDatabase, $StatsAssignmentsTable> {
  $$StatsAssignmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get khatmaId => $composableBuilder(
    column: $table.khatmaId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cycle => $composableBuilder(
    column: $table.cycle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get substituteFor => $composableBuilder(
    column: $table.substituteFor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deadline => $composableBuilder(
    column: $table.deadline,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StatsAssignmentsTableAnnotationComposer
    extends Composer<_$KhatmaDatabase, $StatsAssignmentsTable> {
  $$StatsAssignmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get uid =>
      $composableBuilder(column: $table.uid, builder: (column) => column);

  GeneratedColumn<String> get khatmaId =>
      $composableBuilder(column: $table.khatmaId, builder: (column) => column);

  GeneratedColumn<int> get cycle =>
      $composableBuilder(column: $table.cycle, builder: (column) => column);

  GeneratedColumn<String> get substituteFor => $composableBuilder(
    column: $table.substituteFor,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime, int> get deadline =>
      $composableBuilder(column: $table.deadline, builder: (column) => column);
}

class $$StatsAssignmentsTableTableManager
    extends
        RootTableManager<
          _$KhatmaDatabase,
          $StatsAssignmentsTable,
          StatsAssignmentData,
          $$StatsAssignmentsTableFilterComposer,
          $$StatsAssignmentsTableOrderingComposer,
          $$StatsAssignmentsTableAnnotationComposer,
          $$StatsAssignmentsTableCreateCompanionBuilder,
          $$StatsAssignmentsTableUpdateCompanionBuilder,
          (
            StatsAssignmentData,
            BaseReferences<
              _$KhatmaDatabase,
              $StatsAssignmentsTable,
              StatsAssignmentData
            >,
          ),
          StatsAssignmentData,
          PrefetchHooks Function()
        > {
  $$StatsAssignmentsTableTableManager(
    _$KhatmaDatabase db,
    $StatsAssignmentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StatsAssignmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StatsAssignmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StatsAssignmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> uid = const Value.absent(),
                Value<String> khatmaId = const Value.absent(),
                Value<int> cycle = const Value.absent(),
                Value<String> substituteFor = const Value.absent(),
                Value<DateTime> deadline = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StatsAssignmentsCompanion(
                uid: uid,
                khatmaId: khatmaId,
                cycle: cycle,
                substituteFor: substituteFor,
                deadline: deadline,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String uid,
                required String khatmaId,
                required int cycle,
                required String substituteFor,
                required DateTime deadline,
                Value<int> rowid = const Value.absent(),
              }) => StatsAssignmentsCompanion.insert(
                uid: uid,
                khatmaId: khatmaId,
                cycle: cycle,
                substituteFor: substituteFor,
                deadline: deadline,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StatsAssignmentsTable, StatsAssignmentData>(
                    table,
                  ),
                  BaseReferences<
                    _$KhatmaDatabase,
                    $StatsAssignmentsTable,
                    StatsAssignmentData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StatsAssignmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$KhatmaDatabase,
      $StatsAssignmentsTable,
      StatsAssignmentData,
      $$StatsAssignmentsTableFilterComposer,
      $$StatsAssignmentsTableOrderingComposer,
      $$StatsAssignmentsTableAnnotationComposer,
      $$StatsAssignmentsTableCreateCompanionBuilder,
      $$StatsAssignmentsTableUpdateCompanionBuilder,
      (
        StatsAssignmentData,
        BaseReferences<
          _$KhatmaDatabase,
          $StatsAssignmentsTable,
          StatsAssignmentData
        >,
      ),
      StatsAssignmentData,
      PrefetchHooks Function()
    >;
typedef $$StatsReadingsTableCreateCompanionBuilder =
    StatsReadingsCompanion Function({
      required String uid,
      required String khatmaId,
      required String readingId,
      required int cycle,
      Value<String?> substituteFor,
      required DateTime doneAt,
      Value<int> rowid,
    });
typedef $$StatsReadingsTableUpdateCompanionBuilder =
    StatsReadingsCompanion Function({
      Value<String> uid,
      Value<String> khatmaId,
      Value<String> readingId,
      Value<int> cycle,
      Value<String?> substituteFor,
      Value<DateTime> doneAt,
      Value<int> rowid,
    });

class $$StatsReadingsTableFilterComposer
    extends Composer<_$KhatmaDatabase, $StatsReadingsTable> {
  $$StatsReadingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get khatmaId => $composableBuilder(
    column: $table.khatmaId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get readingId => $composableBuilder(
    column: $table.readingId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cycle => $composableBuilder(
    column: $table.cycle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get substituteFor => $composableBuilder(
    column: $table.substituteFor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, int> get doneAt =>
      $composableBuilder(
        column: $table.doneAt,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );
}

class $$StatsReadingsTableOrderingComposer
    extends Composer<_$KhatmaDatabase, $StatsReadingsTable> {
  $$StatsReadingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get khatmaId => $composableBuilder(
    column: $table.khatmaId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get readingId => $composableBuilder(
    column: $table.readingId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cycle => $composableBuilder(
    column: $table.cycle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get substituteFor => $composableBuilder(
    column: $table.substituteFor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get doneAt => $composableBuilder(
    column: $table.doneAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StatsReadingsTableAnnotationComposer
    extends Composer<_$KhatmaDatabase, $StatsReadingsTable> {
  $$StatsReadingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get uid =>
      $composableBuilder(column: $table.uid, builder: (column) => column);

  GeneratedColumn<String> get khatmaId =>
      $composableBuilder(column: $table.khatmaId, builder: (column) => column);

  GeneratedColumn<String> get readingId =>
      $composableBuilder(column: $table.readingId, builder: (column) => column);

  GeneratedColumn<int> get cycle =>
      $composableBuilder(column: $table.cycle, builder: (column) => column);

  GeneratedColumn<String> get substituteFor => $composableBuilder(
    column: $table.substituteFor,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime, int> get doneAt =>
      $composableBuilder(column: $table.doneAt, builder: (column) => column);
}

class $$StatsReadingsTableTableManager
    extends
        RootTableManager<
          _$KhatmaDatabase,
          $StatsReadingsTable,
          StatsReadingData,
          $$StatsReadingsTableFilterComposer,
          $$StatsReadingsTableOrderingComposer,
          $$StatsReadingsTableAnnotationComposer,
          $$StatsReadingsTableCreateCompanionBuilder,
          $$StatsReadingsTableUpdateCompanionBuilder,
          (
            StatsReadingData,
            BaseReferences<
              _$KhatmaDatabase,
              $StatsReadingsTable,
              StatsReadingData
            >,
          ),
          StatsReadingData,
          PrefetchHooks Function()
        > {
  $$StatsReadingsTableTableManager(
    _$KhatmaDatabase db,
    $StatsReadingsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StatsReadingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StatsReadingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StatsReadingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> uid = const Value.absent(),
                Value<String> khatmaId = const Value.absent(),
                Value<String> readingId = const Value.absent(),
                Value<int> cycle = const Value.absent(),
                Value<String?> substituteFor = const Value.absent(),
                Value<DateTime> doneAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StatsReadingsCompanion(
                uid: uid,
                khatmaId: khatmaId,
                readingId: readingId,
                cycle: cycle,
                substituteFor: substituteFor,
                doneAt: doneAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String uid,
                required String khatmaId,
                required String readingId,
                required int cycle,
                Value<String?> substituteFor = const Value.absent(),
                required DateTime doneAt,
                Value<int> rowid = const Value.absent(),
              }) => StatsReadingsCompanion.insert(
                uid: uid,
                khatmaId: khatmaId,
                readingId: readingId,
                cycle: cycle,
                substituteFor: substituteFor,
                doneAt: doneAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StatsReadingsTable, StatsReadingData>(table),
                  BaseReferences<
                    _$KhatmaDatabase,
                    $StatsReadingsTable,
                    StatsReadingData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StatsReadingsTableProcessedTableManager =
    ProcessedTableManager<
      _$KhatmaDatabase,
      $StatsReadingsTable,
      StatsReadingData,
      $$StatsReadingsTableFilterComposer,
      $$StatsReadingsTableOrderingComposer,
      $$StatsReadingsTableAnnotationComposer,
      $$StatsReadingsTableCreateCompanionBuilder,
      $$StatsReadingsTableUpdateCompanionBuilder,
      (
        StatsReadingData,
        BaseReferences<_$KhatmaDatabase, $StatsReadingsTable, StatsReadingData>,
      ),
      StatsReadingData,
      PrefetchHooks Function()
    >;
typedef $$StatsCoverageTableCreateCompanionBuilder =
    StatsCoverageCompanion Function({
      required String uid,
      required bool complete,
      Value<int> rowid,
    });
typedef $$StatsCoverageTableUpdateCompanionBuilder =
    StatsCoverageCompanion Function({
      Value<String> uid,
      Value<bool> complete,
      Value<int> rowid,
    });

class $$StatsCoverageTableFilterComposer
    extends Composer<_$KhatmaDatabase, $StatsCoverageTable> {
  $$StatsCoverageTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get complete => $composableBuilder(
    column: $table.complete,
    builder: (column) => ColumnFilters(column),
  );
}

class $$StatsCoverageTableOrderingComposer
    extends Composer<_$KhatmaDatabase, $StatsCoverageTable> {
  $$StatsCoverageTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get complete => $composableBuilder(
    column: $table.complete,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StatsCoverageTableAnnotationComposer
    extends Composer<_$KhatmaDatabase, $StatsCoverageTable> {
  $$StatsCoverageTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get uid =>
      $composableBuilder(column: $table.uid, builder: (column) => column);

  GeneratedColumn<bool> get complete =>
      $composableBuilder(column: $table.complete, builder: (column) => column);
}

class $$StatsCoverageTableTableManager
    extends
        RootTableManager<
          _$KhatmaDatabase,
          $StatsCoverageTable,
          StatsCoverageData,
          $$StatsCoverageTableFilterComposer,
          $$StatsCoverageTableOrderingComposer,
          $$StatsCoverageTableAnnotationComposer,
          $$StatsCoverageTableCreateCompanionBuilder,
          $$StatsCoverageTableUpdateCompanionBuilder,
          (
            StatsCoverageData,
            BaseReferences<
              _$KhatmaDatabase,
              $StatsCoverageTable,
              StatsCoverageData
            >,
          ),
          StatsCoverageData,
          PrefetchHooks Function()
        > {
  $$StatsCoverageTableTableManager(
    _$KhatmaDatabase db,
    $StatsCoverageTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StatsCoverageTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StatsCoverageTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StatsCoverageTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> uid = const Value.absent(),
                Value<bool> complete = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StatsCoverageCompanion(
                uid: uid,
                complete: complete,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String uid,
                required bool complete,
                Value<int> rowid = const Value.absent(),
              }) => StatsCoverageCompanion.insert(
                uid: uid,
                complete: complete,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StatsCoverageTable, StatsCoverageData>(table),
                  BaseReferences<
                    _$KhatmaDatabase,
                    $StatsCoverageTable,
                    StatsCoverageData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StatsCoverageTableProcessedTableManager =
    ProcessedTableManager<
      _$KhatmaDatabase,
      $StatsCoverageTable,
      StatsCoverageData,
      $$StatsCoverageTableFilterComposer,
      $$StatsCoverageTableOrderingComposer,
      $$StatsCoverageTableAnnotationComposer,
      $$StatsCoverageTableCreateCompanionBuilder,
      $$StatsCoverageTableUpdateCompanionBuilder,
      (
        StatsCoverageData,
        BaseReferences<
          _$KhatmaDatabase,
          $StatsCoverageTable,
          StatsCoverageData
        >,
      ),
      StatsCoverageData,
      PrefetchHooks Function()
    >;
typedef $$MemberRosterHeadersTableCreateCompanionBuilder =
    MemberRosterHeadersCompanion Function({
      required String khatmaId,
      required String adminId,
      required KhatmaType type,
      required DateTime startDate,
      required int cyclesPassed,
      required int activeCount,
      required int waitlistCount,
      Value<int> rowid,
    });
typedef $$MemberRosterHeadersTableUpdateCompanionBuilder =
    MemberRosterHeadersCompanion Function({
      Value<String> khatmaId,
      Value<String> adminId,
      Value<KhatmaType> type,
      Value<DateTime> startDate,
      Value<int> cyclesPassed,
      Value<int> activeCount,
      Value<int> waitlistCount,
      Value<int> rowid,
    });

class $$MemberRosterHeadersTableFilterComposer
    extends Composer<_$KhatmaDatabase, $MemberRosterHeadersTable> {
  $$MemberRosterHeadersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get khatmaId => $composableBuilder(
    column: $table.khatmaId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get adminId => $composableBuilder(
    column: $table.adminId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<KhatmaType, KhatmaType, String> get type =>
      $composableBuilder(
        column: $table.type,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cyclesPassed => $composableBuilder(
    column: $table.cyclesPassed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get activeCount => $composableBuilder(
    column: $table.activeCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get waitlistCount => $composableBuilder(
    column: $table.waitlistCount,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MemberRosterHeadersTableOrderingComposer
    extends Composer<_$KhatmaDatabase, $MemberRosterHeadersTable> {
  $$MemberRosterHeadersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get khatmaId => $composableBuilder(
    column: $table.khatmaId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get adminId => $composableBuilder(
    column: $table.adminId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cyclesPassed => $composableBuilder(
    column: $table.cyclesPassed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get activeCount => $composableBuilder(
    column: $table.activeCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get waitlistCount => $composableBuilder(
    column: $table.waitlistCount,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MemberRosterHeadersTableAnnotationComposer
    extends Composer<_$KhatmaDatabase, $MemberRosterHeadersTable> {
  $$MemberRosterHeadersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get khatmaId =>
      $composableBuilder(column: $table.khatmaId, builder: (column) => column);

  GeneratedColumn<String> get adminId =>
      $composableBuilder(column: $table.adminId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<KhatmaType, String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<int> get cyclesPassed => $composableBuilder(
    column: $table.cyclesPassed,
    builder: (column) => column,
  );

  GeneratedColumn<int> get activeCount => $composableBuilder(
    column: $table.activeCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get waitlistCount => $composableBuilder(
    column: $table.waitlistCount,
    builder: (column) => column,
  );
}

class $$MemberRosterHeadersTableTableManager
    extends
        RootTableManager<
          _$KhatmaDatabase,
          $MemberRosterHeadersTable,
          MemberRosterHeader,
          $$MemberRosterHeadersTableFilterComposer,
          $$MemberRosterHeadersTableOrderingComposer,
          $$MemberRosterHeadersTableAnnotationComposer,
          $$MemberRosterHeadersTableCreateCompanionBuilder,
          $$MemberRosterHeadersTableUpdateCompanionBuilder,
          (
            MemberRosterHeader,
            BaseReferences<
              _$KhatmaDatabase,
              $MemberRosterHeadersTable,
              MemberRosterHeader
            >,
          ),
          MemberRosterHeader,
          PrefetchHooks Function()
        > {
  $$MemberRosterHeadersTableTableManager(
    _$KhatmaDatabase db,
    $MemberRosterHeadersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MemberRosterHeadersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MemberRosterHeadersTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MemberRosterHeadersTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> khatmaId = const Value.absent(),
                Value<String> adminId = const Value.absent(),
                Value<KhatmaType> type = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<int> cyclesPassed = const Value.absent(),
                Value<int> activeCount = const Value.absent(),
                Value<int> waitlistCount = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MemberRosterHeadersCompanion(
                khatmaId: khatmaId,
                adminId: adminId,
                type: type,
                startDate: startDate,
                cyclesPassed: cyclesPassed,
                activeCount: activeCount,
                waitlistCount: waitlistCount,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String khatmaId,
                required String adminId,
                required KhatmaType type,
                required DateTime startDate,
                required int cyclesPassed,
                required int activeCount,
                required int waitlistCount,
                Value<int> rowid = const Value.absent(),
              }) => MemberRosterHeadersCompanion.insert(
                khatmaId: khatmaId,
                adminId: adminId,
                type: type,
                startDate: startDate,
                cyclesPassed: cyclesPassed,
                activeCount: activeCount,
                waitlistCount: waitlistCount,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MemberRosterHeadersTable, MemberRosterHeader>(
                    table,
                  ),
                  BaseReferences<
                    _$KhatmaDatabase,
                    $MemberRosterHeadersTable,
                    MemberRosterHeader
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MemberRosterHeadersTableProcessedTableManager =
    ProcessedTableManager<
      _$KhatmaDatabase,
      $MemberRosterHeadersTable,
      MemberRosterHeader,
      $$MemberRosterHeadersTableFilterComposer,
      $$MemberRosterHeadersTableOrderingComposer,
      $$MemberRosterHeadersTableAnnotationComposer,
      $$MemberRosterHeadersTableCreateCompanionBuilder,
      $$MemberRosterHeadersTableUpdateCompanionBuilder,
      (
        MemberRosterHeader,
        BaseReferences<
          _$KhatmaDatabase,
          $MemberRosterHeadersTable,
          MemberRosterHeader
        >,
      ),
      MemberRosterHeader,
      PrefetchHooks Function()
    >;
typedef $$MemberRosterEntriesTableCreateCompanionBuilder =
    MemberRosterEntriesCompanion Function({
      required String khatmaId,
      required String adminId,
      required String uid,
      required String displayName,
      required String role,
      required bool standby,
      Value<int?> slot,
      Value<DateTime?> joinedAt,
      required int completedReadings,
      Value<int> rowid,
    });
typedef $$MemberRosterEntriesTableUpdateCompanionBuilder =
    MemberRosterEntriesCompanion Function({
      Value<String> khatmaId,
      Value<String> adminId,
      Value<String> uid,
      Value<String> displayName,
      Value<String> role,
      Value<bool> standby,
      Value<int?> slot,
      Value<DateTime?> joinedAt,
      Value<int> completedReadings,
      Value<int> rowid,
    });

class $$MemberRosterEntriesTableFilterComposer
    extends Composer<_$KhatmaDatabase, $MemberRosterEntriesTable> {
  $$MemberRosterEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get khatmaId => $composableBuilder(
    column: $table.khatmaId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get adminId => $composableBuilder(
    column: $table.adminId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get standby => $composableBuilder(
    column: $table.standby,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get slot => $composableBuilder(
    column: $table.slot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get joinedAt => $composableBuilder(
    column: $table.joinedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get completedReadings => $composableBuilder(
    column: $table.completedReadings,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MemberRosterEntriesTableOrderingComposer
    extends Composer<_$KhatmaDatabase, $MemberRosterEntriesTable> {
  $$MemberRosterEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get khatmaId => $composableBuilder(
    column: $table.khatmaId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get adminId => $composableBuilder(
    column: $table.adminId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get standby => $composableBuilder(
    column: $table.standby,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get slot => $composableBuilder(
    column: $table.slot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get joinedAt => $composableBuilder(
    column: $table.joinedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get completedReadings => $composableBuilder(
    column: $table.completedReadings,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MemberRosterEntriesTableAnnotationComposer
    extends Composer<_$KhatmaDatabase, $MemberRosterEntriesTable> {
  $$MemberRosterEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get khatmaId =>
      $composableBuilder(column: $table.khatmaId, builder: (column) => column);

  GeneratedColumn<String> get adminId =>
      $composableBuilder(column: $table.adminId, builder: (column) => column);

  GeneratedColumn<String> get uid =>
      $composableBuilder(column: $table.uid, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<bool> get standby =>
      $composableBuilder(column: $table.standby, builder: (column) => column);

  GeneratedColumn<int> get slot =>
      $composableBuilder(column: $table.slot, builder: (column) => column);

  GeneratedColumn<DateTime> get joinedAt =>
      $composableBuilder(column: $table.joinedAt, builder: (column) => column);

  GeneratedColumn<int> get completedReadings => $composableBuilder(
    column: $table.completedReadings,
    builder: (column) => column,
  );
}

class $$MemberRosterEntriesTableTableManager
    extends
        RootTableManager<
          _$KhatmaDatabase,
          $MemberRosterEntriesTable,
          MemberRosterEntry,
          $$MemberRosterEntriesTableFilterComposer,
          $$MemberRosterEntriesTableOrderingComposer,
          $$MemberRosterEntriesTableAnnotationComposer,
          $$MemberRosterEntriesTableCreateCompanionBuilder,
          $$MemberRosterEntriesTableUpdateCompanionBuilder,
          (
            MemberRosterEntry,
            BaseReferences<
              _$KhatmaDatabase,
              $MemberRosterEntriesTable,
              MemberRosterEntry
            >,
          ),
          MemberRosterEntry,
          PrefetchHooks Function()
        > {
  $$MemberRosterEntriesTableTableManager(
    _$KhatmaDatabase db,
    $MemberRosterEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MemberRosterEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MemberRosterEntriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MemberRosterEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> khatmaId = const Value.absent(),
                Value<String> adminId = const Value.absent(),
                Value<String> uid = const Value.absent(),
                Value<String> displayName = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<bool> standby = const Value.absent(),
                Value<int?> slot = const Value.absent(),
                Value<DateTime?> joinedAt = const Value.absent(),
                Value<int> completedReadings = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MemberRosterEntriesCompanion(
                khatmaId: khatmaId,
                adminId: adminId,
                uid: uid,
                displayName: displayName,
                role: role,
                standby: standby,
                slot: slot,
                joinedAt: joinedAt,
                completedReadings: completedReadings,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String khatmaId,
                required String adminId,
                required String uid,
                required String displayName,
                required String role,
                required bool standby,
                Value<int?> slot = const Value.absent(),
                Value<DateTime?> joinedAt = const Value.absent(),
                required int completedReadings,
                Value<int> rowid = const Value.absent(),
              }) => MemberRosterEntriesCompanion.insert(
                khatmaId: khatmaId,
                adminId: adminId,
                uid: uid,
                displayName: displayName,
                role: role,
                standby: standby,
                slot: slot,
                joinedAt: joinedAt,
                completedReadings: completedReadings,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MemberRosterEntriesTable, MemberRosterEntry>(
                    table,
                  ),
                  BaseReferences<
                    _$KhatmaDatabase,
                    $MemberRosterEntriesTable,
                    MemberRosterEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MemberRosterEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$KhatmaDatabase,
      $MemberRosterEntriesTable,
      MemberRosterEntry,
      $$MemberRosterEntriesTableFilterComposer,
      $$MemberRosterEntriesTableOrderingComposer,
      $$MemberRosterEntriesTableAnnotationComposer,
      $$MemberRosterEntriesTableCreateCompanionBuilder,
      $$MemberRosterEntriesTableUpdateCompanionBuilder,
      (
        MemberRosterEntry,
        BaseReferences<
          _$KhatmaDatabase,
          $MemberRosterEntriesTable,
          MemberRosterEntry
        >,
      ),
      MemberRosterEntry,
      PrefetchHooks Function()
    >;
typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
    });

class $$AppSettingsTableFilterComposer
    extends Composer<_$KhatmaDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingsTableOrderingComposer
    extends Composer<_$KhatmaDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$KhatmaDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$KhatmaDatabase,
          $AppSettingsTable,
          AppSetting,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (
            AppSetting,
            BaseReferences<_$KhatmaDatabase, $AppSettingsTable, AppSetting>,
          ),
          AppSetting,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableManager(_$KhatmaDatabase db, $AppSettingsTable table)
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
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => AppSettingsCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                key: key,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppSettingsTable, AppSetting>(table),
                  BaseReferences<
                    _$KhatmaDatabase,
                    $AppSettingsTable,
                    AppSetting
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$KhatmaDatabase,
      $AppSettingsTable,
      AppSetting,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (
        AppSetting,
        BaseReferences<_$KhatmaDatabase, $AppSettingsTable, AppSetting>,
      ),
      AppSetting,
      PrefetchHooks Function()
    >;
typedef $$DuaAcknowledgementsTableCreateCompanionBuilder =
    DuaAcknowledgementsCompanion Function({
      required String uid,
      required String khatmaId,
      required int cycle,
      required DuaTrigger triggerType,
      Value<int> rowid,
    });
typedef $$DuaAcknowledgementsTableUpdateCompanionBuilder =
    DuaAcknowledgementsCompanion Function({
      Value<String> uid,
      Value<String> khatmaId,
      Value<int> cycle,
      Value<DuaTrigger> triggerType,
      Value<int> rowid,
    });

class $$DuaAcknowledgementsTableFilterComposer
    extends Composer<_$KhatmaDatabase, $DuaAcknowledgementsTable> {
  $$DuaAcknowledgementsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get khatmaId => $composableBuilder(
    column: $table.khatmaId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cycle => $composableBuilder(
    column: $table.cycle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DuaTrigger, DuaTrigger, String>
  get triggerType => $composableBuilder(
    column: $table.triggerType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );
}

class $$DuaAcknowledgementsTableOrderingComposer
    extends Composer<_$KhatmaDatabase, $DuaAcknowledgementsTable> {
  $$DuaAcknowledgementsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get khatmaId => $composableBuilder(
    column: $table.khatmaId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cycle => $composableBuilder(
    column: $table.cycle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get triggerType => $composableBuilder(
    column: $table.triggerType,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DuaAcknowledgementsTableAnnotationComposer
    extends Composer<_$KhatmaDatabase, $DuaAcknowledgementsTable> {
  $$DuaAcknowledgementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get uid =>
      $composableBuilder(column: $table.uid, builder: (column) => column);

  GeneratedColumn<String> get khatmaId =>
      $composableBuilder(column: $table.khatmaId, builder: (column) => column);

  GeneratedColumn<int> get cycle =>
      $composableBuilder(column: $table.cycle, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DuaTrigger, String> get triggerType =>
      $composableBuilder(
        column: $table.triggerType,
        builder: (column) => column,
      );
}

class $$DuaAcknowledgementsTableTableManager
    extends
        RootTableManager<
          _$KhatmaDatabase,
          $DuaAcknowledgementsTable,
          DuaAcknowledgement,
          $$DuaAcknowledgementsTableFilterComposer,
          $$DuaAcknowledgementsTableOrderingComposer,
          $$DuaAcknowledgementsTableAnnotationComposer,
          $$DuaAcknowledgementsTableCreateCompanionBuilder,
          $$DuaAcknowledgementsTableUpdateCompanionBuilder,
          (
            DuaAcknowledgement,
            BaseReferences<
              _$KhatmaDatabase,
              $DuaAcknowledgementsTable,
              DuaAcknowledgement
            >,
          ),
          DuaAcknowledgement,
          PrefetchHooks Function()
        > {
  $$DuaAcknowledgementsTableTableManager(
    _$KhatmaDatabase db,
    $DuaAcknowledgementsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DuaAcknowledgementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DuaAcknowledgementsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$DuaAcknowledgementsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> uid = const Value.absent(),
                Value<String> khatmaId = const Value.absent(),
                Value<int> cycle = const Value.absent(),
                Value<DuaTrigger> triggerType = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DuaAcknowledgementsCompanion(
                uid: uid,
                khatmaId: khatmaId,
                cycle: cycle,
                triggerType: triggerType,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String uid,
                required String khatmaId,
                required int cycle,
                required DuaTrigger triggerType,
                Value<int> rowid = const Value.absent(),
              }) => DuaAcknowledgementsCompanion.insert(
                uid: uid,
                khatmaId: khatmaId,
                cycle: cycle,
                triggerType: triggerType,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DuaAcknowledgementsTable, DuaAcknowledgement>(
                    table,
                  ),
                  BaseReferences<
                    _$KhatmaDatabase,
                    $DuaAcknowledgementsTable,
                    DuaAcknowledgement
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DuaAcknowledgementsTableProcessedTableManager =
    ProcessedTableManager<
      _$KhatmaDatabase,
      $DuaAcknowledgementsTable,
      DuaAcknowledgement,
      $$DuaAcknowledgementsTableFilterComposer,
      $$DuaAcknowledgementsTableOrderingComposer,
      $$DuaAcknowledgementsTableAnnotationComposer,
      $$DuaAcknowledgementsTableCreateCompanionBuilder,
      $$DuaAcknowledgementsTableUpdateCompanionBuilder,
      (
        DuaAcknowledgement,
        BaseReferences<
          _$KhatmaDatabase,
          $DuaAcknowledgementsTable,
          DuaAcknowledgement
        >,
      ),
      DuaAcknowledgement,
      PrefetchHooks Function()
    >;

class $KhatmaDatabaseManager {
  final _$KhatmaDatabase _db;
  $KhatmaDatabaseManager(this._db);
  $$KhatmasTableTableTableManager get khatmasTable =>
      $$KhatmasTableTableTableManager(_db, _db.khatmasTable);
  $$KhatmaSlotsTableTableManager get khatmaSlots =>
      $$KhatmaSlotsTableTableManager(_db, _db.khatmaSlots);
  $$KhatmaMembersTableTableManager get khatmaMembers =>
      $$KhatmaMembersTableTableManager(_db, _db.khatmaMembers);
  $$KhatmaProfilesTableTableManager get khatmaProfiles =>
      $$KhatmaProfilesTableTableManager(_db, _db.khatmaProfiles);
  $$HomeReadingsTableTableManager get homeReadings =>
      $$HomeReadingsTableTableManager(_db, _db.homeReadings);
  $$VacantAssignmentsTableTableManager get vacantAssignments =>
      $$VacantAssignmentsTableTableManager(_db, _db.vacantAssignments);
  $$WirdJournalsTableTableManager get wirdJournals =>
      $$WirdJournalsTableTableManager(_db, _db.wirdJournals);
  $$AccountProfilesTableTableManager get accountProfiles =>
      $$AccountProfilesTableTableManager(_db, _db.accountProfiles);
  $$StatsAssignmentsTableTableManager get statsAssignments =>
      $$StatsAssignmentsTableTableManager(_db, _db.statsAssignments);
  $$StatsReadingsTableTableManager get statsReadings =>
      $$StatsReadingsTableTableManager(_db, _db.statsReadings);
  $$StatsCoverageTableTableManager get statsCoverage =>
      $$StatsCoverageTableTableManager(_db, _db.statsCoverage);
  $$MemberRosterHeadersTableTableManager get memberRosterHeaders =>
      $$MemberRosterHeadersTableTableManager(_db, _db.memberRosterHeaders);
  $$MemberRosterEntriesTableTableManager get memberRosterEntries =>
      $$MemberRosterEntriesTableTableManager(_db, _db.memberRosterEntries);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
  $$DuaAcknowledgementsTableTableManager get duaAcknowledgements =>
      $$DuaAcknowledgementsTableTableManager(_db, _db.duaAcknowledgements);
}
