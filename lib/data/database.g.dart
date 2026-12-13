// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $TriggerRowsTable extends TriggerRows
    with TableInfo<$TriggerRowsTable, TriggerRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TriggerRowsTable(this.attachedDatabase, [this._alias]);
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
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 40,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _placeNameMeta = const VerificationMeta(
    'placeName',
  );
  @override
  late final GeneratedColumn<String> placeName = GeneratedColumn<String>(
    'place_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _latMeta = const VerificationMeta('lat');
  @override
  late final GeneratedColumn<double> lat = GeneratedColumn<double>(
    'lat',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lngMeta = const VerificationMeta('lng');
  @override
  late final GeneratedColumn<double> lng = GeneratedColumn<double>(
    'lng',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _placeSourceMeta = const VerificationMeta(
    'placeSource',
  );
  @override
  late final GeneratedColumn<String> placeSource = GeneratedColumn<String>(
    'place_source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('krl'),
  );
  static const VerificationMeta _placeSourceUrlMeta = const VerificationMeta(
    'placeSourceUrl',
  );
  @override
  late final GeneratedColumn<String> placeSourceUrl = GeneratedColumn<String>(
    'place_source_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _radiusMMeta = const VerificationMeta(
    'radiusM',
  );
  @override
  late final GeneratedColumn<int> radiusM = GeneratedColumn<int>(
    'radius_m',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1000),
  );
  static const VerificationMeta _modeMeta = const VerificationMeta('mode');
  @override
  late final GeneratedColumn<String> mode = GeneratedColumn<String>(
    'mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('enter'),
  );
  static const VerificationMeta _warnRadiusMMeta = const VerificationMeta(
    'warnRadiusM',
  );
  @override
  late final GeneratedColumn<int> warnRadiusM = GeneratedColumn<int>(
    'warn_radius_m',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _daysMaskMeta = const VerificationMeta(
    'daysMask',
  );
  @override
  late final GeneratedColumn<int> daysMask = GeneratedColumn<int>(
    'days_mask',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(127),
  );
  static const VerificationMeta _timeStartMinMeta = const VerificationMeta(
    'timeStartMin',
  );
  @override
  late final GeneratedColumn<int> timeStartMin = GeneratedColumn<int>(
    'time_start_min',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _timeEndMinMeta = const VerificationMeta(
    'timeEndMin',
  );
  @override
  late final GeneratedColumn<int> timeEndMin = GeneratedColumn<int>(
    'time_end_min',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _repeatModeMeta = const VerificationMeta(
    'repeatMode',
  );
  @override
  late final GeneratedColumn<String> repeatMode = GeneratedColumn<String>(
    'repeat_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('once'),
  );
  static const VerificationMeta _cooldownMinMeta = const VerificationMeta(
    'cooldownMin',
  );
  @override
  late final GeneratedColumn<int> cooldownMin = GeneratedColumn<int>(
    'cooldown_min',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1440),
  );
  static const VerificationMeta _soundIdMeta = const VerificationMeta(
    'soundId',
  );
  @override
  late final GeneratedColumn<String> soundId = GeneratedColumn<String>(
    'sound_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('builtin:pagi'),
  );
  static const VerificationMeta _vibrateMeta = const VerificationMeta(
    'vibrate',
  );
  @override
  late final GeneratedColumn<bool> vibrate = GeneratedColumn<bool>(
    'vibrate',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("vibrate" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _snoozeMinMeta = const VerificationMeta(
    'snoozeMin',
  );
  @override
  late final GeneratedColumn<int> snoozeMin = GeneratedColumn<int>(
    'snooze_min',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(3),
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
  static const VerificationMeta _lastFiredAtMeta = const VerificationMeta(
    'lastFiredAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastFiredAt = GeneratedColumn<DateTime>(
    'last_fired_at',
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
    requiredDuringInsert: true,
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    placeName,
    lat,
    lng,
    placeSource,
    placeSourceUrl,
    radiusM,
    mode,
    warnRadiusM,
    daysMask,
    timeStartMin,
    timeEndMin,
    repeatMode,
    cooldownMin,
    soundId,
    vibrate,
    snoozeMin,
    enabled,
    lastFiredAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'triggers';
  @override
  VerificationContext validateIntegrity(
    Insertable<TriggerRow> instance, {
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
    if (data.containsKey('place_name')) {
      context.handle(
        _placeNameMeta,
        placeName.isAcceptableOrUnknown(data['place_name']!, _placeNameMeta),
      );
    } else if (isInserting) {
      context.missing(_placeNameMeta);
    }
    if (data.containsKey('lat')) {
      context.handle(
        _latMeta,
        lat.isAcceptableOrUnknown(data['lat']!, _latMeta),
      );
    } else if (isInserting) {
      context.missing(_latMeta);
    }
    if (data.containsKey('lng')) {
      context.handle(
        _lngMeta,
        lng.isAcceptableOrUnknown(data['lng']!, _lngMeta),
      );
    } else if (isInserting) {
      context.missing(_lngMeta);
    }
    if (data.containsKey('place_source')) {
      context.handle(
        _placeSourceMeta,
        placeSource.isAcceptableOrUnknown(
          data['place_source']!,
          _placeSourceMeta,
        ),
      );
    }
    if (data.containsKey('place_source_url')) {
      context.handle(
        _placeSourceUrlMeta,
        placeSourceUrl.isAcceptableOrUnknown(
          data['place_source_url']!,
          _placeSourceUrlMeta,
        ),
      );
    }
    if (data.containsKey('radius_m')) {
      context.handle(
        _radiusMMeta,
        radiusM.isAcceptableOrUnknown(data['radius_m']!, _radiusMMeta),
      );
    }
    if (data.containsKey('mode')) {
      context.handle(
        _modeMeta,
        mode.isAcceptableOrUnknown(data['mode']!, _modeMeta),
      );
    }
    if (data.containsKey('warn_radius_m')) {
      context.handle(
        _warnRadiusMMeta,
        warnRadiusM.isAcceptableOrUnknown(
          data['warn_radius_m']!,
          _warnRadiusMMeta,
        ),
      );
    }
    if (data.containsKey('days_mask')) {
      context.handle(
        _daysMaskMeta,
        daysMask.isAcceptableOrUnknown(data['days_mask']!, _daysMaskMeta),
      );
    }
    if (data.containsKey('time_start_min')) {
      context.handle(
        _timeStartMinMeta,
        timeStartMin.isAcceptableOrUnknown(
          data['time_start_min']!,
          _timeStartMinMeta,
        ),
      );
    }
    if (data.containsKey('time_end_min')) {
      context.handle(
        _timeEndMinMeta,
        timeEndMin.isAcceptableOrUnknown(
          data['time_end_min']!,
          _timeEndMinMeta,
        ),
      );
    }
    if (data.containsKey('repeat_mode')) {
      context.handle(
        _repeatModeMeta,
        repeatMode.isAcceptableOrUnknown(data['repeat_mode']!, _repeatModeMeta),
      );
    }
    if (data.containsKey('cooldown_min')) {
      context.handle(
        _cooldownMinMeta,
        cooldownMin.isAcceptableOrUnknown(
          data['cooldown_min']!,
          _cooldownMinMeta,
        ),
      );
    }
    if (data.containsKey('sound_id')) {
      context.handle(
        _soundIdMeta,
        soundId.isAcceptableOrUnknown(data['sound_id']!, _soundIdMeta),
      );
    }
    if (data.containsKey('vibrate')) {
      context.handle(
        _vibrateMeta,
        vibrate.isAcceptableOrUnknown(data['vibrate']!, _vibrateMeta),
      );
    }
    if (data.containsKey('snooze_min')) {
      context.handle(
        _snoozeMinMeta,
        snoozeMin.isAcceptableOrUnknown(data['snooze_min']!, _snoozeMinMeta),
      );
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    }
    if (data.containsKey('last_fired_at')) {
      context.handle(
        _lastFiredAtMeta,
        lastFiredAt.isAcceptableOrUnknown(
          data['last_fired_at']!,
          _lastFiredAtMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TriggerRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TriggerRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      placeName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}place_name'],
      )!,
      lat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lat'],
      )!,
      lng: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lng'],
      )!,
      placeSource: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}place_source'],
      )!,
      placeSourceUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}place_source_url'],
      ),
      radiusM: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}radius_m'],
      )!,
      mode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mode'],
      )!,
      warnRadiusM: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}warn_radius_m'],
      ),
      daysMask: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}days_mask'],
      )!,
      timeStartMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}time_start_min'],
      ),
      timeEndMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}time_end_min'],
      ),
      repeatMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}repeat_mode'],
      )!,
      cooldownMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cooldown_min'],
      )!,
      soundId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sound_id'],
      )!,
      vibrate: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}vibrate'],
      )!,
      snoozeMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}snooze_min'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
      lastFiredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_fired_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $TriggerRowsTable createAlias(String alias) {
    return $TriggerRowsTable(attachedDatabase, alias);
  }
}

class TriggerRow extends DataClass implements Insertable<TriggerRow> {
  final String id;
  final String name;
  final String placeName;
  final double lat;
  final double lng;

  /// krl, search, map, link
  final String placeSource;
  final String? placeSourceUrl;
  final int radiusM;
  final String mode;
  final int? warnRadiusM;
  final int daysMask;
  final int? timeStartMin;
  final int? timeEndMin;
  final String repeatMode;
  final int cooldownMin;
  final String soundId;
  final bool vibrate;
  final int snoozeMin;
  final bool enabled;
  final DateTime? lastFiredAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  const TriggerRow({
    required this.id,
    required this.name,
    required this.placeName,
    required this.lat,
    required this.lng,
    required this.placeSource,
    this.placeSourceUrl,
    required this.radiusM,
    required this.mode,
    this.warnRadiusM,
    required this.daysMask,
    this.timeStartMin,
    this.timeEndMin,
    required this.repeatMode,
    required this.cooldownMin,
    required this.soundId,
    required this.vibrate,
    required this.snoozeMin,
    required this.enabled,
    this.lastFiredAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['place_name'] = Variable<String>(placeName);
    map['lat'] = Variable<double>(lat);
    map['lng'] = Variable<double>(lng);
    map['place_source'] = Variable<String>(placeSource);
    if (!nullToAbsent || placeSourceUrl != null) {
      map['place_source_url'] = Variable<String>(placeSourceUrl);
    }
    map['radius_m'] = Variable<int>(radiusM);
    map['mode'] = Variable<String>(mode);
    if (!nullToAbsent || warnRadiusM != null) {
      map['warn_radius_m'] = Variable<int>(warnRadiusM);
    }
    map['days_mask'] = Variable<int>(daysMask);
    if (!nullToAbsent || timeStartMin != null) {
      map['time_start_min'] = Variable<int>(timeStartMin);
    }
    if (!nullToAbsent || timeEndMin != null) {
      map['time_end_min'] = Variable<int>(timeEndMin);
    }
    map['repeat_mode'] = Variable<String>(repeatMode);
    map['cooldown_min'] = Variable<int>(cooldownMin);
    map['sound_id'] = Variable<String>(soundId);
    map['vibrate'] = Variable<bool>(vibrate);
    map['snooze_min'] = Variable<int>(snoozeMin);
    map['enabled'] = Variable<bool>(enabled);
    if (!nullToAbsent || lastFiredAt != null) {
      map['last_fired_at'] = Variable<DateTime>(lastFiredAt);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  TriggerRowsCompanion toCompanion(bool nullToAbsent) {
    return TriggerRowsCompanion(
      id: Value(id),
      name: Value(name),
      placeName: Value(placeName),
      lat: Value(lat),
      lng: Value(lng),
      placeSource: Value(placeSource),
      placeSourceUrl: placeSourceUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(placeSourceUrl),
      radiusM: Value(radiusM),
      mode: Value(mode),
      warnRadiusM: warnRadiusM == null && nullToAbsent
          ? const Value.absent()
          : Value(warnRadiusM),
      daysMask: Value(daysMask),
      timeStartMin: timeStartMin == null && nullToAbsent
          ? const Value.absent()
          : Value(timeStartMin),
      timeEndMin: timeEndMin == null && nullToAbsent
          ? const Value.absent()
          : Value(timeEndMin),
      repeatMode: Value(repeatMode),
      cooldownMin: Value(cooldownMin),
      soundId: Value(soundId),
      vibrate: Value(vibrate),
      snoozeMin: Value(snoozeMin),
      enabled: Value(enabled),
      lastFiredAt: lastFiredAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastFiredAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory TriggerRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TriggerRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      placeName: serializer.fromJson<String>(json['placeName']),
      lat: serializer.fromJson<double>(json['lat']),
      lng: serializer.fromJson<double>(json['lng']),
      placeSource: serializer.fromJson<String>(json['placeSource']),
      placeSourceUrl: serializer.fromJson<String?>(json['placeSourceUrl']),
      radiusM: serializer.fromJson<int>(json['radiusM']),
      mode: serializer.fromJson<String>(json['mode']),
      warnRadiusM: serializer.fromJson<int?>(json['warnRadiusM']),
      daysMask: serializer.fromJson<int>(json['daysMask']),
      timeStartMin: serializer.fromJson<int?>(json['timeStartMin']),
      timeEndMin: serializer.fromJson<int?>(json['timeEndMin']),
      repeatMode: serializer.fromJson<String>(json['repeatMode']),
      cooldownMin: serializer.fromJson<int>(json['cooldownMin']),
      soundId: serializer.fromJson<String>(json['soundId']),
      vibrate: serializer.fromJson<bool>(json['vibrate']),
      snoozeMin: serializer.fromJson<int>(json['snoozeMin']),
      enabled: serializer.fromJson<bool>(json['enabled']),
      lastFiredAt: serializer.fromJson<DateTime?>(json['lastFiredAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'placeName': serializer.toJson<String>(placeName),
      'lat': serializer.toJson<double>(lat),
      'lng': serializer.toJson<double>(lng),
      'placeSource': serializer.toJson<String>(placeSource),
      'placeSourceUrl': serializer.toJson<String?>(placeSourceUrl),
      'radiusM': serializer.toJson<int>(radiusM),
      'mode': serializer.toJson<String>(mode),
      'warnRadiusM': serializer.toJson<int?>(warnRadiusM),
      'daysMask': serializer.toJson<int>(daysMask),
      'timeStartMin': serializer.toJson<int?>(timeStartMin),
      'timeEndMin': serializer.toJson<int?>(timeEndMin),
      'repeatMode': serializer.toJson<String>(repeatMode),
      'cooldownMin': serializer.toJson<int>(cooldownMin),
      'soundId': serializer.toJson<String>(soundId),
      'vibrate': serializer.toJson<bool>(vibrate),
      'snoozeMin': serializer.toJson<int>(snoozeMin),
      'enabled': serializer.toJson<bool>(enabled),
      'lastFiredAt': serializer.toJson<DateTime?>(lastFiredAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  TriggerRow copyWith({
    String? id,
    String? name,
    String? placeName,
    double? lat,
    double? lng,
    String? placeSource,
    Value<String?> placeSourceUrl = const Value.absent(),
    int? radiusM,
    String? mode,
    Value<int?> warnRadiusM = const Value.absent(),
    int? daysMask,
    Value<int?> timeStartMin = const Value.absent(),
    Value<int?> timeEndMin = const Value.absent(),
    String? repeatMode,
    int? cooldownMin,
    String? soundId,
    bool? vibrate,
    int? snoozeMin,
    bool? enabled,
    Value<DateTime?> lastFiredAt = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => TriggerRow(
    id: id ?? this.id,
    name: name ?? this.name,
    placeName: placeName ?? this.placeName,
    lat: lat ?? this.lat,
    lng: lng ?? this.lng,
    placeSource: placeSource ?? this.placeSource,
    placeSourceUrl: placeSourceUrl.present
        ? placeSourceUrl.value
        : this.placeSourceUrl,
    radiusM: radiusM ?? this.radiusM,
    mode: mode ?? this.mode,
    warnRadiusM: warnRadiusM.present ? warnRadiusM.value : this.warnRadiusM,
    daysMask: daysMask ?? this.daysMask,
    timeStartMin: timeStartMin.present ? timeStartMin.value : this.timeStartMin,
    timeEndMin: timeEndMin.present ? timeEndMin.value : this.timeEndMin,
    repeatMode: repeatMode ?? this.repeatMode,
    cooldownMin: cooldownMin ?? this.cooldownMin,
    soundId: soundId ?? this.soundId,
    vibrate: vibrate ?? this.vibrate,
    snoozeMin: snoozeMin ?? this.snoozeMin,
    enabled: enabled ?? this.enabled,
    lastFiredAt: lastFiredAt.present ? lastFiredAt.value : this.lastFiredAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  TriggerRow copyWithCompanion(TriggerRowsCompanion data) {
    return TriggerRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      placeName: data.placeName.present ? data.placeName.value : this.placeName,
      lat: data.lat.present ? data.lat.value : this.lat,
      lng: data.lng.present ? data.lng.value : this.lng,
      placeSource: data.placeSource.present
          ? data.placeSource.value
          : this.placeSource,
      placeSourceUrl: data.placeSourceUrl.present
          ? data.placeSourceUrl.value
          : this.placeSourceUrl,
      radiusM: data.radiusM.present ? data.radiusM.value : this.radiusM,
      mode: data.mode.present ? data.mode.value : this.mode,
      warnRadiusM: data.warnRadiusM.present
          ? data.warnRadiusM.value
          : this.warnRadiusM,
      daysMask: data.daysMask.present ? data.daysMask.value : this.daysMask,
      timeStartMin: data.timeStartMin.present
          ? data.timeStartMin.value
          : this.timeStartMin,
      timeEndMin: data.timeEndMin.present
          ? data.timeEndMin.value
          : this.timeEndMin,
      repeatMode: data.repeatMode.present
          ? data.repeatMode.value
          : this.repeatMode,
      cooldownMin: data.cooldownMin.present
          ? data.cooldownMin.value
          : this.cooldownMin,
      soundId: data.soundId.present ? data.soundId.value : this.soundId,
      vibrate: data.vibrate.present ? data.vibrate.value : this.vibrate,
      snoozeMin: data.snoozeMin.present ? data.snoozeMin.value : this.snoozeMin,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      lastFiredAt: data.lastFiredAt.present
          ? data.lastFiredAt.value
          : this.lastFiredAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TriggerRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('placeName: $placeName, ')
          ..write('lat: $lat, ')
          ..write('lng: $lng, ')
          ..write('placeSource: $placeSource, ')
          ..write('placeSourceUrl: $placeSourceUrl, ')
          ..write('radiusM: $radiusM, ')
          ..write('mode: $mode, ')
          ..write('warnRadiusM: $warnRadiusM, ')
          ..write('daysMask: $daysMask, ')
          ..write('timeStartMin: $timeStartMin, ')
          ..write('timeEndMin: $timeEndMin, ')
          ..write('repeatMode: $repeatMode, ')
          ..write('cooldownMin: $cooldownMin, ')
          ..write('soundId: $soundId, ')
          ..write('vibrate: $vibrate, ')
          ..write('snoozeMin: $snoozeMin, ')
          ..write('enabled: $enabled, ')
          ..write('lastFiredAt: $lastFiredAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    name,
    placeName,
    lat,
    lng,
    placeSource,
    placeSourceUrl,
    radiusM,
    mode,
    warnRadiusM,
    daysMask,
    timeStartMin,
    timeEndMin,
    repeatMode,
    cooldownMin,
    soundId,
    vibrate,
    snoozeMin,
    enabled,
    lastFiredAt,
    createdAt,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TriggerRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.placeName == this.placeName &&
          other.lat == this.lat &&
          other.lng == this.lng &&
          other.placeSource == this.placeSource &&
          other.placeSourceUrl == this.placeSourceUrl &&
          other.radiusM == this.radiusM &&
          other.mode == this.mode &&
          other.warnRadiusM == this.warnRadiusM &&
          other.daysMask == this.daysMask &&
          other.timeStartMin == this.timeStartMin &&
          other.timeEndMin == this.timeEndMin &&
          other.repeatMode == this.repeatMode &&
          other.cooldownMin == this.cooldownMin &&
          other.soundId == this.soundId &&
          other.vibrate == this.vibrate &&
          other.snoozeMin == this.snoozeMin &&
          other.enabled == this.enabled &&
          other.lastFiredAt == this.lastFiredAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class TriggerRowsCompanion extends UpdateCompanion<TriggerRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> placeName;
  final Value<double> lat;
  final Value<double> lng;
  final Value<String> placeSource;
  final Value<String?> placeSourceUrl;
  final Value<int> radiusM;
  final Value<String> mode;
  final Value<int?> warnRadiusM;
  final Value<int> daysMask;
  final Value<int?> timeStartMin;
  final Value<int?> timeEndMin;
  final Value<String> repeatMode;
  final Value<int> cooldownMin;
  final Value<String> soundId;
  final Value<bool> vibrate;
  final Value<int> snoozeMin;
  final Value<bool> enabled;
  final Value<DateTime?> lastFiredAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const TriggerRowsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.placeName = const Value.absent(),
    this.lat = const Value.absent(),
    this.lng = const Value.absent(),
    this.placeSource = const Value.absent(),
    this.placeSourceUrl = const Value.absent(),
    this.radiusM = const Value.absent(),
    this.mode = const Value.absent(),
    this.warnRadiusM = const Value.absent(),
    this.daysMask = const Value.absent(),
    this.timeStartMin = const Value.absent(),
    this.timeEndMin = const Value.absent(),
    this.repeatMode = const Value.absent(),
    this.cooldownMin = const Value.absent(),
    this.soundId = const Value.absent(),
    this.vibrate = const Value.absent(),
    this.snoozeMin = const Value.absent(),
    this.enabled = const Value.absent(),
    this.lastFiredAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TriggerRowsCompanion.insert({
    required String id,
    required String name,
    required String placeName,
    required double lat,
    required double lng,
    this.placeSource = const Value.absent(),
    this.placeSourceUrl = const Value.absent(),
    this.radiusM = const Value.absent(),
    this.mode = const Value.absent(),
    this.warnRadiusM = const Value.absent(),
    this.daysMask = const Value.absent(),
    this.timeStartMin = const Value.absent(),
    this.timeEndMin = const Value.absent(),
    this.repeatMode = const Value.absent(),
    this.cooldownMin = const Value.absent(),
    this.soundId = const Value.absent(),
    this.vibrate = const Value.absent(),
    this.snoozeMin = const Value.absent(),
    this.enabled = const Value.absent(),
    this.lastFiredAt = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       placeName = Value(placeName),
       lat = Value(lat),
       lng = Value(lng),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<TriggerRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? placeName,
    Expression<double>? lat,
    Expression<double>? lng,
    Expression<String>? placeSource,
    Expression<String>? placeSourceUrl,
    Expression<int>? radiusM,
    Expression<String>? mode,
    Expression<int>? warnRadiusM,
    Expression<int>? daysMask,
    Expression<int>? timeStartMin,
    Expression<int>? timeEndMin,
    Expression<String>? repeatMode,
    Expression<int>? cooldownMin,
    Expression<String>? soundId,
    Expression<bool>? vibrate,
    Expression<int>? snoozeMin,
    Expression<bool>? enabled,
    Expression<DateTime>? lastFiredAt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (placeName != null) 'place_name': placeName,
      if (lat != null) 'lat': lat,
      if (lng != null) 'lng': lng,
      if (placeSource != null) 'place_source': placeSource,
      if (placeSourceUrl != null) 'place_source_url': placeSourceUrl,
      if (radiusM != null) 'radius_m': radiusM,
      if (mode != null) 'mode': mode,
      if (warnRadiusM != null) 'warn_radius_m': warnRadiusM,
      if (daysMask != null) 'days_mask': daysMask,
      if (timeStartMin != null) 'time_start_min': timeStartMin,
      if (timeEndMin != null) 'time_end_min': timeEndMin,
      if (repeatMode != null) 'repeat_mode': repeatMode,
      if (cooldownMin != null) 'cooldown_min': cooldownMin,
      if (soundId != null) 'sound_id': soundId,
      if (vibrate != null) 'vibrate': vibrate,
      if (snoozeMin != null) 'snooze_min': snoozeMin,
      if (enabled != null) 'enabled': enabled,
      if (lastFiredAt != null) 'last_fired_at': lastFiredAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TriggerRowsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? placeName,
    Value<double>? lat,
    Value<double>? lng,
    Value<String>? placeSource,
    Value<String?>? placeSourceUrl,
    Value<int>? radiusM,
    Value<String>? mode,
    Value<int?>? warnRadiusM,
    Value<int>? daysMask,
    Value<int?>? timeStartMin,
    Value<int?>? timeEndMin,
    Value<String>? repeatMode,
    Value<int>? cooldownMin,
    Value<String>? soundId,
    Value<bool>? vibrate,
    Value<int>? snoozeMin,
    Value<bool>? enabled,
    Value<DateTime?>? lastFiredAt,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return TriggerRowsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      placeName: placeName ?? this.placeName,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      placeSource: placeSource ?? this.placeSource,
      placeSourceUrl: placeSourceUrl ?? this.placeSourceUrl,
      radiusM: radiusM ?? this.radiusM,
      mode: mode ?? this.mode,
      warnRadiusM: warnRadiusM ?? this.warnRadiusM,
      daysMask: daysMask ?? this.daysMask,
      timeStartMin: timeStartMin ?? this.timeStartMin,
      timeEndMin: timeEndMin ?? this.timeEndMin,
      repeatMode: repeatMode ?? this.repeatMode,
      cooldownMin: cooldownMin ?? this.cooldownMin,
      soundId: soundId ?? this.soundId,
      vibrate: vibrate ?? this.vibrate,
      snoozeMin: snoozeMin ?? this.snoozeMin,
      enabled: enabled ?? this.enabled,
      lastFiredAt: lastFiredAt ?? this.lastFiredAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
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
    if (placeName.present) {
      map['place_name'] = Variable<String>(placeName.value);
    }
    if (lat.present) {
      map['lat'] = Variable<double>(lat.value);
    }
    if (lng.present) {
      map['lng'] = Variable<double>(lng.value);
    }
    if (placeSource.present) {
      map['place_source'] = Variable<String>(placeSource.value);
    }
    if (placeSourceUrl.present) {
      map['place_source_url'] = Variable<String>(placeSourceUrl.value);
    }
    if (radiusM.present) {
      map['radius_m'] = Variable<int>(radiusM.value);
    }
    if (mode.present) {
      map['mode'] = Variable<String>(mode.value);
    }
    if (warnRadiusM.present) {
      map['warn_radius_m'] = Variable<int>(warnRadiusM.value);
    }
    if (daysMask.present) {
      map['days_mask'] = Variable<int>(daysMask.value);
    }
    if (timeStartMin.present) {
      map['time_start_min'] = Variable<int>(timeStartMin.value);
    }
    if (timeEndMin.present) {
      map['time_end_min'] = Variable<int>(timeEndMin.value);
    }
    if (repeatMode.present) {
      map['repeat_mode'] = Variable<String>(repeatMode.value);
    }
    if (cooldownMin.present) {
      map['cooldown_min'] = Variable<int>(cooldownMin.value);
    }
    if (soundId.present) {
      map['sound_id'] = Variable<String>(soundId.value);
    }
    if (vibrate.present) {
      map['vibrate'] = Variable<bool>(vibrate.value);
    }
    if (snoozeMin.present) {
      map['snooze_min'] = Variable<int>(snoozeMin.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (lastFiredAt.present) {
      map['last_fired_at'] = Variable<DateTime>(lastFiredAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TriggerRowsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('placeName: $placeName, ')
          ..write('lat: $lat, ')
          ..write('lng: $lng, ')
          ..write('placeSource: $placeSource, ')
          ..write('placeSourceUrl: $placeSourceUrl, ')
          ..write('radiusM: $radiusM, ')
          ..write('mode: $mode, ')
          ..write('warnRadiusM: $warnRadiusM, ')
          ..write('daysMask: $daysMask, ')
          ..write('timeStartMin: $timeStartMin, ')
          ..write('timeEndMin: $timeEndMin, ')
          ..write('repeatMode: $repeatMode, ')
          ..write('cooldownMin: $cooldownMin, ')
          ..write('soundId: $soundId, ')
          ..write('vibrate: $vibrate, ')
          ..write('snoozeMin: $snoozeMin, ')
          ..write('enabled: $enabled, ')
          ..write('lastFiredAt: $lastFiredAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EventRowsTable extends EventRows
    with TableInfo<$EventRowsTable, EventRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EventRowsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _triggerIdMeta = const VerificationMeta(
    'triggerId',
  );
  @override
  late final GeneratedColumn<String> triggerId = GeneratedColumn<String>(
    'trigger_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _latMeta = const VerificationMeta('lat');
  @override
  late final GeneratedColumn<double> lat = GeneratedColumn<double>(
    'lat',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lngMeta = const VerificationMeta('lng');
  @override
  late final GeneratedColumn<double> lng = GeneratedColumn<double>(
    'lng',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _accuracyMMeta = const VerificationMeta(
    'accuracyM',
  );
  @override
  late final GeneratedColumn<double> accuracyM = GeneratedColumn<double>(
    'accuracy_m',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    triggerId,
    type,
    reason,
    lat,
    lng,
    accuracyM,
    at,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'events';
  @override
  VerificationContext validateIntegrity(
    Insertable<EventRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('trigger_id')) {
      context.handle(
        _triggerIdMeta,
        triggerId.isAcceptableOrUnknown(data['trigger_id']!, _triggerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_triggerIdMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    }
    if (data.containsKey('lat')) {
      context.handle(
        _latMeta,
        lat.isAcceptableOrUnknown(data['lat']!, _latMeta),
      );
    }
    if (data.containsKey('lng')) {
      context.handle(
        _lngMeta,
        lng.isAcceptableOrUnknown(data['lng']!, _lngMeta),
      );
    }
    if (data.containsKey('accuracy_m')) {
      context.handle(
        _accuracyMMeta,
        accuracyM.isAcceptableOrUnknown(data['accuracy_m']!, _accuracyMMeta),
      );
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EventRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EventRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      triggerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trigger_id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      ),
      lat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lat'],
      ),
      lng: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lng'],
      ),
      accuracyM: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}accuracy_m'],
      ),
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
    );
  }

  @override
  $EventRowsTable createAlias(String alias) {
    return $EventRowsTable(attachedDatabase, alias);
  }
}

class EventRow extends DataClass implements Insertable<EventRow> {
  final int id;
  final String triggerId;
  final String type;
  final String? reason;
  final double? lat;
  final double? lng;
  final double? accuracyM;
  final DateTime at;
  const EventRow({
    required this.id,
    required this.triggerId,
    required this.type,
    this.reason,
    this.lat,
    this.lng,
    this.accuracyM,
    required this.at,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['trigger_id'] = Variable<String>(triggerId);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || reason != null) {
      map['reason'] = Variable<String>(reason);
    }
    if (!nullToAbsent || lat != null) {
      map['lat'] = Variable<double>(lat);
    }
    if (!nullToAbsent || lng != null) {
      map['lng'] = Variable<double>(lng);
    }
    if (!nullToAbsent || accuracyM != null) {
      map['accuracy_m'] = Variable<double>(accuracyM);
    }
    map['at'] = Variable<DateTime>(at);
    return map;
  }

  EventRowsCompanion toCompanion(bool nullToAbsent) {
    return EventRowsCompanion(
      id: Value(id),
      triggerId: Value(triggerId),
      type: Value(type),
      reason: reason == null && nullToAbsent
          ? const Value.absent()
          : Value(reason),
      lat: lat == null && nullToAbsent ? const Value.absent() : Value(lat),
      lng: lng == null && nullToAbsent ? const Value.absent() : Value(lng),
      accuracyM: accuracyM == null && nullToAbsent
          ? const Value.absent()
          : Value(accuracyM),
      at: Value(at),
    );
  }

  factory EventRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EventRow(
      id: serializer.fromJson<int>(json['id']),
      triggerId: serializer.fromJson<String>(json['triggerId']),
      type: serializer.fromJson<String>(json['type']),
      reason: serializer.fromJson<String?>(json['reason']),
      lat: serializer.fromJson<double?>(json['lat']),
      lng: serializer.fromJson<double?>(json['lng']),
      accuracyM: serializer.fromJson<double?>(json['accuracyM']),
      at: serializer.fromJson<DateTime>(json['at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'triggerId': serializer.toJson<String>(triggerId),
      'type': serializer.toJson<String>(type),
      'reason': serializer.toJson<String?>(reason),
      'lat': serializer.toJson<double?>(lat),
      'lng': serializer.toJson<double?>(lng),
      'accuracyM': serializer.toJson<double?>(accuracyM),
      'at': serializer.toJson<DateTime>(at),
    };
  }

  EventRow copyWith({
    int? id,
    String? triggerId,
    String? type,
    Value<String?> reason = const Value.absent(),
    Value<double?> lat = const Value.absent(),
    Value<double?> lng = const Value.absent(),
    Value<double?> accuracyM = const Value.absent(),
    DateTime? at,
  }) => EventRow(
    id: id ?? this.id,
    triggerId: triggerId ?? this.triggerId,
    type: type ?? this.type,
    reason: reason.present ? reason.value : this.reason,
    lat: lat.present ? lat.value : this.lat,
    lng: lng.present ? lng.value : this.lng,
    accuracyM: accuracyM.present ? accuracyM.value : this.accuracyM,
    at: at ?? this.at,
  );
  EventRow copyWithCompanion(EventRowsCompanion data) {
    return EventRow(
      id: data.id.present ? data.id.value : this.id,
      triggerId: data.triggerId.present ? data.triggerId.value : this.triggerId,
      type: data.type.present ? data.type.value : this.type,
      reason: data.reason.present ? data.reason.value : this.reason,
      lat: data.lat.present ? data.lat.value : this.lat,
      lng: data.lng.present ? data.lng.value : this.lng,
      accuracyM: data.accuracyM.present ? data.accuracyM.value : this.accuracyM,
      at: data.at.present ? data.at.value : this.at,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EventRow(')
          ..write('id: $id, ')
          ..write('triggerId: $triggerId, ')
          ..write('type: $type, ')
          ..write('reason: $reason, ')
          ..write('lat: $lat, ')
          ..write('lng: $lng, ')
          ..write('accuracyM: $accuracyM, ')
          ..write('at: $at')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, triggerId, type, reason, lat, lng, accuracyM, at);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EventRow &&
          other.id == this.id &&
          other.triggerId == this.triggerId &&
          other.type == this.type &&
          other.reason == this.reason &&
          other.lat == this.lat &&
          other.lng == this.lng &&
          other.accuracyM == this.accuracyM &&
          other.at == this.at);
}

class EventRowsCompanion extends UpdateCompanion<EventRow> {
  final Value<int> id;
  final Value<String> triggerId;
  final Value<String> type;
  final Value<String?> reason;
  final Value<double?> lat;
  final Value<double?> lng;
  final Value<double?> accuracyM;
  final Value<DateTime> at;
  const EventRowsCompanion({
    this.id = const Value.absent(),
    this.triggerId = const Value.absent(),
    this.type = const Value.absent(),
    this.reason = const Value.absent(),
    this.lat = const Value.absent(),
    this.lng = const Value.absent(),
    this.accuracyM = const Value.absent(),
    this.at = const Value.absent(),
  });
  EventRowsCompanion.insert({
    this.id = const Value.absent(),
    required String triggerId,
    required String type,
    this.reason = const Value.absent(),
    this.lat = const Value.absent(),
    this.lng = const Value.absent(),
    this.accuracyM = const Value.absent(),
    required DateTime at,
  }) : triggerId = Value(triggerId),
       type = Value(type),
       at = Value(at);
  static Insertable<EventRow> custom({
    Expression<int>? id,
    Expression<String>? triggerId,
    Expression<String>? type,
    Expression<String>? reason,
    Expression<double>? lat,
    Expression<double>? lng,
    Expression<double>? accuracyM,
    Expression<DateTime>? at,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (triggerId != null) 'trigger_id': triggerId,
      if (type != null) 'type': type,
      if (reason != null) 'reason': reason,
      if (lat != null) 'lat': lat,
      if (lng != null) 'lng': lng,
      if (accuracyM != null) 'accuracy_m': accuracyM,
      if (at != null) 'at': at,
    });
  }

  EventRowsCompanion copyWith({
    Value<int>? id,
    Value<String>? triggerId,
    Value<String>? type,
    Value<String?>? reason,
    Value<double?>? lat,
    Value<double?>? lng,
    Value<double?>? accuracyM,
    Value<DateTime>? at,
  }) {
    return EventRowsCompanion(
      id: id ?? this.id,
      triggerId: triggerId ?? this.triggerId,
      type: type ?? this.type,
      reason: reason ?? this.reason,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      accuracyM: accuracyM ?? this.accuracyM,
      at: at ?? this.at,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (triggerId.present) {
      map['trigger_id'] = Variable<String>(triggerId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (lat.present) {
      map['lat'] = Variable<double>(lat.value);
    }
    if (lng.present) {
      map['lng'] = Variable<double>(lng.value);
    }
    if (accuracyM.present) {
      map['accuracy_m'] = Variable<double>(accuracyM.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EventRowsCompanion(')
          ..write('id: $id, ')
          ..write('triggerId: $triggerId, ')
          ..write('type: $type, ')
          ..write('reason: $reason, ')
          ..write('lat: $lat, ')
          ..write('lng: $lng, ')
          ..write('accuracyM: $accuracyM, ')
          ..write('at: $at')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $TriggerRowsTable triggerRows = $TriggerRowsTable(this);
  late final $EventRowsTable eventRows = $EventRowsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [triggerRows, eventRows];
}

typedef $$TriggerRowsTableCreateCompanionBuilder =
    TriggerRowsCompanion Function({
      required String id,
      required String name,
      required String placeName,
      required double lat,
      required double lng,
      Value<String> placeSource,
      Value<String?> placeSourceUrl,
      Value<int> radiusM,
      Value<String> mode,
      Value<int?> warnRadiusM,
      Value<int> daysMask,
      Value<int?> timeStartMin,
      Value<int?> timeEndMin,
      Value<String> repeatMode,
      Value<int> cooldownMin,
      Value<String> soundId,
      Value<bool> vibrate,
      Value<int> snoozeMin,
      Value<bool> enabled,
      Value<DateTime?> lastFiredAt,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$TriggerRowsTableUpdateCompanionBuilder =
    TriggerRowsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> placeName,
      Value<double> lat,
      Value<double> lng,
      Value<String> placeSource,
      Value<String?> placeSourceUrl,
      Value<int> radiusM,
      Value<String> mode,
      Value<int?> warnRadiusM,
      Value<int> daysMask,
      Value<int?> timeStartMin,
      Value<int?> timeEndMin,
      Value<String> repeatMode,
      Value<int> cooldownMin,
      Value<String> soundId,
      Value<bool> vibrate,
      Value<int> snoozeMin,
      Value<bool> enabled,
      Value<DateTime?> lastFiredAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$TriggerRowsTableFilterComposer
    extends Composer<_$AppDatabase, $TriggerRowsTable> {
  $$TriggerRowsTableFilterComposer({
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

  ColumnFilters<String> get placeName => $composableBuilder(
    column: $table.placeName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lat => $composableBuilder(
    column: $table.lat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lng => $composableBuilder(
    column: $table.lng,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get placeSource => $composableBuilder(
    column: $table.placeSource,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get placeSourceUrl => $composableBuilder(
    column: $table.placeSourceUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get radiusM => $composableBuilder(
    column: $table.radiusM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get warnRadiusM => $composableBuilder(
    column: $table.warnRadiusM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get daysMask => $composableBuilder(
    column: $table.daysMask,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get timeStartMin => $composableBuilder(
    column: $table.timeStartMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get timeEndMin => $composableBuilder(
    column: $table.timeEndMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get repeatMode => $composableBuilder(
    column: $table.repeatMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cooldownMin => $composableBuilder(
    column: $table.cooldownMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get soundId => $composableBuilder(
    column: $table.soundId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get vibrate => $composableBuilder(
    column: $table.vibrate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get snoozeMin => $composableBuilder(
    column: $table.snoozeMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastFiredAt => $composableBuilder(
    column: $table.lastFiredAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TriggerRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $TriggerRowsTable> {
  $$TriggerRowsTableOrderingComposer({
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

  ColumnOrderings<String> get placeName => $composableBuilder(
    column: $table.placeName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lat => $composableBuilder(
    column: $table.lat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lng => $composableBuilder(
    column: $table.lng,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get placeSource => $composableBuilder(
    column: $table.placeSource,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get placeSourceUrl => $composableBuilder(
    column: $table.placeSourceUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get radiusM => $composableBuilder(
    column: $table.radiusM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get warnRadiusM => $composableBuilder(
    column: $table.warnRadiusM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get daysMask => $composableBuilder(
    column: $table.daysMask,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get timeStartMin => $composableBuilder(
    column: $table.timeStartMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get timeEndMin => $composableBuilder(
    column: $table.timeEndMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get repeatMode => $composableBuilder(
    column: $table.repeatMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cooldownMin => $composableBuilder(
    column: $table.cooldownMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get soundId => $composableBuilder(
    column: $table.soundId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get vibrate => $composableBuilder(
    column: $table.vibrate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get snoozeMin => $composableBuilder(
    column: $table.snoozeMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastFiredAt => $composableBuilder(
    column: $table.lastFiredAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TriggerRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TriggerRowsTable> {
  $$TriggerRowsTableAnnotationComposer({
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

  GeneratedColumn<String> get placeName =>
      $composableBuilder(column: $table.placeName, builder: (column) => column);

  GeneratedColumn<double> get lat =>
      $composableBuilder(column: $table.lat, builder: (column) => column);

  GeneratedColumn<double> get lng =>
      $composableBuilder(column: $table.lng, builder: (column) => column);

  GeneratedColumn<String> get placeSource => $composableBuilder(
    column: $table.placeSource,
    builder: (column) => column,
  );

  GeneratedColumn<String> get placeSourceUrl => $composableBuilder(
    column: $table.placeSourceUrl,
    builder: (column) => column,
  );

  GeneratedColumn<int> get radiusM =>
      $composableBuilder(column: $table.radiusM, builder: (column) => column);

  GeneratedColumn<String> get mode =>
      $composableBuilder(column: $table.mode, builder: (column) => column);

  GeneratedColumn<int> get warnRadiusM => $composableBuilder(
    column: $table.warnRadiusM,
    builder: (column) => column,
  );

  GeneratedColumn<int> get daysMask =>
      $composableBuilder(column: $table.daysMask, builder: (column) => column);

  GeneratedColumn<int> get timeStartMin => $composableBuilder(
    column: $table.timeStartMin,
    builder: (column) => column,
  );

  GeneratedColumn<int> get timeEndMin => $composableBuilder(
    column: $table.timeEndMin,
    builder: (column) => column,
  );

  GeneratedColumn<String> get repeatMode => $composableBuilder(
    column: $table.repeatMode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cooldownMin => $composableBuilder(
    column: $table.cooldownMin,
    builder: (column) => column,
  );

  GeneratedColumn<String> get soundId =>
      $composableBuilder(column: $table.soundId, builder: (column) => column);

  GeneratedColumn<bool> get vibrate =>
      $composableBuilder(column: $table.vibrate, builder: (column) => column);

  GeneratedColumn<int> get snoozeMin =>
      $composableBuilder(column: $table.snoozeMin, builder: (column) => column);

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<DateTime> get lastFiredAt => $composableBuilder(
    column: $table.lastFiredAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$TriggerRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TriggerRowsTable,
          TriggerRow,
          $$TriggerRowsTableFilterComposer,
          $$TriggerRowsTableOrderingComposer,
          $$TriggerRowsTableAnnotationComposer,
          $$TriggerRowsTableCreateCompanionBuilder,
          $$TriggerRowsTableUpdateCompanionBuilder,
          (
            TriggerRow,
            BaseReferences<_$AppDatabase, $TriggerRowsTable, TriggerRow>,
          ),
          TriggerRow,
          PrefetchHooks Function()
        > {
  $$TriggerRowsTableTableManager(_$AppDatabase db, $TriggerRowsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TriggerRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TriggerRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TriggerRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> placeName = const Value.absent(),
                Value<double> lat = const Value.absent(),
                Value<double> lng = const Value.absent(),
                Value<String> placeSource = const Value.absent(),
                Value<String?> placeSourceUrl = const Value.absent(),
                Value<int> radiusM = const Value.absent(),
                Value<String> mode = const Value.absent(),
                Value<int?> warnRadiusM = const Value.absent(),
                Value<int> daysMask = const Value.absent(),
                Value<int?> timeStartMin = const Value.absent(),
                Value<int?> timeEndMin = const Value.absent(),
                Value<String> repeatMode = const Value.absent(),
                Value<int> cooldownMin = const Value.absent(),
                Value<String> soundId = const Value.absent(),
                Value<bool> vibrate = const Value.absent(),
                Value<int> snoozeMin = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<DateTime?> lastFiredAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TriggerRowsCompanion(
                id: id,
                name: name,
                placeName: placeName,
                lat: lat,
                lng: lng,
                placeSource: placeSource,
                placeSourceUrl: placeSourceUrl,
                radiusM: radiusM,
                mode: mode,
                warnRadiusM: warnRadiusM,
                daysMask: daysMask,
                timeStartMin: timeStartMin,
                timeEndMin: timeEndMin,
                repeatMode: repeatMode,
                cooldownMin: cooldownMin,
                soundId: soundId,
                vibrate: vibrate,
                snoozeMin: snoozeMin,
                enabled: enabled,
                lastFiredAt: lastFiredAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String placeName,
                required double lat,
                required double lng,
                Value<String> placeSource = const Value.absent(),
                Value<String?> placeSourceUrl = const Value.absent(),
                Value<int> radiusM = const Value.absent(),
                Value<String> mode = const Value.absent(),
                Value<int?> warnRadiusM = const Value.absent(),
                Value<int> daysMask = const Value.absent(),
                Value<int?> timeStartMin = const Value.absent(),
                Value<int?> timeEndMin = const Value.absent(),
                Value<String> repeatMode = const Value.absent(),
                Value<int> cooldownMin = const Value.absent(),
                Value<String> soundId = const Value.absent(),
                Value<bool> vibrate = const Value.absent(),
                Value<int> snoozeMin = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<DateTime?> lastFiredAt = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => TriggerRowsCompanion.insert(
                id: id,
                name: name,
                placeName: placeName,
                lat: lat,
                lng: lng,
                placeSource: placeSource,
                placeSourceUrl: placeSourceUrl,
                radiusM: radiusM,
                mode: mode,
                warnRadiusM: warnRadiusM,
                daysMask: daysMask,
                timeStartMin: timeStartMin,
                timeEndMin: timeEndMin,
                repeatMode: repeatMode,
                cooldownMin: cooldownMin,
                soundId: soundId,
                vibrate: vibrate,
                snoozeMin: snoozeMin,
                enabled: enabled,
                lastFiredAt: lastFiredAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TriggerRowsTable, TriggerRow>(table),
                  BaseReferences<_$AppDatabase, $TriggerRowsTable, TriggerRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TriggerRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TriggerRowsTable,
      TriggerRow,
      $$TriggerRowsTableFilterComposer,
      $$TriggerRowsTableOrderingComposer,
      $$TriggerRowsTableAnnotationComposer,
      $$TriggerRowsTableCreateCompanionBuilder,
      $$TriggerRowsTableUpdateCompanionBuilder,
      (
        TriggerRow,
        BaseReferences<_$AppDatabase, $TriggerRowsTable, TriggerRow>,
      ),
      TriggerRow,
      PrefetchHooks Function()
    >;
typedef $$EventRowsTableCreateCompanionBuilder = EventRowsCompanion Function({
  Value<int> id,
  required String triggerId,
  required String type,
  Value<String?> reason,
  Value<double?> lat,
  Value<double?> lng,
  Value<double?> accuracyM,
  required DateTime at,
});
typedef $$EventRowsTableUpdateCompanionBuilder = EventRowsCompanion Function({
  Value<int> id,
  Value<String> triggerId,
  Value<String> type,
  Value<String?> reason,
  Value<double?> lat,
  Value<double?> lng,
  Value<double?> accuracyM,
  Value<DateTime> at,
});

class $$EventRowsTableFilterComposer
    extends Composer<_$AppDatabase, $EventRowsTable> {
  $$EventRowsTableFilterComposer({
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

  ColumnFilters<String> get triggerId => $composableBuilder(
    column: $table.triggerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lat => $composableBuilder(
    column: $table.lat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lng => $composableBuilder(
    column: $table.lng,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get accuracyM => $composableBuilder(
    column: $table.accuracyM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EventRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $EventRowsTable> {
  $$EventRowsTableOrderingComposer({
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

  ColumnOrderings<String> get triggerId => $composableBuilder(
    column: $table.triggerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lat => $composableBuilder(
    column: $table.lat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lng => $composableBuilder(
    column: $table.lng,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get accuracyM => $composableBuilder(
    column: $table.accuracyM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EventRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EventRowsTable> {
  $$EventRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get triggerId =>
      $composableBuilder(column: $table.triggerId, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<double> get lat =>
      $composableBuilder(column: $table.lat, builder: (column) => column);

  GeneratedColumn<double> get lng =>
      $composableBuilder(column: $table.lng, builder: (column) => column);

  GeneratedColumn<double> get accuracyM =>
      $composableBuilder(column: $table.accuracyM, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);
}

class $$EventRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EventRowsTable,
          EventRow,
          $$EventRowsTableFilterComposer,
          $$EventRowsTableOrderingComposer,
          $$EventRowsTableAnnotationComposer,
          $$EventRowsTableCreateCompanionBuilder,
          $$EventRowsTableUpdateCompanionBuilder,
          (EventRow, BaseReferences<_$AppDatabase, $EventRowsTable, EventRow>),
          EventRow,
          PrefetchHooks Function()
        > {
  $$EventRowsTableTableManager(_$AppDatabase db, $EventRowsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EventRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EventRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EventRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> triggerId = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String?> reason = const Value.absent(),
                Value<double?> lat = const Value.absent(),
                Value<double?> lng = const Value.absent(),
                Value<double?> accuracyM = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
              }) => EventRowsCompanion(
                id: id,
                triggerId: triggerId,
                type: type,
                reason: reason,
                lat: lat,
                lng: lng,
                accuracyM: accuracyM,
                at: at,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String triggerId,
                required String type,
                Value<String?> reason = const Value.absent(),
                Value<double?> lat = const Value.absent(),
                Value<double?> lng = const Value.absent(),
                Value<double?> accuracyM = const Value.absent(),
                required DateTime at,
              }) => EventRowsCompanion.insert(
                id: id,
                triggerId: triggerId,
                type: type,
                reason: reason,
                lat: lat,
                lng: lng,
                accuracyM: accuracyM,
                at: at,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EventRowsTable, EventRow>(table),
                  BaseReferences<_$AppDatabase, $EventRowsTable, EventRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EventRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EventRowsTable,
      EventRow,
      $$EventRowsTableFilterComposer,
      $$EventRowsTableOrderingComposer,
      $$EventRowsTableAnnotationComposer,
      $$EventRowsTableCreateCompanionBuilder,
      $$EventRowsTableUpdateCompanionBuilder,
      (EventRow, BaseReferences<_$AppDatabase, $EventRowsTable, EventRow>),
      EventRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$TriggerRowsTableTableManager get triggerRows =>
      $$TriggerRowsTableTableManager(_db, _db.triggerRows);
  $$EventRowsTableTableManager get eventRows =>
      $$EventRowsTableTableManager(_db, _db.eventRows);
}
