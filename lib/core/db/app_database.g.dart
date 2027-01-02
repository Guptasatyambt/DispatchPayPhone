// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $DraftsTable extends Drafts with TableInfo<$DraftsTable, Draft> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DraftsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _businessIdMeta = const VerificationMeta('businessId');
  @override
  late final GeneratedColumn<String> businessId = GeneratedColumn<String>(
    'business_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta('payloadJson');
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _commandKeyJsonMeta = const VerificationMeta('commandKeyJson');
  @override
  late final GeneratedColumn<String> commandKeyJson = GeneratedColumn<String>(
    'command_key_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta('updatedAt');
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
    userId,
    businessId,
    kind,
    payloadJson,
    commandKeyJson,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'drafts';
  @override
  VerificationContext validateIntegrity(Insertable<Draft> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta, userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('business_id')) {
      context.handle(_businessIdMeta, businessId.isAcceptableOrUnknown(data['business_id']!, _businessIdMeta));
    } else if (isInserting) {
      context.missing(_businessIdMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(_kindMeta, kind.isAcceptableOrUnknown(data['kind']!, _kindMeta));
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(_payloadJsonMeta, payloadJson.isAcceptableOrUnknown(data['payload_json']!, _payloadJsonMeta));
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('command_key_json')) {
      context.handle(
        _commandKeyJsonMeta,
        commandKeyJson.isAcceptableOrUnknown(data['command_key_json']!, _commandKeyJsonMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta, createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta, updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Draft map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Draft(
      id: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      userId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}user_id'])!,
      businessId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}business_id'])!,
      kind: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}kind'])!,
      payloadJson: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}payload_json'])!,
      commandKeyJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}command_key_json'],
      ),
      createdAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $DraftsTable createAlias(String alias) {
    return $DraftsTable(attachedDatabase, alias);
  }
}

class Draft extends DataClass implements Insertable<Draft> {
  final String id;
  final String userId;
  final String businessId;

  /// What the draft is for, e.g. `order.create`.
  final String kind;
  final String payloadJson;
  final String? commandKeyJson;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Draft({
    required this.id,
    required this.userId,
    required this.businessId,
    required this.kind,
    required this.payloadJson,
    this.commandKeyJson,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['business_id'] = Variable<String>(businessId);
    map['kind'] = Variable<String>(kind);
    map['payload_json'] = Variable<String>(payloadJson);
    if (!nullToAbsent || commandKeyJson != null) {
      map['command_key_json'] = Variable<String>(commandKeyJson);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  DraftsCompanion toCompanion(bool nullToAbsent) {
    return DraftsCompanion(
      id: Value(id),
      userId: Value(userId),
      businessId: Value(businessId),
      kind: Value(kind),
      payloadJson: Value(payloadJson),
      commandKeyJson: commandKeyJson == null && nullToAbsent ? const Value.absent() : Value(commandKeyJson),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Draft.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Draft(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      businessId: serializer.fromJson<String>(json['businessId']),
      kind: serializer.fromJson<String>(json['kind']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      commandKeyJson: serializer.fromJson<String?>(json['commandKeyJson']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'businessId': serializer.toJson<String>(businessId),
      'kind': serializer.toJson<String>(kind),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'commandKeyJson': serializer.toJson<String?>(commandKeyJson),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Draft copyWith({
    String? id,
    String? userId,
    String? businessId,
    String? kind,
    String? payloadJson,
    Value<String?> commandKeyJson = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Draft(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    businessId: businessId ?? this.businessId,
    kind: kind ?? this.kind,
    payloadJson: payloadJson ?? this.payloadJson,
    commandKeyJson: commandKeyJson.present ? commandKeyJson.value : this.commandKeyJson,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Draft copyWithCompanion(DraftsCompanion data) {
    return Draft(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      businessId: data.businessId.present ? data.businessId.value : this.businessId,
      kind: data.kind.present ? data.kind.value : this.kind,
      payloadJson: data.payloadJson.present ? data.payloadJson.value : this.payloadJson,
      commandKeyJson: data.commandKeyJson.present ? data.commandKeyJson.value : this.commandKeyJson,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Draft(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('businessId: $businessId, ')
          ..write('kind: $kind, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('commandKeyJson: $commandKeyJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, userId, businessId, kind, payloadJson, commandKeyJson, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Draft &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.businessId == this.businessId &&
          other.kind == this.kind &&
          other.payloadJson == this.payloadJson &&
          other.commandKeyJson == this.commandKeyJson &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class DraftsCompanion extends UpdateCompanion<Draft> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> businessId;
  final Value<String> kind;
  final Value<String> payloadJson;
  final Value<String?> commandKeyJson;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const DraftsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.businessId = const Value.absent(),
    this.kind = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.commandKeyJson = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DraftsCompanion.insert({
    required String id,
    required String userId,
    required String businessId,
    required String kind,
    required String payloadJson,
    this.commandKeyJson = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       businessId = Value(businessId),
       kind = Value(kind),
       payloadJson = Value(payloadJson),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Draft> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? businessId,
    Expression<String>? kind,
    Expression<String>? payloadJson,
    Expression<String>? commandKeyJson,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (businessId != null) 'business_id': businessId,
      if (kind != null) 'kind': kind,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (commandKeyJson != null) 'command_key_json': commandKeyJson,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DraftsCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? businessId,
    Value<String>? kind,
    Value<String>? payloadJson,
    Value<String?>? commandKeyJson,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return DraftsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      businessId: businessId ?? this.businessId,
      kind: kind ?? this.kind,
      payloadJson: payloadJson ?? this.payloadJson,
      commandKeyJson: commandKeyJson ?? this.commandKeyJson,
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
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (businessId.present) {
      map['business_id'] = Variable<String>(businessId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (commandKeyJson.present) {
      map['command_key_json'] = Variable<String>(commandKeyJson.value);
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
    return (StringBuffer('DraftsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('businessId: $businessId, ')
          ..write('kind: $kind, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('commandKeyJson: $commandKeyJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CacheEntriesTable extends CacheEntries with TableInfo<$CacheEntriesTable, CacheEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CacheEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _businessIdMeta = const VerificationMeta('businessId');
  @override
  late final GeneratedColumn<String> businessId = GeneratedColumn<String>(
    'business_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cacheKeyMeta = const VerificationMeta('cacheKey');
  @override
  late final GeneratedColumn<String> cacheKey = GeneratedColumn<String>(
    'cache_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _jsonMeta = const VerificationMeta('json');
  @override
  late final GeneratedColumn<String> json = GeneratedColumn<String>(
    'json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fetchedAtMeta = const VerificationMeta('fetchedAt');
  @override
  late final GeneratedColumn<DateTime> fetchedAt = GeneratedColumn<DateTime>(
    'fetched_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [userId, businessId, cacheKey, json, fetchedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cache_entries';
  @override
  VerificationContext validateIntegrity(Insertable<CacheEntry> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta, userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('business_id')) {
      context.handle(_businessIdMeta, businessId.isAcceptableOrUnknown(data['business_id']!, _businessIdMeta));
    } else if (isInserting) {
      context.missing(_businessIdMeta);
    }
    if (data.containsKey('cache_key')) {
      context.handle(_cacheKeyMeta, cacheKey.isAcceptableOrUnknown(data['cache_key']!, _cacheKeyMeta));
    } else if (isInserting) {
      context.missing(_cacheKeyMeta);
    }
    if (data.containsKey('json')) {
      context.handle(_jsonMeta, json.isAcceptableOrUnknown(data['json']!, _jsonMeta));
    } else if (isInserting) {
      context.missing(_jsonMeta);
    }
    if (data.containsKey('fetched_at')) {
      context.handle(_fetchedAtMeta, fetchedAt.isAcceptableOrUnknown(data['fetched_at']!, _fetchedAtMeta));
    } else if (isInserting) {
      context.missing(_fetchedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {userId, businessId, cacheKey};
  @override
  CacheEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CacheEntry(
      userId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}user_id'])!,
      businessId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}business_id'])!,
      cacheKey: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}cache_key'])!,
      json: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}json'])!,
      fetchedAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}fetched_at'])!,
    );
  }

  @override
  $CacheEntriesTable createAlias(String alias) {
    return $CacheEntriesTable(attachedDatabase, alias);
  }
}

class CacheEntry extends DataClass implements Insertable<CacheEntry> {
  final String userId;
  final String businessId;
  final String cacheKey;
  final String json;
  final DateTime fetchedAt;
  const CacheEntry({
    required this.userId,
    required this.businessId,
    required this.cacheKey,
    required this.json,
    required this.fetchedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['user_id'] = Variable<String>(userId);
    map['business_id'] = Variable<String>(businessId);
    map['cache_key'] = Variable<String>(cacheKey);
    map['json'] = Variable<String>(json);
    map['fetched_at'] = Variable<DateTime>(fetchedAt);
    return map;
  }

  CacheEntriesCompanion toCompanion(bool nullToAbsent) {
    return CacheEntriesCompanion(
      userId: Value(userId),
      businessId: Value(businessId),
      cacheKey: Value(cacheKey),
      json: Value(json),
      fetchedAt: Value(fetchedAt),
    );
  }

  factory CacheEntry.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CacheEntry(
      userId: serializer.fromJson<String>(json['userId']),
      businessId: serializer.fromJson<String>(json['businessId']),
      cacheKey: serializer.fromJson<String>(json['cacheKey']),
      json: serializer.fromJson<String>(json['json']),
      fetchedAt: serializer.fromJson<DateTime>(json['fetchedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'userId': serializer.toJson<String>(userId),
      'businessId': serializer.toJson<String>(businessId),
      'cacheKey': serializer.toJson<String>(cacheKey),
      'json': serializer.toJson<String>(json),
      'fetchedAt': serializer.toJson<DateTime>(fetchedAt),
    };
  }

  CacheEntry copyWith({String? userId, String? businessId, String? cacheKey, String? json, DateTime? fetchedAt}) =>
      CacheEntry(
        userId: userId ?? this.userId,
        businessId: businessId ?? this.businessId,
        cacheKey: cacheKey ?? this.cacheKey,
        json: json ?? this.json,
        fetchedAt: fetchedAt ?? this.fetchedAt,
      );
  CacheEntry copyWithCompanion(CacheEntriesCompanion data) {
    return CacheEntry(
      userId: data.userId.present ? data.userId.value : this.userId,
      businessId: data.businessId.present ? data.businessId.value : this.businessId,
      cacheKey: data.cacheKey.present ? data.cacheKey.value : this.cacheKey,
      json: data.json.present ? data.json.value : this.json,
      fetchedAt: data.fetchedAt.present ? data.fetchedAt.value : this.fetchedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CacheEntry(')
          ..write('userId: $userId, ')
          ..write('businessId: $businessId, ')
          ..write('cacheKey: $cacheKey, ')
          ..write('json: $json, ')
          ..write('fetchedAt: $fetchedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(userId, businessId, cacheKey, json, fetchedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CacheEntry &&
          other.userId == this.userId &&
          other.businessId == this.businessId &&
          other.cacheKey == this.cacheKey &&
          other.json == this.json &&
          other.fetchedAt == this.fetchedAt);
}

class CacheEntriesCompanion extends UpdateCompanion<CacheEntry> {
  final Value<String> userId;
  final Value<String> businessId;
  final Value<String> cacheKey;
  final Value<String> json;
  final Value<DateTime> fetchedAt;
  final Value<int> rowid;
  const CacheEntriesCompanion({
    this.userId = const Value.absent(),
    this.businessId = const Value.absent(),
    this.cacheKey = const Value.absent(),
    this.json = const Value.absent(),
    this.fetchedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CacheEntriesCompanion.insert({
    required String userId,
    required String businessId,
    required String cacheKey,
    required String json,
    required DateTime fetchedAt,
    this.rowid = const Value.absent(),
  }) : userId = Value(userId),
       businessId = Value(businessId),
       cacheKey = Value(cacheKey),
       json = Value(json),
       fetchedAt = Value(fetchedAt);
  static Insertable<CacheEntry> custom({
    Expression<String>? userId,
    Expression<String>? businessId,
    Expression<String>? cacheKey,
    Expression<String>? json,
    Expression<DateTime>? fetchedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (userId != null) 'user_id': userId,
      if (businessId != null) 'business_id': businessId,
      if (cacheKey != null) 'cache_key': cacheKey,
      if (json != null) 'json': json,
      if (fetchedAt != null) 'fetched_at': fetchedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CacheEntriesCompanion copyWith({
    Value<String>? userId,
    Value<String>? businessId,
    Value<String>? cacheKey,
    Value<String>? json,
    Value<DateTime>? fetchedAt,
    Value<int>? rowid,
  }) {
    return CacheEntriesCompanion(
      userId: userId ?? this.userId,
      businessId: businessId ?? this.businessId,
      cacheKey: cacheKey ?? this.cacheKey,
      json: json ?? this.json,
      fetchedAt: fetchedAt ?? this.fetchedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (businessId.present) {
      map['business_id'] = Variable<String>(businessId.value);
    }
    if (cacheKey.present) {
      map['cache_key'] = Variable<String>(cacheKey.value);
    }
    if (json.present) {
      map['json'] = Variable<String>(json.value);
    }
    if (fetchedAt.present) {
      map['fetched_at'] = Variable<DateTime>(fetchedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CacheEntriesCompanion(')
          ..write('userId: $userId, ')
          ..write('businessId: $businessId, ')
          ..write('cacheKey: $cacheKey, ')
          ..write('json: $json, ')
          ..write('fetchedAt: $fetchedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncRecordsTable extends SyncRecords with TableInfo<$SyncRecordsTable, CachedRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _businessIdMeta = const VerificationMeta('businessId');
  @override
  late final GeneratedColumn<String> businessId = GeneratedColumn<String>(
    'business_id',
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
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _serverJsonMeta = const VerificationMeta('serverJson');
  @override
  late final GeneratedColumn<String> serverJson = GeneratedColumn<String>(
    'server_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _localJsonMeta = const VerificationMeta('localJson');
  @override
  late final GeneratedColumn<String> localJson = GeneratedColumn<String>(
    'local_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [userId, businessId, type, id, serverJson, localJson, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_records';
  @override
  VerificationContext validateIntegrity(Insertable<CachedRecord> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta, userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('business_id')) {
      context.handle(_businessIdMeta, businessId.isAcceptableOrUnknown(data['business_id']!, _businessIdMeta));
    } else if (isInserting) {
      context.missing(_businessIdMeta);
    }
    if (data.containsKey('type')) {
      context.handle(_typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('server_json')) {
      context.handle(_serverJsonMeta, serverJson.isAcceptableOrUnknown(data['server_json']!, _serverJsonMeta));
    }
    if (data.containsKey('local_json')) {
      context.handle(_localJsonMeta, localJson.isAcceptableOrUnknown(data['local_json']!, _localJsonMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta, updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {userId, businessId, type, id};
  @override
  CachedRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedRecord(
      userId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}user_id'])!,
      businessId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}business_id'])!,
      type: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      id: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      serverJson: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}server_json']),
      localJson: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}local_json']),
      updatedAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $SyncRecordsTable createAlias(String alias) {
    return $SyncRecordsTable(attachedDatabase, alias);
  }
}

class CachedRecord extends DataClass implements Insertable<CachedRecord> {
  final String userId;
  final String businessId;

  /// `GODOWN`, `PRODUCT`, `CUSTOMER`, `ORDER`, `DISPATCH` or `RETURN`.
  final String type;
  final String id;
  final String? serverJson;
  final String? localJson;
  final DateTime updatedAt;
  const CachedRecord({
    required this.userId,
    required this.businessId,
    required this.type,
    required this.id,
    this.serverJson,
    this.localJson,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['user_id'] = Variable<String>(userId);
    map['business_id'] = Variable<String>(businessId);
    map['type'] = Variable<String>(type);
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || serverJson != null) {
      map['server_json'] = Variable<String>(serverJson);
    }
    if (!nullToAbsent || localJson != null) {
      map['local_json'] = Variable<String>(localJson);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SyncRecordsCompanion toCompanion(bool nullToAbsent) {
    return SyncRecordsCompanion(
      userId: Value(userId),
      businessId: Value(businessId),
      type: Value(type),
      id: Value(id),
      serverJson: serverJson == null && nullToAbsent ? const Value.absent() : Value(serverJson),
      localJson: localJson == null && nullToAbsent ? const Value.absent() : Value(localJson),
      updatedAt: Value(updatedAt),
    );
  }

  factory CachedRecord.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedRecord(
      userId: serializer.fromJson<String>(json['userId']),
      businessId: serializer.fromJson<String>(json['businessId']),
      type: serializer.fromJson<String>(json['type']),
      id: serializer.fromJson<String>(json['id']),
      serverJson: serializer.fromJson<String?>(json['serverJson']),
      localJson: serializer.fromJson<String?>(json['localJson']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'userId': serializer.toJson<String>(userId),
      'businessId': serializer.toJson<String>(businessId),
      'type': serializer.toJson<String>(type),
      'id': serializer.toJson<String>(id),
      'serverJson': serializer.toJson<String?>(serverJson),
      'localJson': serializer.toJson<String?>(localJson),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  CachedRecord copyWith({
    String? userId,
    String? businessId,
    String? type,
    String? id,
    Value<String?> serverJson = const Value.absent(),
    Value<String?> localJson = const Value.absent(),
    DateTime? updatedAt,
  }) => CachedRecord(
    userId: userId ?? this.userId,
    businessId: businessId ?? this.businessId,
    type: type ?? this.type,
    id: id ?? this.id,
    serverJson: serverJson.present ? serverJson.value : this.serverJson,
    localJson: localJson.present ? localJson.value : this.localJson,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  CachedRecord copyWithCompanion(SyncRecordsCompanion data) {
    return CachedRecord(
      userId: data.userId.present ? data.userId.value : this.userId,
      businessId: data.businessId.present ? data.businessId.value : this.businessId,
      type: data.type.present ? data.type.value : this.type,
      id: data.id.present ? data.id.value : this.id,
      serverJson: data.serverJson.present ? data.serverJson.value : this.serverJson,
      localJson: data.localJson.present ? data.localJson.value : this.localJson,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedRecord(')
          ..write('userId: $userId, ')
          ..write('businessId: $businessId, ')
          ..write('type: $type, ')
          ..write('id: $id, ')
          ..write('serverJson: $serverJson, ')
          ..write('localJson: $localJson, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(userId, businessId, type, id, serverJson, localJson, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedRecord &&
          other.userId == this.userId &&
          other.businessId == this.businessId &&
          other.type == this.type &&
          other.id == this.id &&
          other.serverJson == this.serverJson &&
          other.localJson == this.localJson &&
          other.updatedAt == this.updatedAt);
}

class SyncRecordsCompanion extends UpdateCompanion<CachedRecord> {
  final Value<String> userId;
  final Value<String> businessId;
  final Value<String> type;
  final Value<String> id;
  final Value<String?> serverJson;
  final Value<String?> localJson;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const SyncRecordsCompanion({
    this.userId = const Value.absent(),
    this.businessId = const Value.absent(),
    this.type = const Value.absent(),
    this.id = const Value.absent(),
    this.serverJson = const Value.absent(),
    this.localJson = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncRecordsCompanion.insert({
    required String userId,
    required String businessId,
    required String type,
    required String id,
    this.serverJson = const Value.absent(),
    this.localJson = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : userId = Value(userId),
       businessId = Value(businessId),
       type = Value(type),
       id = Value(id),
       updatedAt = Value(updatedAt);
  static Insertable<CachedRecord> custom({
    Expression<String>? userId,
    Expression<String>? businessId,
    Expression<String>? type,
    Expression<String>? id,
    Expression<String>? serverJson,
    Expression<String>? localJson,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (userId != null) 'user_id': userId,
      if (businessId != null) 'business_id': businessId,
      if (type != null) 'type': type,
      if (id != null) 'id': id,
      if (serverJson != null) 'server_json': serverJson,
      if (localJson != null) 'local_json': localJson,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncRecordsCompanion copyWith({
    Value<String>? userId,
    Value<String>? businessId,
    Value<String>? type,
    Value<String>? id,
    Value<String?>? serverJson,
    Value<String?>? localJson,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return SyncRecordsCompanion(
      userId: userId ?? this.userId,
      businessId: businessId ?? this.businessId,
      type: type ?? this.type,
      id: id ?? this.id,
      serverJson: serverJson ?? this.serverJson,
      localJson: localJson ?? this.localJson,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (businessId.present) {
      map['business_id'] = Variable<String>(businessId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (serverJson.present) {
      map['server_json'] = Variable<String>(serverJson.value);
    }
    if (localJson.present) {
      map['local_json'] = Variable<String>(localJson.value);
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
    return (StringBuffer('SyncRecordsCompanion(')
          ..write('userId: $userId, ')
          ..write('businessId: $businessId, ')
          ..write('type: $type, ')
          ..write('id: $id, ')
          ..write('serverJson: $serverJson, ')
          ..write('localJson: $localJson, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncStatesTable extends SyncStates with TableInfo<$SyncStatesTable, SyncCursor> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncStatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _businessIdMeta = const VerificationMeta('businessId');
  @override
  late final GeneratedColumn<String> businessId = GeneratedColumn<String>(
    'business_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _changesCursorMeta = const VerificationMeta('changesCursor');
  @override
  late final GeneratedColumn<String> changesCursor = GeneratedColumn<String>(
    'changes_cursor',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _snapshotCursorMeta = const VerificationMeta('snapshotCursor');
  @override
  late final GeneratedColumn<String> snapshotCursor = GeneratedColumn<String>(
    'snapshot_cursor',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastSyncedAtMeta = const VerificationMeta('lastSyncedAt');
  @override
  late final GeneratedColumn<DateTime> lastSyncedAt = GeneratedColumn<DateTime>(
    'last_synced_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _copyVersionMeta = const VerificationMeta('copyVersion');
  @override
  late final GeneratedColumn<int> copyVersion = GeneratedColumn<int>(
    'copy_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  @override
  List<GeneratedColumn> get $columns => [userId, businessId, changesCursor, snapshotCursor, lastSyncedAt, copyVersion];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_states';
  @override
  VerificationContext validateIntegrity(Insertable<SyncCursor> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta, userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('business_id')) {
      context.handle(_businessIdMeta, businessId.isAcceptableOrUnknown(data['business_id']!, _businessIdMeta));
    } else if (isInserting) {
      context.missing(_businessIdMeta);
    }
    if (data.containsKey('changes_cursor')) {
      context.handle(
        _changesCursorMeta,
        changesCursor.isAcceptableOrUnknown(data['changes_cursor']!, _changesCursorMeta),
      );
    }
    if (data.containsKey('snapshot_cursor')) {
      context.handle(
        _snapshotCursorMeta,
        snapshotCursor.isAcceptableOrUnknown(data['snapshot_cursor']!, _snapshotCursorMeta),
      );
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(_lastSyncedAtMeta, lastSyncedAt.isAcceptableOrUnknown(data['last_synced_at']!, _lastSyncedAtMeta));
    }
    if (data.containsKey('copy_version')) {
      context.handle(_copyVersionMeta, copyVersion.isAcceptableOrUnknown(data['copy_version']!, _copyVersionMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {userId, businessId};
  @override
  SyncCursor map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncCursor(
      userId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}user_id'])!,
      businessId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}business_id'])!,
      changesCursor: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}changes_cursor']),
      snapshotCursor: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}snapshot_cursor']),
      lastSyncedAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}last_synced_at']),
      copyVersion: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}copy_version'])!,
    );
  }

  @override
  $SyncStatesTable createAlias(String alias) {
    return $SyncStatesTable(attachedDatabase, alias);
  }
}

class SyncCursor extends DataClass implements Insertable<SyncCursor> {
  final String userId;
  final String businessId;
  final String? changesCursor;
  final String? snapshotCursor;
  final DateTime? lastSyncedAt;

  /// The [AppDatabase.copyVersion] the copy was downloaded for.
  final int copyVersion;
  const SyncCursor({
    required this.userId,
    required this.businessId,
    this.changesCursor,
    this.snapshotCursor,
    this.lastSyncedAt,
    required this.copyVersion,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['user_id'] = Variable<String>(userId);
    map['business_id'] = Variable<String>(businessId);
    if (!nullToAbsent || changesCursor != null) {
      map['changes_cursor'] = Variable<String>(changesCursor);
    }
    if (!nullToAbsent || snapshotCursor != null) {
      map['snapshot_cursor'] = Variable<String>(snapshotCursor);
    }
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt);
    }
    map['copy_version'] = Variable<int>(copyVersion);
    return map;
  }

  SyncStatesCompanion toCompanion(bool nullToAbsent) {
    return SyncStatesCompanion(
      userId: Value(userId),
      businessId: Value(businessId),
      changesCursor: changesCursor == null && nullToAbsent ? const Value.absent() : Value(changesCursor),
      snapshotCursor: snapshotCursor == null && nullToAbsent ? const Value.absent() : Value(snapshotCursor),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent ? const Value.absent() : Value(lastSyncedAt),
      copyVersion: Value(copyVersion),
    );
  }

  factory SyncCursor.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncCursor(
      userId: serializer.fromJson<String>(json['userId']),
      businessId: serializer.fromJson<String>(json['businessId']),
      changesCursor: serializer.fromJson<String?>(json['changesCursor']),
      snapshotCursor: serializer.fromJson<String?>(json['snapshotCursor']),
      lastSyncedAt: serializer.fromJson<DateTime?>(json['lastSyncedAt']),
      copyVersion: serializer.fromJson<int>(json['copyVersion']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'userId': serializer.toJson<String>(userId),
      'businessId': serializer.toJson<String>(businessId),
      'changesCursor': serializer.toJson<String?>(changesCursor),
      'snapshotCursor': serializer.toJson<String?>(snapshotCursor),
      'lastSyncedAt': serializer.toJson<DateTime?>(lastSyncedAt),
      'copyVersion': serializer.toJson<int>(copyVersion),
    };
  }

  SyncCursor copyWith({
    String? userId,
    String? businessId,
    Value<String?> changesCursor = const Value.absent(),
    Value<String?> snapshotCursor = const Value.absent(),
    Value<DateTime?> lastSyncedAt = const Value.absent(),
    int? copyVersion,
  }) => SyncCursor(
    userId: userId ?? this.userId,
    businessId: businessId ?? this.businessId,
    changesCursor: changesCursor.present ? changesCursor.value : this.changesCursor,
    snapshotCursor: snapshotCursor.present ? snapshotCursor.value : this.snapshotCursor,
    lastSyncedAt: lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
    copyVersion: copyVersion ?? this.copyVersion,
  );
  SyncCursor copyWithCompanion(SyncStatesCompanion data) {
    return SyncCursor(
      userId: data.userId.present ? data.userId.value : this.userId,
      businessId: data.businessId.present ? data.businessId.value : this.businessId,
      changesCursor: data.changesCursor.present ? data.changesCursor.value : this.changesCursor,
      snapshotCursor: data.snapshotCursor.present ? data.snapshotCursor.value : this.snapshotCursor,
      lastSyncedAt: data.lastSyncedAt.present ? data.lastSyncedAt.value : this.lastSyncedAt,
      copyVersion: data.copyVersion.present ? data.copyVersion.value : this.copyVersion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncCursor(')
          ..write('userId: $userId, ')
          ..write('businessId: $businessId, ')
          ..write('changesCursor: $changesCursor, ')
          ..write('snapshotCursor: $snapshotCursor, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('copyVersion: $copyVersion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(userId, businessId, changesCursor, snapshotCursor, lastSyncedAt, copyVersion);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncCursor &&
          other.userId == this.userId &&
          other.businessId == this.businessId &&
          other.changesCursor == this.changesCursor &&
          other.snapshotCursor == this.snapshotCursor &&
          other.lastSyncedAt == this.lastSyncedAt &&
          other.copyVersion == this.copyVersion);
}

class SyncStatesCompanion extends UpdateCompanion<SyncCursor> {
  final Value<String> userId;
  final Value<String> businessId;
  final Value<String?> changesCursor;
  final Value<String?> snapshotCursor;
  final Value<DateTime?> lastSyncedAt;
  final Value<int> copyVersion;
  final Value<int> rowid;
  const SyncStatesCompanion({
    this.userId = const Value.absent(),
    this.businessId = const Value.absent(),
    this.changesCursor = const Value.absent(),
    this.snapshotCursor = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.copyVersion = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncStatesCompanion.insert({
    required String userId,
    required String businessId,
    this.changesCursor = const Value.absent(),
    this.snapshotCursor = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.copyVersion = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : userId = Value(userId),
       businessId = Value(businessId);
  static Insertable<SyncCursor> custom({
    Expression<String>? userId,
    Expression<String>? businessId,
    Expression<String>? changesCursor,
    Expression<String>? snapshotCursor,
    Expression<DateTime>? lastSyncedAt,
    Expression<int>? copyVersion,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (userId != null) 'user_id': userId,
      if (businessId != null) 'business_id': businessId,
      if (changesCursor != null) 'changes_cursor': changesCursor,
      if (snapshotCursor != null) 'snapshot_cursor': snapshotCursor,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (copyVersion != null) 'copy_version': copyVersion,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncStatesCompanion copyWith({
    Value<String>? userId,
    Value<String>? businessId,
    Value<String?>? changesCursor,
    Value<String?>? snapshotCursor,
    Value<DateTime?>? lastSyncedAt,
    Value<int>? copyVersion,
    Value<int>? rowid,
  }) {
    return SyncStatesCompanion(
      userId: userId ?? this.userId,
      businessId: businessId ?? this.businessId,
      changesCursor: changesCursor ?? this.changesCursor,
      snapshotCursor: snapshotCursor ?? this.snapshotCursor,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      copyVersion: copyVersion ?? this.copyVersion,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (businessId.present) {
      map['business_id'] = Variable<String>(businessId.value);
    }
    if (changesCursor.present) {
      map['changes_cursor'] = Variable<String>(changesCursor.value);
    }
    if (snapshotCursor.present) {
      map['snapshot_cursor'] = Variable<String>(snapshotCursor.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt.value);
    }
    if (copyVersion.present) {
      map['copy_version'] = Variable<int>(copyVersion.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncStatesCompanion(')
          ..write('userId: $userId, ')
          ..write('businessId: $businessId, ')
          ..write('changesCursor: $changesCursor, ')
          ..write('snapshotCursor: $snapshotCursor, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('copyVersion: $copyVersion, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncCommandQueueTable extends SyncCommandQueue with TableInfo<$SyncCommandQueueTable, QueuedCommand> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncCommandQueueTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _seqMeta = const VerificationMeta('seq');
  @override
  late final GeneratedColumn<int> seq = GeneratedColumn<int>(
    'seq',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _businessIdMeta = const VerificationMeta('businessId');
  @override
  late final GeneratedColumn<String> businessId = GeneratedColumn<String>(
    'business_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _clientCommandIdMeta = const VerificationMeta('clientCommandId');
  @override
  late final GeneratedColumn<String> clientCommandId = GeneratedColumn<String>(
    'client_command_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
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
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta('payloadJson');
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expectedVersionMeta = const VerificationMeta('expectedVersion');
  @override
  late final GeneratedColumn<int> expectedVersion = GeneratedColumn<int>(
    'expected_version',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _occurredAtMeta = const VerificationMeta('occurredAt');
  @override
  late final GeneratedColumn<DateTime> occurredAt = GeneratedColumn<DateTime>(
    'occurred_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetTypeMeta = const VerificationMeta('targetType');
  @override
  late final GeneratedColumn<String> targetType = GeneratedColumn<String>(
    'target_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _targetIdMeta = const VerificationMeta('targetId');
  @override
  late final GeneratedColumn<String> targetId = GeneratedColumn<String>(
    'target_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _errorCodeMeta = const VerificationMeta('errorCode');
  @override
  late final GeneratedColumn<String> errorCode = GeneratedColumn<String>(
    'error_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _errorMessageMeta = const VerificationMeta('errorMessage');
  @override
  late final GeneratedColumn<String> errorMessage = GeneratedColumn<String>(
    'error_message',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    seq,
    userId,
    businessId,
    clientCommandId,
    type,
    payloadJson,
    expectedVersion,
    occurredAt,
    targetType,
    targetId,
    label,
    status,
    errorCode,
    errorMessage,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_command_queue';
  @override
  VerificationContext validateIntegrity(Insertable<QueuedCommand> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('seq')) {
      context.handle(_seqMeta, seq.isAcceptableOrUnknown(data['seq']!, _seqMeta));
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta, userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('business_id')) {
      context.handle(_businessIdMeta, businessId.isAcceptableOrUnknown(data['business_id']!, _businessIdMeta));
    } else if (isInserting) {
      context.missing(_businessIdMeta);
    }
    if (data.containsKey('client_command_id')) {
      context.handle(
        _clientCommandIdMeta,
        clientCommandId.isAcceptableOrUnknown(data['client_command_id']!, _clientCommandIdMeta),
      );
    } else if (isInserting) {
      context.missing(_clientCommandIdMeta);
    }
    if (data.containsKey('type')) {
      context.handle(_typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(_payloadJsonMeta, payloadJson.isAcceptableOrUnknown(data['payload_json']!, _payloadJsonMeta));
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('expected_version')) {
      context.handle(
        _expectedVersionMeta,
        expectedVersion.isAcceptableOrUnknown(data['expected_version']!, _expectedVersionMeta),
      );
    }
    if (data.containsKey('occurred_at')) {
      context.handle(_occurredAtMeta, occurredAt.isAcceptableOrUnknown(data['occurred_at']!, _occurredAtMeta));
    } else if (isInserting) {
      context.missing(_occurredAtMeta);
    }
    if (data.containsKey('target_type')) {
      context.handle(_targetTypeMeta, targetType.isAcceptableOrUnknown(data['target_type']!, _targetTypeMeta));
    }
    if (data.containsKey('target_id')) {
      context.handle(_targetIdMeta, targetId.isAcceptableOrUnknown(data['target_id']!, _targetIdMeta));
    }
    if (data.containsKey('label')) {
      context.handle(_labelMeta, label.isAcceptableOrUnknown(data['label']!, _labelMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta, status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('error_code')) {
      context.handle(_errorCodeMeta, errorCode.isAcceptableOrUnknown(data['error_code']!, _errorCodeMeta));
    }
    if (data.containsKey('error_message')) {
      context.handle(_errorMessageMeta, errorMessage.isAcceptableOrUnknown(data['error_message']!, _errorMessageMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {seq};
  @override
  QueuedCommand map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return QueuedCommand(
      seq: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}seq'])!,
      userId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}user_id'])!,
      businessId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}business_id'])!,
      clientCommandId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_command_id'],
      )!,
      type: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      payloadJson: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}payload_json'])!,
      expectedVersion: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}expected_version']),
      occurredAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}occurred_at'])!,
      targetType: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}target_type']),
      targetId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}target_id']),
      label: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}label'])!,
      status: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      errorCode: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}error_code']),
      errorMessage: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}error_message']),
    );
  }

  @override
  $SyncCommandQueueTable createAlias(String alias) {
    return $SyncCommandQueueTable(attachedDatabase, alias);
  }
}

class QueuedCommand extends DataClass implements Insertable<QueuedCommand> {
  final int seq;
  final String userId;
  final String businessId;
  final String clientCommandId;

  /// `ORDER_DRAFT_CREATE`, `DISPATCH_CONFIRM`, …
  final String type;
  final String payloadJson;
  final int? expectedVersion;
  final DateTime occurredAt;

  /// The record the command creates or changes, when it is one the app caches.
  final String? targetType;
  final String? targetId;

  /// What the user sees for it while it waits, e.g. the customer's name.
  final String label;

  /// `PENDING`, `REJECTED` or `CONFLICT` (accepted ones are removed).
  final String status;
  final String? errorCode;
  final String? errorMessage;
  const QueuedCommand({
    required this.seq,
    required this.userId,
    required this.businessId,
    required this.clientCommandId,
    required this.type,
    required this.payloadJson,
    this.expectedVersion,
    required this.occurredAt,
    this.targetType,
    this.targetId,
    required this.label,
    required this.status,
    this.errorCode,
    this.errorMessage,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['seq'] = Variable<int>(seq);
    map['user_id'] = Variable<String>(userId);
    map['business_id'] = Variable<String>(businessId);
    map['client_command_id'] = Variable<String>(clientCommandId);
    map['type'] = Variable<String>(type);
    map['payload_json'] = Variable<String>(payloadJson);
    if (!nullToAbsent || expectedVersion != null) {
      map['expected_version'] = Variable<int>(expectedVersion);
    }
    map['occurred_at'] = Variable<DateTime>(occurredAt);
    if (!nullToAbsent || targetType != null) {
      map['target_type'] = Variable<String>(targetType);
    }
    if (!nullToAbsent || targetId != null) {
      map['target_id'] = Variable<String>(targetId);
    }
    map['label'] = Variable<String>(label);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || errorCode != null) {
      map['error_code'] = Variable<String>(errorCode);
    }
    if (!nullToAbsent || errorMessage != null) {
      map['error_message'] = Variable<String>(errorMessage);
    }
    return map;
  }

  SyncCommandQueueCompanion toCompanion(bool nullToAbsent) {
    return SyncCommandQueueCompanion(
      seq: Value(seq),
      userId: Value(userId),
      businessId: Value(businessId),
      clientCommandId: Value(clientCommandId),
      type: Value(type),
      payloadJson: Value(payloadJson),
      expectedVersion: expectedVersion == null && nullToAbsent ? const Value.absent() : Value(expectedVersion),
      occurredAt: Value(occurredAt),
      targetType: targetType == null && nullToAbsent ? const Value.absent() : Value(targetType),
      targetId: targetId == null && nullToAbsent ? const Value.absent() : Value(targetId),
      label: Value(label),
      status: Value(status),
      errorCode: errorCode == null && nullToAbsent ? const Value.absent() : Value(errorCode),
      errorMessage: errorMessage == null && nullToAbsent ? const Value.absent() : Value(errorMessage),
    );
  }

  factory QueuedCommand.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return QueuedCommand(
      seq: serializer.fromJson<int>(json['seq']),
      userId: serializer.fromJson<String>(json['userId']),
      businessId: serializer.fromJson<String>(json['businessId']),
      clientCommandId: serializer.fromJson<String>(json['clientCommandId']),
      type: serializer.fromJson<String>(json['type']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      expectedVersion: serializer.fromJson<int?>(json['expectedVersion']),
      occurredAt: serializer.fromJson<DateTime>(json['occurredAt']),
      targetType: serializer.fromJson<String?>(json['targetType']),
      targetId: serializer.fromJson<String?>(json['targetId']),
      label: serializer.fromJson<String>(json['label']),
      status: serializer.fromJson<String>(json['status']),
      errorCode: serializer.fromJson<String?>(json['errorCode']),
      errorMessage: serializer.fromJson<String?>(json['errorMessage']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'seq': serializer.toJson<int>(seq),
      'userId': serializer.toJson<String>(userId),
      'businessId': serializer.toJson<String>(businessId),
      'clientCommandId': serializer.toJson<String>(clientCommandId),
      'type': serializer.toJson<String>(type),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'expectedVersion': serializer.toJson<int?>(expectedVersion),
      'occurredAt': serializer.toJson<DateTime>(occurredAt),
      'targetType': serializer.toJson<String?>(targetType),
      'targetId': serializer.toJson<String?>(targetId),
      'label': serializer.toJson<String>(label),
      'status': serializer.toJson<String>(status),
      'errorCode': serializer.toJson<String?>(errorCode),
      'errorMessage': serializer.toJson<String?>(errorMessage),
    };
  }

  QueuedCommand copyWith({
    int? seq,
    String? userId,
    String? businessId,
    String? clientCommandId,
    String? type,
    String? payloadJson,
    Value<int?> expectedVersion = const Value.absent(),
    DateTime? occurredAt,
    Value<String?> targetType = const Value.absent(),
    Value<String?> targetId = const Value.absent(),
    String? label,
    String? status,
    Value<String?> errorCode = const Value.absent(),
    Value<String?> errorMessage = const Value.absent(),
  }) => QueuedCommand(
    seq: seq ?? this.seq,
    userId: userId ?? this.userId,
    businessId: businessId ?? this.businessId,
    clientCommandId: clientCommandId ?? this.clientCommandId,
    type: type ?? this.type,
    payloadJson: payloadJson ?? this.payloadJson,
    expectedVersion: expectedVersion.present ? expectedVersion.value : this.expectedVersion,
    occurredAt: occurredAt ?? this.occurredAt,
    targetType: targetType.present ? targetType.value : this.targetType,
    targetId: targetId.present ? targetId.value : this.targetId,
    label: label ?? this.label,
    status: status ?? this.status,
    errorCode: errorCode.present ? errorCode.value : this.errorCode,
    errorMessage: errorMessage.present ? errorMessage.value : this.errorMessage,
  );
  QueuedCommand copyWithCompanion(SyncCommandQueueCompanion data) {
    return QueuedCommand(
      seq: data.seq.present ? data.seq.value : this.seq,
      userId: data.userId.present ? data.userId.value : this.userId,
      businessId: data.businessId.present ? data.businessId.value : this.businessId,
      clientCommandId: data.clientCommandId.present ? data.clientCommandId.value : this.clientCommandId,
      type: data.type.present ? data.type.value : this.type,
      payloadJson: data.payloadJson.present ? data.payloadJson.value : this.payloadJson,
      expectedVersion: data.expectedVersion.present ? data.expectedVersion.value : this.expectedVersion,
      occurredAt: data.occurredAt.present ? data.occurredAt.value : this.occurredAt,
      targetType: data.targetType.present ? data.targetType.value : this.targetType,
      targetId: data.targetId.present ? data.targetId.value : this.targetId,
      label: data.label.present ? data.label.value : this.label,
      status: data.status.present ? data.status.value : this.status,
      errorCode: data.errorCode.present ? data.errorCode.value : this.errorCode,
      errorMessage: data.errorMessage.present ? data.errorMessage.value : this.errorMessage,
    );
  }

  @override
  String toString() {
    return (StringBuffer('QueuedCommand(')
          ..write('seq: $seq, ')
          ..write('userId: $userId, ')
          ..write('businessId: $businessId, ')
          ..write('clientCommandId: $clientCommandId, ')
          ..write('type: $type, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('expectedVersion: $expectedVersion, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('targetType: $targetType, ')
          ..write('targetId: $targetId, ')
          ..write('label: $label, ')
          ..write('status: $status, ')
          ..write('errorCode: $errorCode, ')
          ..write('errorMessage: $errorMessage')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    seq,
    userId,
    businessId,
    clientCommandId,
    type,
    payloadJson,
    expectedVersion,
    occurredAt,
    targetType,
    targetId,
    label,
    status,
    errorCode,
    errorMessage,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is QueuedCommand &&
          other.seq == this.seq &&
          other.userId == this.userId &&
          other.businessId == this.businessId &&
          other.clientCommandId == this.clientCommandId &&
          other.type == this.type &&
          other.payloadJson == this.payloadJson &&
          other.expectedVersion == this.expectedVersion &&
          other.occurredAt == this.occurredAt &&
          other.targetType == this.targetType &&
          other.targetId == this.targetId &&
          other.label == this.label &&
          other.status == this.status &&
          other.errorCode == this.errorCode &&
          other.errorMessage == this.errorMessage);
}

class SyncCommandQueueCompanion extends UpdateCompanion<QueuedCommand> {
  final Value<int> seq;
  final Value<String> userId;
  final Value<String> businessId;
  final Value<String> clientCommandId;
  final Value<String> type;
  final Value<String> payloadJson;
  final Value<int?> expectedVersion;
  final Value<DateTime> occurredAt;
  final Value<String?> targetType;
  final Value<String?> targetId;
  final Value<String> label;
  final Value<String> status;
  final Value<String?> errorCode;
  final Value<String?> errorMessage;
  const SyncCommandQueueCompanion({
    this.seq = const Value.absent(),
    this.userId = const Value.absent(),
    this.businessId = const Value.absent(),
    this.clientCommandId = const Value.absent(),
    this.type = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.expectedVersion = const Value.absent(),
    this.occurredAt = const Value.absent(),
    this.targetType = const Value.absent(),
    this.targetId = const Value.absent(),
    this.label = const Value.absent(),
    this.status = const Value.absent(),
    this.errorCode = const Value.absent(),
    this.errorMessage = const Value.absent(),
  });
  SyncCommandQueueCompanion.insert({
    this.seq = const Value.absent(),
    required String userId,
    required String businessId,
    required String clientCommandId,
    required String type,
    required String payloadJson,
    this.expectedVersion = const Value.absent(),
    required DateTime occurredAt,
    this.targetType = const Value.absent(),
    this.targetId = const Value.absent(),
    this.label = const Value.absent(),
    required String status,
    this.errorCode = const Value.absent(),
    this.errorMessage = const Value.absent(),
  }) : userId = Value(userId),
       businessId = Value(businessId),
       clientCommandId = Value(clientCommandId),
       type = Value(type),
       payloadJson = Value(payloadJson),
       occurredAt = Value(occurredAt),
       status = Value(status);
  static Insertable<QueuedCommand> custom({
    Expression<int>? seq,
    Expression<String>? userId,
    Expression<String>? businessId,
    Expression<String>? clientCommandId,
    Expression<String>? type,
    Expression<String>? payloadJson,
    Expression<int>? expectedVersion,
    Expression<DateTime>? occurredAt,
    Expression<String>? targetType,
    Expression<String>? targetId,
    Expression<String>? label,
    Expression<String>? status,
    Expression<String>? errorCode,
    Expression<String>? errorMessage,
  }) {
    return RawValuesInsertable({
      if (seq != null) 'seq': seq,
      if (userId != null) 'user_id': userId,
      if (businessId != null) 'business_id': businessId,
      if (clientCommandId != null) 'client_command_id': clientCommandId,
      if (type != null) 'type': type,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (expectedVersion != null) 'expected_version': expectedVersion,
      if (occurredAt != null) 'occurred_at': occurredAt,
      if (targetType != null) 'target_type': targetType,
      if (targetId != null) 'target_id': targetId,
      if (label != null) 'label': label,
      if (status != null) 'status': status,
      if (errorCode != null) 'error_code': errorCode,
      if (errorMessage != null) 'error_message': errorMessage,
    });
  }

  SyncCommandQueueCompanion copyWith({
    Value<int>? seq,
    Value<String>? userId,
    Value<String>? businessId,
    Value<String>? clientCommandId,
    Value<String>? type,
    Value<String>? payloadJson,
    Value<int?>? expectedVersion,
    Value<DateTime>? occurredAt,
    Value<String?>? targetType,
    Value<String?>? targetId,
    Value<String>? label,
    Value<String>? status,
    Value<String?>? errorCode,
    Value<String?>? errorMessage,
  }) {
    return SyncCommandQueueCompanion(
      seq: seq ?? this.seq,
      userId: userId ?? this.userId,
      businessId: businessId ?? this.businessId,
      clientCommandId: clientCommandId ?? this.clientCommandId,
      type: type ?? this.type,
      payloadJson: payloadJson ?? this.payloadJson,
      expectedVersion: expectedVersion ?? this.expectedVersion,
      occurredAt: occurredAt ?? this.occurredAt,
      targetType: targetType ?? this.targetType,
      targetId: targetId ?? this.targetId,
      label: label ?? this.label,
      status: status ?? this.status,
      errorCode: errorCode ?? this.errorCode,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (seq.present) {
      map['seq'] = Variable<int>(seq.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (businessId.present) {
      map['business_id'] = Variable<String>(businessId.value);
    }
    if (clientCommandId.present) {
      map['client_command_id'] = Variable<String>(clientCommandId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (expectedVersion.present) {
      map['expected_version'] = Variable<int>(expectedVersion.value);
    }
    if (occurredAt.present) {
      map['occurred_at'] = Variable<DateTime>(occurredAt.value);
    }
    if (targetType.present) {
      map['target_type'] = Variable<String>(targetType.value);
    }
    if (targetId.present) {
      map['target_id'] = Variable<String>(targetId.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (errorCode.present) {
      map['error_code'] = Variable<String>(errorCode.value);
    }
    if (errorMessage.present) {
      map['error_message'] = Variable<String>(errorMessage.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncCommandQueueCompanion(')
          ..write('seq: $seq, ')
          ..write('userId: $userId, ')
          ..write('businessId: $businessId, ')
          ..write('clientCommandId: $clientCommandId, ')
          ..write('type: $type, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('expectedVersion: $expectedVersion, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('targetType: $targetType, ')
          ..write('targetId: $targetId, ')
          ..write('label: $label, ')
          ..write('status: $status, ')
          ..write('errorCode: $errorCode, ')
          ..write('errorMessage: $errorMessage')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $DraftsTable drafts = $DraftsTable(this);
  late final $CacheEntriesTable cacheEntries = $CacheEntriesTable(this);
  late final $SyncRecordsTable syncRecords = $SyncRecordsTable(this);
  late final $SyncStatesTable syncStates = $SyncStatesTable(this);
  late final $SyncCommandQueueTable syncCommandQueue = $SyncCommandQueueTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables => allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [drafts, cacheEntries, syncRecords, syncStates, syncCommandQueue];
  @override
  DriftDatabaseOptions get options => const DriftDatabaseOptions(storeDateTimeAsText: true);
}

typedef $$DraftsTableCreateCompanionBuilder =
    DraftsCompanion Function({
      required String id,
      required String userId,
      required String businessId,
      required String kind,
      required String payloadJson,
      Value<String?> commandKeyJson,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$DraftsTableUpdateCompanionBuilder =
    DraftsCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> businessId,
      Value<String> kind,
      Value<String> payloadJson,
      Value<String?> commandKeyJson,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$DraftsTableFilterComposer extends Composer<_$AppDatabase, $DraftsTable> {
  $$DraftsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get businessId =>
      $composableBuilder(column: $table.businessId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get kind => $composableBuilder(column: $table.kind, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payloadJson =>
      $composableBuilder(column: $table.payloadJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get commandKeyJson =>
      $composableBuilder(column: $table.commandKeyJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$DraftsTableOrderingComposer extends Composer<_$AppDatabase, $DraftsTable> {
  $$DraftsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get businessId =>
      $composableBuilder(column: $table.businessId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payloadJson =>
      $composableBuilder(column: $table.payloadJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get commandKeyJson =>
      $composableBuilder(column: $table.commandKeyJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$DraftsTableAnnotationComposer extends Composer<_$AppDatabase, $DraftsTable> {
  $$DraftsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId => $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get businessId => $composableBuilder(column: $table.businessId, builder: (column) => column);

  GeneratedColumn<String> get kind => $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get payloadJson =>
      $composableBuilder(column: $table.payloadJson, builder: (column) => column);

  GeneratedColumn<String> get commandKeyJson =>
      $composableBuilder(column: $table.commandKeyJson, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt => $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt => $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$DraftsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DraftsTable,
          Draft,
          $$DraftsTableFilterComposer,
          $$DraftsTableOrderingComposer,
          $$DraftsTableAnnotationComposer,
          $$DraftsTableCreateCompanionBuilder,
          $$DraftsTableUpdateCompanionBuilder,
          (Draft, BaseReferences<_$AppDatabase, $DraftsTable, Draft>),
          Draft,
          PrefetchHooks Function()
        > {
  $$DraftsTableTableManager(_$AppDatabase db, $DraftsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$DraftsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$DraftsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$DraftsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> businessId = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<String?> commandKeyJson = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DraftsCompanion(
                id: id,
                userId: userId,
                businessId: businessId,
                kind: kind,
                payloadJson: payloadJson,
                commandKeyJson: commandKeyJson,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String businessId,
                required String kind,
                required String payloadJson,
                Value<String?> commandKeyJson = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => DraftsCompanion.insert(
                id: id,
                userId: userId,
                businessId: businessId,
                kind: kind,
                payloadJson: payloadJson,
                commandKeyJson: commandKeyJson,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0.map((e) => (e.readTable(table), BaseReferences(db, table, e))).toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DraftsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DraftsTable,
      Draft,
      $$DraftsTableFilterComposer,
      $$DraftsTableOrderingComposer,
      $$DraftsTableAnnotationComposer,
      $$DraftsTableCreateCompanionBuilder,
      $$DraftsTableUpdateCompanionBuilder,
      (Draft, BaseReferences<_$AppDatabase, $DraftsTable, Draft>),
      Draft,
      PrefetchHooks Function()
    >;
typedef $$CacheEntriesTableCreateCompanionBuilder =
    CacheEntriesCompanion Function({
      required String userId,
      required String businessId,
      required String cacheKey,
      required String json,
      required DateTime fetchedAt,
      Value<int> rowid,
    });
typedef $$CacheEntriesTableUpdateCompanionBuilder =
    CacheEntriesCompanion Function({
      Value<String> userId,
      Value<String> businessId,
      Value<String> cacheKey,
      Value<String> json,
      Value<DateTime> fetchedAt,
      Value<int> rowid,
    });

class $$CacheEntriesTableFilterComposer extends Composer<_$AppDatabase, $CacheEntriesTable> {
  $$CacheEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get businessId =>
      $composableBuilder(column: $table.businessId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cacheKey =>
      $composableBuilder(column: $table.cacheKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get json => $composableBuilder(column: $table.json, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get fetchedAt =>
      $composableBuilder(column: $table.fetchedAt, builder: (column) => ColumnFilters(column));
}

class $$CacheEntriesTableOrderingComposer extends Composer<_$AppDatabase, $CacheEntriesTable> {
  $$CacheEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get businessId =>
      $composableBuilder(column: $table.businessId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cacheKey =>
      $composableBuilder(column: $table.cacheKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get json =>
      $composableBuilder(column: $table.json, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get fetchedAt =>
      $composableBuilder(column: $table.fetchedAt, builder: (column) => ColumnOrderings(column));
}

class $$CacheEntriesTableAnnotationComposer extends Composer<_$AppDatabase, $CacheEntriesTable> {
  $$CacheEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get userId => $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get businessId => $composableBuilder(column: $table.businessId, builder: (column) => column);

  GeneratedColumn<String> get cacheKey => $composableBuilder(column: $table.cacheKey, builder: (column) => column);

  GeneratedColumn<String> get json => $composableBuilder(column: $table.json, builder: (column) => column);

  GeneratedColumn<DateTime> get fetchedAt => $composableBuilder(column: $table.fetchedAt, builder: (column) => column);
}

class $$CacheEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CacheEntriesTable,
          CacheEntry,
          $$CacheEntriesTableFilterComposer,
          $$CacheEntriesTableOrderingComposer,
          $$CacheEntriesTableAnnotationComposer,
          $$CacheEntriesTableCreateCompanionBuilder,
          $$CacheEntriesTableUpdateCompanionBuilder,
          (CacheEntry, BaseReferences<_$AppDatabase, $CacheEntriesTable, CacheEntry>),
          CacheEntry,
          PrefetchHooks Function()
        > {
  $$CacheEntriesTableTableManager(_$AppDatabase db, $CacheEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$CacheEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$CacheEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$CacheEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> userId = const Value.absent(),
                Value<String> businessId = const Value.absent(),
                Value<String> cacheKey = const Value.absent(),
                Value<String> json = const Value.absent(),
                Value<DateTime> fetchedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CacheEntriesCompanion(
                userId: userId,
                businessId: businessId,
                cacheKey: cacheKey,
                json: json,
                fetchedAt: fetchedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String userId,
                required String businessId,
                required String cacheKey,
                required String json,
                required DateTime fetchedAt,
                Value<int> rowid = const Value.absent(),
              }) => CacheEntriesCompanion.insert(
                userId: userId,
                businessId: businessId,
                cacheKey: cacheKey,
                json: json,
                fetchedAt: fetchedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0.map((e) => (e.readTable(table), BaseReferences(db, table, e))).toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CacheEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CacheEntriesTable,
      CacheEntry,
      $$CacheEntriesTableFilterComposer,
      $$CacheEntriesTableOrderingComposer,
      $$CacheEntriesTableAnnotationComposer,
      $$CacheEntriesTableCreateCompanionBuilder,
      $$CacheEntriesTableUpdateCompanionBuilder,
      (CacheEntry, BaseReferences<_$AppDatabase, $CacheEntriesTable, CacheEntry>),
      CacheEntry,
      PrefetchHooks Function()
    >;
typedef $$SyncRecordsTableCreateCompanionBuilder =
    SyncRecordsCompanion Function({
      required String userId,
      required String businessId,
      required String type,
      required String id,
      Value<String?> serverJson,
      Value<String?> localJson,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$SyncRecordsTableUpdateCompanionBuilder =
    SyncRecordsCompanion Function({
      Value<String> userId,
      Value<String> businessId,
      Value<String> type,
      Value<String> id,
      Value<String?> serverJson,
      Value<String?> localJson,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$SyncRecordsTableFilterComposer extends Composer<_$AppDatabase, $SyncRecordsTable> {
  $$SyncRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get businessId =>
      $composableBuilder(column: $table.businessId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get serverJson =>
      $composableBuilder(column: $table.serverJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get localJson =>
      $composableBuilder(column: $table.localJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$SyncRecordsTableOrderingComposer extends Composer<_$AppDatabase, $SyncRecordsTable> {
  $$SyncRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get businessId =>
      $composableBuilder(column: $table.businessId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get serverJson =>
      $composableBuilder(column: $table.serverJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get localJson =>
      $composableBuilder(column: $table.localJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$SyncRecordsTableAnnotationComposer extends Composer<_$AppDatabase, $SyncRecordsTable> {
  $$SyncRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get userId => $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get businessId => $composableBuilder(column: $table.businessId, builder: (column) => column);

  GeneratedColumn<String> get type => $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get serverJson => $composableBuilder(column: $table.serverJson, builder: (column) => column);

  GeneratedColumn<String> get localJson => $composableBuilder(column: $table.localJson, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt => $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$SyncRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncRecordsTable,
          CachedRecord,
          $$SyncRecordsTableFilterComposer,
          $$SyncRecordsTableOrderingComposer,
          $$SyncRecordsTableAnnotationComposer,
          $$SyncRecordsTableCreateCompanionBuilder,
          $$SyncRecordsTableUpdateCompanionBuilder,
          (CachedRecord, BaseReferences<_$AppDatabase, $SyncRecordsTable, CachedRecord>),
          CachedRecord,
          PrefetchHooks Function()
        > {
  $$SyncRecordsTableTableManager(_$AppDatabase db, $SyncRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$SyncRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$SyncRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$SyncRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> userId = const Value.absent(),
                Value<String> businessId = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String?> serverJson = const Value.absent(),
                Value<String?> localJson = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncRecordsCompanion(
                userId: userId,
                businessId: businessId,
                type: type,
                id: id,
                serverJson: serverJson,
                localJson: localJson,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String userId,
                required String businessId,
                required String type,
                required String id,
                Value<String?> serverJson = const Value.absent(),
                Value<String?> localJson = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => SyncRecordsCompanion.insert(
                userId: userId,
                businessId: businessId,
                type: type,
                id: id,
                serverJson: serverJson,
                localJson: localJson,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0.map((e) => (e.readTable(table), BaseReferences(db, table, e))).toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncRecordsTable,
      CachedRecord,
      $$SyncRecordsTableFilterComposer,
      $$SyncRecordsTableOrderingComposer,
      $$SyncRecordsTableAnnotationComposer,
      $$SyncRecordsTableCreateCompanionBuilder,
      $$SyncRecordsTableUpdateCompanionBuilder,
      (CachedRecord, BaseReferences<_$AppDatabase, $SyncRecordsTable, CachedRecord>),
      CachedRecord,
      PrefetchHooks Function()
    >;
typedef $$SyncStatesTableCreateCompanionBuilder =
    SyncStatesCompanion Function({
      required String userId,
      required String businessId,
      Value<String?> changesCursor,
      Value<String?> snapshotCursor,
      Value<DateTime?> lastSyncedAt,
      Value<int> copyVersion,
      Value<int> rowid,
    });
typedef $$SyncStatesTableUpdateCompanionBuilder =
    SyncStatesCompanion Function({
      Value<String> userId,
      Value<String> businessId,
      Value<String?> changesCursor,
      Value<String?> snapshotCursor,
      Value<DateTime?> lastSyncedAt,
      Value<int> copyVersion,
      Value<int> rowid,
    });

class $$SyncStatesTableFilterComposer extends Composer<_$AppDatabase, $SyncStatesTable> {
  $$SyncStatesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get businessId =>
      $composableBuilder(column: $table.businessId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get changesCursor =>
      $composableBuilder(column: $table.changesCursor, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get snapshotCursor =>
      $composableBuilder(column: $table.snapshotCursor, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastSyncedAt =>
      $composableBuilder(column: $table.lastSyncedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get copyVersion =>
      $composableBuilder(column: $table.copyVersion, builder: (column) => ColumnFilters(column));
}

class $$SyncStatesTableOrderingComposer extends Composer<_$AppDatabase, $SyncStatesTable> {
  $$SyncStatesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get businessId =>
      $composableBuilder(column: $table.businessId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get changesCursor =>
      $composableBuilder(column: $table.changesCursor, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get snapshotCursor =>
      $composableBuilder(column: $table.snapshotCursor, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastSyncedAt =>
      $composableBuilder(column: $table.lastSyncedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get copyVersion =>
      $composableBuilder(column: $table.copyVersion, builder: (column) => ColumnOrderings(column));
}

class $$SyncStatesTableAnnotationComposer extends Composer<_$AppDatabase, $SyncStatesTable> {
  $$SyncStatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get userId => $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get businessId => $composableBuilder(column: $table.businessId, builder: (column) => column);

  GeneratedColumn<String> get changesCursor =>
      $composableBuilder(column: $table.changesCursor, builder: (column) => column);

  GeneratedColumn<String> get snapshotCursor =>
      $composableBuilder(column: $table.snapshotCursor, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSyncedAt =>
      $composableBuilder(column: $table.lastSyncedAt, builder: (column) => column);

  GeneratedColumn<int> get copyVersion => $composableBuilder(column: $table.copyVersion, builder: (column) => column);
}

class $$SyncStatesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncStatesTable,
          SyncCursor,
          $$SyncStatesTableFilterComposer,
          $$SyncStatesTableOrderingComposer,
          $$SyncStatesTableAnnotationComposer,
          $$SyncStatesTableCreateCompanionBuilder,
          $$SyncStatesTableUpdateCompanionBuilder,
          (SyncCursor, BaseReferences<_$AppDatabase, $SyncStatesTable, SyncCursor>),
          SyncCursor,
          PrefetchHooks Function()
        > {
  $$SyncStatesTableTableManager(_$AppDatabase db, $SyncStatesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$SyncStatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$SyncStatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$SyncStatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> userId = const Value.absent(),
                Value<String> businessId = const Value.absent(),
                Value<String?> changesCursor = const Value.absent(),
                Value<String?> snapshotCursor = const Value.absent(),
                Value<DateTime?> lastSyncedAt = const Value.absent(),
                Value<int> copyVersion = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncStatesCompanion(
                userId: userId,
                businessId: businessId,
                changesCursor: changesCursor,
                snapshotCursor: snapshotCursor,
                lastSyncedAt: lastSyncedAt,
                copyVersion: copyVersion,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String userId,
                required String businessId,
                Value<String?> changesCursor = const Value.absent(),
                Value<String?> snapshotCursor = const Value.absent(),
                Value<DateTime?> lastSyncedAt = const Value.absent(),
                Value<int> copyVersion = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncStatesCompanion.insert(
                userId: userId,
                businessId: businessId,
                changesCursor: changesCursor,
                snapshotCursor: snapshotCursor,
                lastSyncedAt: lastSyncedAt,
                copyVersion: copyVersion,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0.map((e) => (e.readTable(table), BaseReferences(db, table, e))).toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncStatesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncStatesTable,
      SyncCursor,
      $$SyncStatesTableFilterComposer,
      $$SyncStatesTableOrderingComposer,
      $$SyncStatesTableAnnotationComposer,
      $$SyncStatesTableCreateCompanionBuilder,
      $$SyncStatesTableUpdateCompanionBuilder,
      (SyncCursor, BaseReferences<_$AppDatabase, $SyncStatesTable, SyncCursor>),
      SyncCursor,
      PrefetchHooks Function()
    >;
typedef $$SyncCommandQueueTableCreateCompanionBuilder =
    SyncCommandQueueCompanion Function({
      Value<int> seq,
      required String userId,
      required String businessId,
      required String clientCommandId,
      required String type,
      required String payloadJson,
      Value<int?> expectedVersion,
      required DateTime occurredAt,
      Value<String?> targetType,
      Value<String?> targetId,
      Value<String> label,
      required String status,
      Value<String?> errorCode,
      Value<String?> errorMessage,
    });
typedef $$SyncCommandQueueTableUpdateCompanionBuilder =
    SyncCommandQueueCompanion Function({
      Value<int> seq,
      Value<String> userId,
      Value<String> businessId,
      Value<String> clientCommandId,
      Value<String> type,
      Value<String> payloadJson,
      Value<int?> expectedVersion,
      Value<DateTime> occurredAt,
      Value<String?> targetType,
      Value<String?> targetId,
      Value<String> label,
      Value<String> status,
      Value<String?> errorCode,
      Value<String?> errorMessage,
    });

class $$SyncCommandQueueTableFilterComposer extends Composer<_$AppDatabase, $SyncCommandQueueTable> {
  $$SyncCommandQueueTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get seq => $composableBuilder(column: $table.seq, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get businessId =>
      $composableBuilder(column: $table.businessId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get clientCommandId =>
      $composableBuilder(column: $table.clientCommandId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payloadJson =>
      $composableBuilder(column: $table.payloadJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get expectedVersion =>
      $composableBuilder(column: $table.expectedVersion, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get occurredAt =>
      $composableBuilder(column: $table.occurredAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get targetType =>
      $composableBuilder(column: $table.targetType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get targetId =>
      $composableBuilder(column: $table.targetId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get errorCode =>
      $composableBuilder(column: $table.errorCode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get errorMessage =>
      $composableBuilder(column: $table.errorMessage, builder: (column) => ColumnFilters(column));
}

class $$SyncCommandQueueTableOrderingComposer extends Composer<_$AppDatabase, $SyncCommandQueueTable> {
  $$SyncCommandQueueTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get seq => $composableBuilder(column: $table.seq, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get businessId =>
      $composableBuilder(column: $table.businessId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get clientCommandId =>
      $composableBuilder(column: $table.clientCommandId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payloadJson =>
      $composableBuilder(column: $table.payloadJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get expectedVersion =>
      $composableBuilder(column: $table.expectedVersion, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get occurredAt =>
      $composableBuilder(column: $table.occurredAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get targetType =>
      $composableBuilder(column: $table.targetType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get targetId =>
      $composableBuilder(column: $table.targetId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get errorCode =>
      $composableBuilder(column: $table.errorCode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get errorMessage =>
      $composableBuilder(column: $table.errorMessage, builder: (column) => ColumnOrderings(column));
}

class $$SyncCommandQueueTableAnnotationComposer extends Composer<_$AppDatabase, $SyncCommandQueueTable> {
  $$SyncCommandQueueTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get seq => $composableBuilder(column: $table.seq, builder: (column) => column);

  GeneratedColumn<String> get userId => $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get businessId => $composableBuilder(column: $table.businessId, builder: (column) => column);

  GeneratedColumn<String> get clientCommandId =>
      $composableBuilder(column: $table.clientCommandId, builder: (column) => column);

  GeneratedColumn<String> get type => $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get payloadJson =>
      $composableBuilder(column: $table.payloadJson, builder: (column) => column);

  GeneratedColumn<int> get expectedVersion =>
      $composableBuilder(column: $table.expectedVersion, builder: (column) => column);

  GeneratedColumn<DateTime> get occurredAt =>
      $composableBuilder(column: $table.occurredAt, builder: (column) => column);

  GeneratedColumn<String> get targetType => $composableBuilder(column: $table.targetType, builder: (column) => column);

  GeneratedColumn<String> get targetId => $composableBuilder(column: $table.targetId, builder: (column) => column);

  GeneratedColumn<String> get label => $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<String> get status => $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get errorCode => $composableBuilder(column: $table.errorCode, builder: (column) => column);

  GeneratedColumn<String> get errorMessage =>
      $composableBuilder(column: $table.errorMessage, builder: (column) => column);
}

class $$SyncCommandQueueTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncCommandQueueTable,
          QueuedCommand,
          $$SyncCommandQueueTableFilterComposer,
          $$SyncCommandQueueTableOrderingComposer,
          $$SyncCommandQueueTableAnnotationComposer,
          $$SyncCommandQueueTableCreateCompanionBuilder,
          $$SyncCommandQueueTableUpdateCompanionBuilder,
          (QueuedCommand, BaseReferences<_$AppDatabase, $SyncCommandQueueTable, QueuedCommand>),
          QueuedCommand,
          PrefetchHooks Function()
        > {
  $$SyncCommandQueueTableTableManager(_$AppDatabase db, $SyncCommandQueueTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$SyncCommandQueueTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$SyncCommandQueueTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$SyncCommandQueueTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> seq = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> businessId = const Value.absent(),
                Value<String> clientCommandId = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<int?> expectedVersion = const Value.absent(),
                Value<DateTime> occurredAt = const Value.absent(),
                Value<String?> targetType = const Value.absent(),
                Value<String?> targetId = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> errorCode = const Value.absent(),
                Value<String?> errorMessage = const Value.absent(),
              }) => SyncCommandQueueCompanion(
                seq: seq,
                userId: userId,
                businessId: businessId,
                clientCommandId: clientCommandId,
                type: type,
                payloadJson: payloadJson,
                expectedVersion: expectedVersion,
                occurredAt: occurredAt,
                targetType: targetType,
                targetId: targetId,
                label: label,
                status: status,
                errorCode: errorCode,
                errorMessage: errorMessage,
              ),
          createCompanionCallback:
              ({
                Value<int> seq = const Value.absent(),
                required String userId,
                required String businessId,
                required String clientCommandId,
                required String type,
                required String payloadJson,
                Value<int?> expectedVersion = const Value.absent(),
                required DateTime occurredAt,
                Value<String?> targetType = const Value.absent(),
                Value<String?> targetId = const Value.absent(),
                Value<String> label = const Value.absent(),
                required String status,
                Value<String?> errorCode = const Value.absent(),
                Value<String?> errorMessage = const Value.absent(),
              }) => SyncCommandQueueCompanion.insert(
                seq: seq,
                userId: userId,
                businessId: businessId,
                clientCommandId: clientCommandId,
                type: type,
                payloadJson: payloadJson,
                expectedVersion: expectedVersion,
                occurredAt: occurredAt,
                targetType: targetType,
                targetId: targetId,
                label: label,
                status: status,
                errorCode: errorCode,
                errorMessage: errorMessage,
              ),
          withReferenceMapper: (p0) => p0.map((e) => (e.readTable(table), BaseReferences(db, table, e))).toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncCommandQueueTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncCommandQueueTable,
      QueuedCommand,
      $$SyncCommandQueueTableFilterComposer,
      $$SyncCommandQueueTableOrderingComposer,
      $$SyncCommandQueueTableAnnotationComposer,
      $$SyncCommandQueueTableCreateCompanionBuilder,
      $$SyncCommandQueueTableUpdateCompanionBuilder,
      (QueuedCommand, BaseReferences<_$AppDatabase, $SyncCommandQueueTable, QueuedCommand>),
      QueuedCommand,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$DraftsTableTableManager get drafts => $$DraftsTableTableManager(_db, _db.drafts);
  $$CacheEntriesTableTableManager get cacheEntries => $$CacheEntriesTableTableManager(_db, _db.cacheEntries);
  $$SyncRecordsTableTableManager get syncRecords => $$SyncRecordsTableTableManager(_db, _db.syncRecords);
  $$SyncStatesTableTableManager get syncStates => $$SyncStatesTableTableManager(_db, _db.syncStates);
  $$SyncCommandQueueTableTableManager get syncCommandQueue =>
      $$SyncCommandQueueTableTableManager(_db, _db.syncCommandQueue);
}
