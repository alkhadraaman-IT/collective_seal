// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'prayer_database.dart';

// ignore_for_file: type=lint
class $PrayerPreferencesTable extends PrayerPreferences
    with TableInfo<$PrayerPreferencesTable, PrayerPreference> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PrayerPreferencesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isEnabledMeta = const VerificationMeta(
    'isEnabled',
  );
  @override
  late final GeneratedColumn<bool> isEnabled = GeneratedColumn<bool>(
    'is_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_enabled" IN (0, 1))',
    ),
  );
  static const VerificationMeta _minutesBeforeMeta = const VerificationMeta(
    'minutesBefore',
  );
  @override
  late final GeneratedColumn<int> minutesBefore = GeneratedColumn<int>(
    'minutes_before',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _locationLatMeta = const VerificationMeta(
    'locationLat',
  );
  @override
  late final GeneratedColumn<double> locationLat = GeneratedColumn<double>(
    'location_lat',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _locationLngMeta = const VerificationMeta(
    'locationLng',
  );
  @override
  late final GeneratedColumn<double> locationLng = GeneratedColumn<double>(
    'location_lng',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cityNameMeta = const VerificationMeta(
    'cityName',
  );
  @override
  late final GeneratedColumn<String> cityName = GeneratedColumn<String>(
    'city_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timezoneIdMeta = const VerificationMeta(
    'timezoneId',
  );
  @override
  late final GeneratedColumn<String> timezoneId = GeneratedColumn<String>(
    'timezone_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<PrayerCalculationMethod, String>
  calculationMethod =
      GeneratedColumn<String>(
        'calculation_method',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<PrayerCalculationMethod>(
        $PrayerPreferencesTable.$convertercalculationMethod,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    isEnabled,
    minutesBefore,
    locationLat,
    locationLng,
    cityName,
    timezoneId,
    calculationMethod,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'prayer_preferences';
  @override
  VerificationContext validateIntegrity(
    Insertable<PrayerPreference> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('is_enabled')) {
      context.handle(
        _isEnabledMeta,
        isEnabled.isAcceptableOrUnknown(data['is_enabled']!, _isEnabledMeta),
      );
    } else if (isInserting) {
      context.missing(_isEnabledMeta);
    }
    if (data.containsKey('minutes_before')) {
      context.handle(
        _minutesBeforeMeta,
        minutesBefore.isAcceptableOrUnknown(
          data['minutes_before']!,
          _minutesBeforeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_minutesBeforeMeta);
    }
    if (data.containsKey('location_lat')) {
      context.handle(
        _locationLatMeta,
        locationLat.isAcceptableOrUnknown(
          data['location_lat']!,
          _locationLatMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_locationLatMeta);
    }
    if (data.containsKey('location_lng')) {
      context.handle(
        _locationLngMeta,
        locationLng.isAcceptableOrUnknown(
          data['location_lng']!,
          _locationLngMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_locationLngMeta);
    }
    if (data.containsKey('city_name')) {
      context.handle(
        _cityNameMeta,
        cityName.isAcceptableOrUnknown(data['city_name']!, _cityNameMeta),
      );
    } else if (isInserting) {
      context.missing(_cityNameMeta);
    }
    if (data.containsKey('timezone_id')) {
      context.handle(
        _timezoneIdMeta,
        timezoneId.isAcceptableOrUnknown(data['timezone_id']!, _timezoneIdMeta),
      );
    } else if (isInserting) {
      context.missing(_timezoneIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PrayerPreference map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PrayerPreference(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      isEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_enabled'],
      )!,
      minutesBefore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}minutes_before'],
      )!,
      locationLat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}location_lat'],
      )!,
      locationLng: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}location_lng'],
      )!,
      cityName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}city_name'],
      )!,
      timezoneId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}timezone_id'],
      )!,
      calculationMethod: $PrayerPreferencesTable.$convertercalculationMethod
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.string,
              data['${effectivePrefix}calculation_method'],
            )!,
          ),
    );
  }

  @override
  $PrayerPreferencesTable createAlias(String alias) {
    return $PrayerPreferencesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<PrayerCalculationMethod, String, String>
  $convertercalculationMethod =
      const EnumNameConverter<PrayerCalculationMethod>(
        PrayerCalculationMethod.values,
      );
}

class PrayerPreference extends DataClass
    implements Insertable<PrayerPreference> {
  final int id;
  final bool isEnabled;
  final int minutesBefore;
  final double locationLat;
  final double locationLng;
  final String cityName;
  final String timezoneId;
  final PrayerCalculationMethod calculationMethod;
  const PrayerPreference({
    required this.id,
    required this.isEnabled,
    required this.minutesBefore,
    required this.locationLat,
    required this.locationLng,
    required this.cityName,
    required this.timezoneId,
    required this.calculationMethod,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['is_enabled'] = Variable<bool>(isEnabled);
    map['minutes_before'] = Variable<int>(minutesBefore);
    map['location_lat'] = Variable<double>(locationLat);
    map['location_lng'] = Variable<double>(locationLng);
    map['city_name'] = Variable<String>(cityName);
    map['timezone_id'] = Variable<String>(timezoneId);
    {
      map['calculation_method'] = Variable<String>(
        $PrayerPreferencesTable.$convertercalculationMethod.toSql(
          calculationMethod,
        ),
      );
    }
    return map;
  }

  PrayerPreferencesCompanion toCompanion(bool nullToAbsent) {
    return PrayerPreferencesCompanion(
      id: Value(id),
      isEnabled: Value(isEnabled),
      minutesBefore: Value(minutesBefore),
      locationLat: Value(locationLat),
      locationLng: Value(locationLng),
      cityName: Value(cityName),
      timezoneId: Value(timezoneId),
      calculationMethod: Value(calculationMethod),
    );
  }

  factory PrayerPreference.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PrayerPreference(
      id: serializer.fromJson<int>(json['id']),
      isEnabled: serializer.fromJson<bool>(json['isEnabled']),
      minutesBefore: serializer.fromJson<int>(json['minutesBefore']),
      locationLat: serializer.fromJson<double>(json['locationLat']),
      locationLng: serializer.fromJson<double>(json['locationLng']),
      cityName: serializer.fromJson<String>(json['cityName']),
      timezoneId: serializer.fromJson<String>(json['timezoneId']),
      calculationMethod: $PrayerPreferencesTable.$convertercalculationMethod
          .fromJson(serializer.fromJson<String>(json['calculationMethod'])),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'isEnabled': serializer.toJson<bool>(isEnabled),
      'minutesBefore': serializer.toJson<int>(minutesBefore),
      'locationLat': serializer.toJson<double>(locationLat),
      'locationLng': serializer.toJson<double>(locationLng),
      'cityName': serializer.toJson<String>(cityName),
      'timezoneId': serializer.toJson<String>(timezoneId),
      'calculationMethod': serializer.toJson<String>(
        $PrayerPreferencesTable.$convertercalculationMethod.toJson(
          calculationMethod,
        ),
      ),
    };
  }

  PrayerPreference copyWith({
    int? id,
    bool? isEnabled,
    int? minutesBefore,
    double? locationLat,
    double? locationLng,
    String? cityName,
    String? timezoneId,
    PrayerCalculationMethod? calculationMethod,
  }) => PrayerPreference(
    id: id ?? this.id,
    isEnabled: isEnabled ?? this.isEnabled,
    minutesBefore: minutesBefore ?? this.minutesBefore,
    locationLat: locationLat ?? this.locationLat,
    locationLng: locationLng ?? this.locationLng,
    cityName: cityName ?? this.cityName,
    timezoneId: timezoneId ?? this.timezoneId,
    calculationMethod: calculationMethod ?? this.calculationMethod,
  );
  PrayerPreference copyWithCompanion(PrayerPreferencesCompanion data) {
    return PrayerPreference(
      id: data.id.present ? data.id.value : this.id,
      isEnabled: data.isEnabled.present ? data.isEnabled.value : this.isEnabled,
      minutesBefore: data.minutesBefore.present
          ? data.minutesBefore.value
          : this.minutesBefore,
      locationLat: data.locationLat.present
          ? data.locationLat.value
          : this.locationLat,
      locationLng: data.locationLng.present
          ? data.locationLng.value
          : this.locationLng,
      cityName: data.cityName.present ? data.cityName.value : this.cityName,
      timezoneId: data.timezoneId.present
          ? data.timezoneId.value
          : this.timezoneId,
      calculationMethod: data.calculationMethod.present
          ? data.calculationMethod.value
          : this.calculationMethod,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PrayerPreference(')
          ..write('id: $id, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('minutesBefore: $minutesBefore, ')
          ..write('locationLat: $locationLat, ')
          ..write('locationLng: $locationLng, ')
          ..write('cityName: $cityName, ')
          ..write('timezoneId: $timezoneId, ')
          ..write('calculationMethod: $calculationMethod')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    isEnabled,
    minutesBefore,
    locationLat,
    locationLng,
    cityName,
    timezoneId,
    calculationMethod,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PrayerPreference &&
          other.id == this.id &&
          other.isEnabled == this.isEnabled &&
          other.minutesBefore == this.minutesBefore &&
          other.locationLat == this.locationLat &&
          other.locationLng == this.locationLng &&
          other.cityName == this.cityName &&
          other.timezoneId == this.timezoneId &&
          other.calculationMethod == this.calculationMethod);
}

class PrayerPreferencesCompanion extends UpdateCompanion<PrayerPreference> {
  final Value<int> id;
  final Value<bool> isEnabled;
  final Value<int> minutesBefore;
  final Value<double> locationLat;
  final Value<double> locationLng;
  final Value<String> cityName;
  final Value<String> timezoneId;
  final Value<PrayerCalculationMethod> calculationMethod;
  const PrayerPreferencesCompanion({
    this.id = const Value.absent(),
    this.isEnabled = const Value.absent(),
    this.minutesBefore = const Value.absent(),
    this.locationLat = const Value.absent(),
    this.locationLng = const Value.absent(),
    this.cityName = const Value.absent(),
    this.timezoneId = const Value.absent(),
    this.calculationMethod = const Value.absent(),
  });
  PrayerPreferencesCompanion.insert({
    this.id = const Value.absent(),
    required bool isEnabled,
    required int minutesBefore,
    required double locationLat,
    required double locationLng,
    required String cityName,
    required String timezoneId,
    required PrayerCalculationMethod calculationMethod,
  }) : isEnabled = Value(isEnabled),
       minutesBefore = Value(minutesBefore),
       locationLat = Value(locationLat),
       locationLng = Value(locationLng),
       cityName = Value(cityName),
       timezoneId = Value(timezoneId),
       calculationMethod = Value(calculationMethod);
  static Insertable<PrayerPreference> custom({
    Expression<int>? id,
    Expression<bool>? isEnabled,
    Expression<int>? minutesBefore,
    Expression<double>? locationLat,
    Expression<double>? locationLng,
    Expression<String>? cityName,
    Expression<String>? timezoneId,
    Expression<String>? calculationMethod,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (isEnabled != null) 'is_enabled': isEnabled,
      if (minutesBefore != null) 'minutes_before': minutesBefore,
      if (locationLat != null) 'location_lat': locationLat,
      if (locationLng != null) 'location_lng': locationLng,
      if (cityName != null) 'city_name': cityName,
      if (timezoneId != null) 'timezone_id': timezoneId,
      if (calculationMethod != null) 'calculation_method': calculationMethod,
    });
  }

  PrayerPreferencesCompanion copyWith({
    Value<int>? id,
    Value<bool>? isEnabled,
    Value<int>? minutesBefore,
    Value<double>? locationLat,
    Value<double>? locationLng,
    Value<String>? cityName,
    Value<String>? timezoneId,
    Value<PrayerCalculationMethod>? calculationMethod,
  }) {
    return PrayerPreferencesCompanion(
      id: id ?? this.id,
      isEnabled: isEnabled ?? this.isEnabled,
      minutesBefore: minutesBefore ?? this.minutesBefore,
      locationLat: locationLat ?? this.locationLat,
      locationLng: locationLng ?? this.locationLng,
      cityName: cityName ?? this.cityName,
      timezoneId: timezoneId ?? this.timezoneId,
      calculationMethod: calculationMethod ?? this.calculationMethod,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (isEnabled.present) {
      map['is_enabled'] = Variable<bool>(isEnabled.value);
    }
    if (minutesBefore.present) {
      map['minutes_before'] = Variable<int>(minutesBefore.value);
    }
    if (locationLat.present) {
      map['location_lat'] = Variable<double>(locationLat.value);
    }
    if (locationLng.present) {
      map['location_lng'] = Variable<double>(locationLng.value);
    }
    if (cityName.present) {
      map['city_name'] = Variable<String>(cityName.value);
    }
    if (timezoneId.present) {
      map['timezone_id'] = Variable<String>(timezoneId.value);
    }
    if (calculationMethod.present) {
      map['calculation_method'] = Variable<String>(
        $PrayerPreferencesTable.$convertercalculationMethod.toSql(
          calculationMethod.value,
        ),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PrayerPreferencesCompanion(')
          ..write('id: $id, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('minutesBefore: $minutesBefore, ')
          ..write('locationLat: $locationLat, ')
          ..write('locationLng: $locationLng, ')
          ..write('cityName: $cityName, ')
          ..write('timezoneId: $timezoneId, ')
          ..write('calculationMethod: $calculationMethod')
          ..write(')'))
        .toString();
  }
}

abstract class _$PrayerDatabase extends GeneratedDatabase {
  _$PrayerDatabase(QueryExecutor e) : super(e);
  $PrayerDatabaseManager get managers => $PrayerDatabaseManager(this);
  late final $PrayerPreferencesTable prayerPreferences =
      $PrayerPreferencesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [prayerPreferences];
}

typedef $$PrayerPreferencesTableCreateCompanionBuilder =
    PrayerPreferencesCompanion Function({
      Value<int> id,
      required bool isEnabled,
      required int minutesBefore,
      required double locationLat,
      required double locationLng,
      required String cityName,
      required String timezoneId,
      required PrayerCalculationMethod calculationMethod,
    });
typedef $$PrayerPreferencesTableUpdateCompanionBuilder =
    PrayerPreferencesCompanion Function({
      Value<int> id,
      Value<bool> isEnabled,
      Value<int> minutesBefore,
      Value<double> locationLat,
      Value<double> locationLng,
      Value<String> cityName,
      Value<String> timezoneId,
      Value<PrayerCalculationMethod> calculationMethod,
    });

class $$PrayerPreferencesTableFilterComposer
    extends Composer<_$PrayerDatabase, $PrayerPreferencesTable> {
  $$PrayerPreferencesTableFilterComposer({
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

  ColumnFilters<bool> get isEnabled => $composableBuilder(
    column: $table.isEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minutesBefore => $composableBuilder(
    column: $table.minutesBefore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get locationLat => $composableBuilder(
    column: $table.locationLat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get locationLng => $composableBuilder(
    column: $table.locationLng,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cityName => $composableBuilder(
    column: $table.cityName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get timezoneId => $composableBuilder(
    column: $table.timezoneId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<
    PrayerCalculationMethod,
    PrayerCalculationMethod,
    String
  >
  get calculationMethod => $composableBuilder(
    column: $table.calculationMethod,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );
}

class $$PrayerPreferencesTableOrderingComposer
    extends Composer<_$PrayerDatabase, $PrayerPreferencesTable> {
  $$PrayerPreferencesTableOrderingComposer({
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

  ColumnOrderings<bool> get isEnabled => $composableBuilder(
    column: $table.isEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minutesBefore => $composableBuilder(
    column: $table.minutesBefore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get locationLat => $composableBuilder(
    column: $table.locationLat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get locationLng => $composableBuilder(
    column: $table.locationLng,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cityName => $composableBuilder(
    column: $table.cityName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timezoneId => $composableBuilder(
    column: $table.timezoneId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get calculationMethod => $composableBuilder(
    column: $table.calculationMethod,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PrayerPreferencesTableAnnotationComposer
    extends Composer<_$PrayerDatabase, $PrayerPreferencesTable> {
  $$PrayerPreferencesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get isEnabled =>
      $composableBuilder(column: $table.isEnabled, builder: (column) => column);

  GeneratedColumn<int> get minutesBefore => $composableBuilder(
    column: $table.minutesBefore,
    builder: (column) => column,
  );

  GeneratedColumn<double> get locationLat => $composableBuilder(
    column: $table.locationLat,
    builder: (column) => column,
  );

  GeneratedColumn<double> get locationLng => $composableBuilder(
    column: $table.locationLng,
    builder: (column) => column,
  );

  GeneratedColumn<String> get cityName =>
      $composableBuilder(column: $table.cityName, builder: (column) => column);

  GeneratedColumn<String> get timezoneId => $composableBuilder(
    column: $table.timezoneId,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<PrayerCalculationMethod, String>
  get calculationMethod => $composableBuilder(
    column: $table.calculationMethod,
    builder: (column) => column,
  );
}

class $$PrayerPreferencesTableTableManager
    extends
        RootTableManager<
          _$PrayerDatabase,
          $PrayerPreferencesTable,
          PrayerPreference,
          $$PrayerPreferencesTableFilterComposer,
          $$PrayerPreferencesTableOrderingComposer,
          $$PrayerPreferencesTableAnnotationComposer,
          $$PrayerPreferencesTableCreateCompanionBuilder,
          $$PrayerPreferencesTableUpdateCompanionBuilder,
          (
            PrayerPreference,
            BaseReferences<
              _$PrayerDatabase,
              $PrayerPreferencesTable,
              PrayerPreference
            >,
          ),
          PrayerPreference,
          PrefetchHooks Function()
        > {
  $$PrayerPreferencesTableTableManager(
    _$PrayerDatabase db,
    $PrayerPreferencesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PrayerPreferencesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PrayerPreferencesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PrayerPreferencesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> isEnabled = const Value.absent(),
                Value<int> minutesBefore = const Value.absent(),
                Value<double> locationLat = const Value.absent(),
                Value<double> locationLng = const Value.absent(),
                Value<String> cityName = const Value.absent(),
                Value<String> timezoneId = const Value.absent(),
                Value<PrayerCalculationMethod> calculationMethod =
                    const Value.absent(),
              }) => PrayerPreferencesCompanion(
                id: id,
                isEnabled: isEnabled,
                minutesBefore: minutesBefore,
                locationLat: locationLat,
                locationLng: locationLng,
                cityName: cityName,
                timezoneId: timezoneId,
                calculationMethod: calculationMethod,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required bool isEnabled,
                required int minutesBefore,
                required double locationLat,
                required double locationLng,
                required String cityName,
                required String timezoneId,
                required PrayerCalculationMethod calculationMethod,
              }) => PrayerPreferencesCompanion.insert(
                id: id,
                isEnabled: isEnabled,
                minutesBefore: minutesBefore,
                locationLat: locationLat,
                locationLng: locationLng,
                cityName: cityName,
                timezoneId: timezoneId,
                calculationMethod: calculationMethod,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PrayerPreferencesTable, PrayerPreference>(table),
                  BaseReferences<
                    _$PrayerDatabase,
                    $PrayerPreferencesTable,
                    PrayerPreference
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PrayerPreferencesTableProcessedTableManager =
    ProcessedTableManager<
      _$PrayerDatabase,
      $PrayerPreferencesTable,
      PrayerPreference,
      $$PrayerPreferencesTableFilterComposer,
      $$PrayerPreferencesTableOrderingComposer,
      $$PrayerPreferencesTableAnnotationComposer,
      $$PrayerPreferencesTableCreateCompanionBuilder,
      $$PrayerPreferencesTableUpdateCompanionBuilder,
      (
        PrayerPreference,
        BaseReferences<
          _$PrayerDatabase,
          $PrayerPreferencesTable,
          PrayerPreference
        >,
      ),
      PrayerPreference,
      PrefetchHooks Function()
    >;

class $PrayerDatabaseManager {
  final _$PrayerDatabase _db;
  $PrayerDatabaseManager(this._db);
  $$PrayerPreferencesTableTableManager get prayerPreferences =>
      $$PrayerPreferencesTableTableManager(_db, _db.prayerPreferences);
}
