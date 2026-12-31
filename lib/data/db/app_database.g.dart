// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $LexicalEntriesTable extends LexicalEntries
    with TableInfo<$LexicalEntriesTable, LexicalEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LexicalEntriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _languageMeta = const VerificationMeta(
    'language',
  );
  @override
  late final GeneratedColumn<String> language = GeneratedColumn<String>(
    'language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _canonicalMeta = const VerificationMeta(
    'canonical',
  );
  @override
  late final GeneratedColumn<String> canonical = GeneratedColumn<String>(
    'canonical',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _displayChunkMeta = const VerificationMeta(
    'displayChunk',
  );
  @override
  late final GeneratedColumn<String> displayChunk = GeneratedColumn<String>(
    'display_chunk',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _registerMeta = const VerificationMeta(
    'register',
  );
  @override
  late final GeneratedColumn<String> register = GeneratedColumn<String>(
    'register',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('neutral'),
  );
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
    'state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('passive_recognized'),
  );
  static const VerificationMeta _isInterferenceMeta = const VerificationMeta(
    'isInterference',
  );
  @override
  late final GeneratedColumn<bool> isInterference = GeneratedColumn<bool>(
    'is_interference',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_interference" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _b2OriginalMeta = const VerificationMeta(
    'b2Original',
  );
  @override
  late final GeneratedColumn<String> b2Original = GeneratedColumn<String>(
    'b2_original',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _interferenceTypeMeta = const VerificationMeta(
    'interferenceType',
  );
  @override
  late final GeneratedColumn<String> interferenceType = GeneratedColumn<String>(
    'interference_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _roSourceMeta = const VerificationMeta(
    'roSource',
  );
  @override
  late final GeneratedColumn<String> roSource = GeneratedColumn<String>(
    'ro_source',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _userSaidMeta = const VerificationMeta(
    'userSaid',
  );
  @override
  late final GeneratedColumn<String> userSaid = GeneratedColumn<String>(
    'user_said',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _naturalItMeta = const VerificationMeta(
    'naturalIt',
  );
  @override
  late final GeneratedColumn<String> naturalIt = GeneratedColumn<String>(
    'natural_it',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  static const VerificationMeta _stateChangedAtMeta = const VerificationMeta(
    'stateChangedAt',
  );
  @override
  late final GeneratedColumn<DateTime> stateChangedAt =
      GeneratedColumn<DateTime>(
        'state_changed_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _lastRelapseAtMeta = const VerificationMeta(
    'lastRelapseAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastRelapseAt =
      GeneratedColumn<DateTime>(
        'last_relapse_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    language,
    canonical,
    displayChunk,
    category,
    register,
    state,
    isInterference,
    b2Original,
    interferenceType,
    roSource,
    userSaid,
    naturalIt,
    note,
    createdAt,
    updatedAt,
    stateChangedAt,
    lastRelapseAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lexical_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<LexicalEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('language')) {
      context.handle(
        _languageMeta,
        language.isAcceptableOrUnknown(data['language']!, _languageMeta),
      );
    } else if (isInserting) {
      context.missing(_languageMeta);
    }
    if (data.containsKey('canonical')) {
      context.handle(
        _canonicalMeta,
        canonical.isAcceptableOrUnknown(data['canonical']!, _canonicalMeta),
      );
    } else if (isInserting) {
      context.missing(_canonicalMeta);
    }
    if (data.containsKey('display_chunk')) {
      context.handle(
        _displayChunkMeta,
        displayChunk.isAcceptableOrUnknown(
          data['display_chunk']!,
          _displayChunkMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_displayChunkMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('register')) {
      context.handle(
        _registerMeta,
        register.isAcceptableOrUnknown(data['register']!, _registerMeta),
      );
    }
    if (data.containsKey('state')) {
      context.handle(
        _stateMeta,
        state.isAcceptableOrUnknown(data['state']!, _stateMeta),
      );
    }
    if (data.containsKey('is_interference')) {
      context.handle(
        _isInterferenceMeta,
        isInterference.isAcceptableOrUnknown(
          data['is_interference']!,
          _isInterferenceMeta,
        ),
      );
    }
    if (data.containsKey('b2_original')) {
      context.handle(
        _b2OriginalMeta,
        b2Original.isAcceptableOrUnknown(data['b2_original']!, _b2OriginalMeta),
      );
    }
    if (data.containsKey('interference_type')) {
      context.handle(
        _interferenceTypeMeta,
        interferenceType.isAcceptableOrUnknown(
          data['interference_type']!,
          _interferenceTypeMeta,
        ),
      );
    }
    if (data.containsKey('ro_source')) {
      context.handle(
        _roSourceMeta,
        roSource.isAcceptableOrUnknown(data['ro_source']!, _roSourceMeta),
      );
    }
    if (data.containsKey('user_said')) {
      context.handle(
        _userSaidMeta,
        userSaid.isAcceptableOrUnknown(data['user_said']!, _userSaidMeta),
      );
    }
    if (data.containsKey('natural_it')) {
      context.handle(
        _naturalItMeta,
        naturalIt.isAcceptableOrUnknown(data['natural_it']!, _naturalItMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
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
    if (data.containsKey('state_changed_at')) {
      context.handle(
        _stateChangedAtMeta,
        stateChangedAt.isAcceptableOrUnknown(
          data['state_changed_at']!,
          _stateChangedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_stateChangedAtMeta);
    }
    if (data.containsKey('last_relapse_at')) {
      context.handle(
        _lastRelapseAtMeta,
        lastRelapseAt.isAcceptableOrUnknown(
          data['last_relapse_at']!,
          _lastRelapseAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {language, canonical},
  ];
  @override
  LexicalEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LexicalEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      language: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language'],
      )!,
      canonical: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}canonical'],
      )!,
      displayChunk: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_chunk'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      register: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}register'],
      )!,
      state: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}state'],
      )!,
      isInterference: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_interference'],
      )!,
      b2Original: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}b2_original'],
      ),
      interferenceType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}interference_type'],
      ),
      roSource: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ro_source'],
      ),
      userSaid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_said'],
      ),
      naturalIt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}natural_it'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      stateChangedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}state_changed_at'],
      )!,
      lastRelapseAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_relapse_at'],
      ),
    );
  }

  @override
  $LexicalEntriesTable createAlias(String alias) {
    return $LexicalEntriesTable(attachedDatabase, alias);
  }
}

class LexicalEntry extends DataClass implements Insertable<LexicalEntry> {
  final int id;
  final String language;
  final String canonical;
  final String displayChunk;
  final String category;
  final String register;
  final String state;
  final bool isInterference;
  final String? b2Original;
  final String? interferenceType;
  final String? roSource;
  final String? userSaid;
  final String? naturalIt;
  final String note;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime stateChangedAt;
  final DateTime? lastRelapseAt;
  const LexicalEntry({
    required this.id,
    required this.language,
    required this.canonical,
    required this.displayChunk,
    required this.category,
    required this.register,
    required this.state,
    required this.isInterference,
    this.b2Original,
    this.interferenceType,
    this.roSource,
    this.userSaid,
    this.naturalIt,
    required this.note,
    required this.createdAt,
    required this.updatedAt,
    required this.stateChangedAt,
    this.lastRelapseAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['language'] = Variable<String>(language);
    map['canonical'] = Variable<String>(canonical);
    map['display_chunk'] = Variable<String>(displayChunk);
    map['category'] = Variable<String>(category);
    map['register'] = Variable<String>(register);
    map['state'] = Variable<String>(state);
    map['is_interference'] = Variable<bool>(isInterference);
    if (!nullToAbsent || b2Original != null) {
      map['b2_original'] = Variable<String>(b2Original);
    }
    if (!nullToAbsent || interferenceType != null) {
      map['interference_type'] = Variable<String>(interferenceType);
    }
    if (!nullToAbsent || roSource != null) {
      map['ro_source'] = Variable<String>(roSource);
    }
    if (!nullToAbsent || userSaid != null) {
      map['user_said'] = Variable<String>(userSaid);
    }
    if (!nullToAbsent || naturalIt != null) {
      map['natural_it'] = Variable<String>(naturalIt);
    }
    map['note'] = Variable<String>(note);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['state_changed_at'] = Variable<DateTime>(stateChangedAt);
    if (!nullToAbsent || lastRelapseAt != null) {
      map['last_relapse_at'] = Variable<DateTime>(lastRelapseAt);
    }
    return map;
  }

  LexicalEntriesCompanion toCompanion(bool nullToAbsent) {
    return LexicalEntriesCompanion(
      id: Value(id),
      language: Value(language),
      canonical: Value(canonical),
      displayChunk: Value(displayChunk),
      category: Value(category),
      register: Value(register),
      state: Value(state),
      isInterference: Value(isInterference),
      b2Original: b2Original == null && nullToAbsent
          ? const Value.absent()
          : Value(b2Original),
      interferenceType: interferenceType == null && nullToAbsent
          ? const Value.absent()
          : Value(interferenceType),
      roSource: roSource == null && nullToAbsent
          ? const Value.absent()
          : Value(roSource),
      userSaid: userSaid == null && nullToAbsent
          ? const Value.absent()
          : Value(userSaid),
      naturalIt: naturalIt == null && nullToAbsent
          ? const Value.absent()
          : Value(naturalIt),
      note: Value(note),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      stateChangedAt: Value(stateChangedAt),
      lastRelapseAt: lastRelapseAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastRelapseAt),
    );
  }

  factory LexicalEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LexicalEntry(
      id: serializer.fromJson<int>(json['id']),
      language: serializer.fromJson<String>(json['language']),
      canonical: serializer.fromJson<String>(json['canonical']),
      displayChunk: serializer.fromJson<String>(json['displayChunk']),
      category: serializer.fromJson<String>(json['category']),
      register: serializer.fromJson<String>(json['register']),
      state: serializer.fromJson<String>(json['state']),
      isInterference: serializer.fromJson<bool>(json['isInterference']),
      b2Original: serializer.fromJson<String?>(json['b2Original']),
      interferenceType: serializer.fromJson<String?>(json['interferenceType']),
      roSource: serializer.fromJson<String?>(json['roSource']),
      userSaid: serializer.fromJson<String?>(json['userSaid']),
      naturalIt: serializer.fromJson<String?>(json['naturalIt']),
      note: serializer.fromJson<String>(json['note']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      stateChangedAt: serializer.fromJson<DateTime>(json['stateChangedAt']),
      lastRelapseAt: serializer.fromJson<DateTime?>(json['lastRelapseAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'language': serializer.toJson<String>(language),
      'canonical': serializer.toJson<String>(canonical),
      'displayChunk': serializer.toJson<String>(displayChunk),
      'category': serializer.toJson<String>(category),
      'register': serializer.toJson<String>(register),
      'state': serializer.toJson<String>(state),
      'isInterference': serializer.toJson<bool>(isInterference),
      'b2Original': serializer.toJson<String?>(b2Original),
      'interferenceType': serializer.toJson<String?>(interferenceType),
      'roSource': serializer.toJson<String?>(roSource),
      'userSaid': serializer.toJson<String?>(userSaid),
      'naturalIt': serializer.toJson<String?>(naturalIt),
      'note': serializer.toJson<String>(note),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'stateChangedAt': serializer.toJson<DateTime>(stateChangedAt),
      'lastRelapseAt': serializer.toJson<DateTime?>(lastRelapseAt),
    };
  }

  LexicalEntry copyWith({
    int? id,
    String? language,
    String? canonical,
    String? displayChunk,
    String? category,
    String? register,
    String? state,
    bool? isInterference,
    Value<String?> b2Original = const Value.absent(),
    Value<String?> interferenceType = const Value.absent(),
    Value<String?> roSource = const Value.absent(),
    Value<String?> userSaid = const Value.absent(),
    Value<String?> naturalIt = const Value.absent(),
    String? note,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? stateChangedAt,
    Value<DateTime?> lastRelapseAt = const Value.absent(),
  }) => LexicalEntry(
    id: id ?? this.id,
    language: language ?? this.language,
    canonical: canonical ?? this.canonical,
    displayChunk: displayChunk ?? this.displayChunk,
    category: category ?? this.category,
    register: register ?? this.register,
    state: state ?? this.state,
    isInterference: isInterference ?? this.isInterference,
    b2Original: b2Original.present ? b2Original.value : this.b2Original,
    interferenceType: interferenceType.present
        ? interferenceType.value
        : this.interferenceType,
    roSource: roSource.present ? roSource.value : this.roSource,
    userSaid: userSaid.present ? userSaid.value : this.userSaid,
    naturalIt: naturalIt.present ? naturalIt.value : this.naturalIt,
    note: note ?? this.note,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    stateChangedAt: stateChangedAt ?? this.stateChangedAt,
    lastRelapseAt: lastRelapseAt.present
        ? lastRelapseAt.value
        : this.lastRelapseAt,
  );
  LexicalEntry copyWithCompanion(LexicalEntriesCompanion data) {
    return LexicalEntry(
      id: data.id.present ? data.id.value : this.id,
      language: data.language.present ? data.language.value : this.language,
      canonical: data.canonical.present ? data.canonical.value : this.canonical,
      displayChunk: data.displayChunk.present
          ? data.displayChunk.value
          : this.displayChunk,
      category: data.category.present ? data.category.value : this.category,
      register: data.register.present ? data.register.value : this.register,
      state: data.state.present ? data.state.value : this.state,
      isInterference: data.isInterference.present
          ? data.isInterference.value
          : this.isInterference,
      b2Original: data.b2Original.present
          ? data.b2Original.value
          : this.b2Original,
      interferenceType: data.interferenceType.present
          ? data.interferenceType.value
          : this.interferenceType,
      roSource: data.roSource.present ? data.roSource.value : this.roSource,
      userSaid: data.userSaid.present ? data.userSaid.value : this.userSaid,
      naturalIt: data.naturalIt.present ? data.naturalIt.value : this.naturalIt,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      stateChangedAt: data.stateChangedAt.present
          ? data.stateChangedAt.value
          : this.stateChangedAt,
      lastRelapseAt: data.lastRelapseAt.present
          ? data.lastRelapseAt.value
          : this.lastRelapseAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LexicalEntry(')
          ..write('id: $id, ')
          ..write('language: $language, ')
          ..write('canonical: $canonical, ')
          ..write('displayChunk: $displayChunk, ')
          ..write('category: $category, ')
          ..write('register: $register, ')
          ..write('state: $state, ')
          ..write('isInterference: $isInterference, ')
          ..write('b2Original: $b2Original, ')
          ..write('interferenceType: $interferenceType, ')
          ..write('roSource: $roSource, ')
          ..write('userSaid: $userSaid, ')
          ..write('naturalIt: $naturalIt, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('stateChangedAt: $stateChangedAt, ')
          ..write('lastRelapseAt: $lastRelapseAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    language,
    canonical,
    displayChunk,
    category,
    register,
    state,
    isInterference,
    b2Original,
    interferenceType,
    roSource,
    userSaid,
    naturalIt,
    note,
    createdAt,
    updatedAt,
    stateChangedAt,
    lastRelapseAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LexicalEntry &&
          other.id == this.id &&
          other.language == this.language &&
          other.canonical == this.canonical &&
          other.displayChunk == this.displayChunk &&
          other.category == this.category &&
          other.register == this.register &&
          other.state == this.state &&
          other.isInterference == this.isInterference &&
          other.b2Original == this.b2Original &&
          other.interferenceType == this.interferenceType &&
          other.roSource == this.roSource &&
          other.userSaid == this.userSaid &&
          other.naturalIt == this.naturalIt &&
          other.note == this.note &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.stateChangedAt == this.stateChangedAt &&
          other.lastRelapseAt == this.lastRelapseAt);
}

class LexicalEntriesCompanion extends UpdateCompanion<LexicalEntry> {
  final Value<int> id;
  final Value<String> language;
  final Value<String> canonical;
  final Value<String> displayChunk;
  final Value<String> category;
  final Value<String> register;
  final Value<String> state;
  final Value<bool> isInterference;
  final Value<String?> b2Original;
  final Value<String?> interferenceType;
  final Value<String?> roSource;
  final Value<String?> userSaid;
  final Value<String?> naturalIt;
  final Value<String> note;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime> stateChangedAt;
  final Value<DateTime?> lastRelapseAt;
  const LexicalEntriesCompanion({
    this.id = const Value.absent(),
    this.language = const Value.absent(),
    this.canonical = const Value.absent(),
    this.displayChunk = const Value.absent(),
    this.category = const Value.absent(),
    this.register = const Value.absent(),
    this.state = const Value.absent(),
    this.isInterference = const Value.absent(),
    this.b2Original = const Value.absent(),
    this.interferenceType = const Value.absent(),
    this.roSource = const Value.absent(),
    this.userSaid = const Value.absent(),
    this.naturalIt = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.stateChangedAt = const Value.absent(),
    this.lastRelapseAt = const Value.absent(),
  });
  LexicalEntriesCompanion.insert({
    this.id = const Value.absent(),
    required String language,
    required String canonical,
    required String displayChunk,
    required String category,
    this.register = const Value.absent(),
    this.state = const Value.absent(),
    this.isInterference = const Value.absent(),
    this.b2Original = const Value.absent(),
    this.interferenceType = const Value.absent(),
    this.roSource = const Value.absent(),
    this.userSaid = const Value.absent(),
    this.naturalIt = const Value.absent(),
    this.note = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    required DateTime stateChangedAt,
    this.lastRelapseAt = const Value.absent(),
  }) : language = Value(language),
       canonical = Value(canonical),
       displayChunk = Value(displayChunk),
       category = Value(category),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       stateChangedAt = Value(stateChangedAt);
  static Insertable<LexicalEntry> custom({
    Expression<int>? id,
    Expression<String>? language,
    Expression<String>? canonical,
    Expression<String>? displayChunk,
    Expression<String>? category,
    Expression<String>? register,
    Expression<String>? state,
    Expression<bool>? isInterference,
    Expression<String>? b2Original,
    Expression<String>? interferenceType,
    Expression<String>? roSource,
    Expression<String>? userSaid,
    Expression<String>? naturalIt,
    Expression<String>? note,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? stateChangedAt,
    Expression<DateTime>? lastRelapseAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (language != null) 'language': language,
      if (canonical != null) 'canonical': canonical,
      if (displayChunk != null) 'display_chunk': displayChunk,
      if (category != null) 'category': category,
      if (register != null) 'register': register,
      if (state != null) 'state': state,
      if (isInterference != null) 'is_interference': isInterference,
      if (b2Original != null) 'b2_original': b2Original,
      if (interferenceType != null) 'interference_type': interferenceType,
      if (roSource != null) 'ro_source': roSource,
      if (userSaid != null) 'user_said': userSaid,
      if (naturalIt != null) 'natural_it': naturalIt,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (stateChangedAt != null) 'state_changed_at': stateChangedAt,
      if (lastRelapseAt != null) 'last_relapse_at': lastRelapseAt,
    });
  }

  LexicalEntriesCompanion copyWith({
    Value<int>? id,
    Value<String>? language,
    Value<String>? canonical,
    Value<String>? displayChunk,
    Value<String>? category,
    Value<String>? register,
    Value<String>? state,
    Value<bool>? isInterference,
    Value<String?>? b2Original,
    Value<String?>? interferenceType,
    Value<String?>? roSource,
    Value<String?>? userSaid,
    Value<String?>? naturalIt,
    Value<String>? note,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime>? stateChangedAt,
    Value<DateTime?>? lastRelapseAt,
  }) {
    return LexicalEntriesCompanion(
      id: id ?? this.id,
      language: language ?? this.language,
      canonical: canonical ?? this.canonical,
      displayChunk: displayChunk ?? this.displayChunk,
      category: category ?? this.category,
      register: register ?? this.register,
      state: state ?? this.state,
      isInterference: isInterference ?? this.isInterference,
      b2Original: b2Original ?? this.b2Original,
      interferenceType: interferenceType ?? this.interferenceType,
      roSource: roSource ?? this.roSource,
      userSaid: userSaid ?? this.userSaid,
      naturalIt: naturalIt ?? this.naturalIt,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      stateChangedAt: stateChangedAt ?? this.stateChangedAt,
      lastRelapseAt: lastRelapseAt ?? this.lastRelapseAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (language.present) {
      map['language'] = Variable<String>(language.value);
    }
    if (canonical.present) {
      map['canonical'] = Variable<String>(canonical.value);
    }
    if (displayChunk.present) {
      map['display_chunk'] = Variable<String>(displayChunk.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (register.present) {
      map['register'] = Variable<String>(register.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (isInterference.present) {
      map['is_interference'] = Variable<bool>(isInterference.value);
    }
    if (b2Original.present) {
      map['b2_original'] = Variable<String>(b2Original.value);
    }
    if (interferenceType.present) {
      map['interference_type'] = Variable<String>(interferenceType.value);
    }
    if (roSource.present) {
      map['ro_source'] = Variable<String>(roSource.value);
    }
    if (userSaid.present) {
      map['user_said'] = Variable<String>(userSaid.value);
    }
    if (naturalIt.present) {
      map['natural_it'] = Variable<String>(naturalIt.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (stateChangedAt.present) {
      map['state_changed_at'] = Variable<DateTime>(stateChangedAt.value);
    }
    if (lastRelapseAt.present) {
      map['last_relapse_at'] = Variable<DateTime>(lastRelapseAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LexicalEntriesCompanion(')
          ..write('id: $id, ')
          ..write('language: $language, ')
          ..write('canonical: $canonical, ')
          ..write('displayChunk: $displayChunk, ')
          ..write('category: $category, ')
          ..write('register: $register, ')
          ..write('state: $state, ')
          ..write('isInterference: $isInterference, ')
          ..write('b2Original: $b2Original, ')
          ..write('interferenceType: $interferenceType, ')
          ..write('roSource: $roSource, ')
          ..write('userSaid: $userSaid, ')
          ..write('naturalIt: $naturalIt, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('stateChangedAt: $stateChangedAt, ')
          ..write('lastRelapseAt: $lastRelapseAt')
          ..write(')'))
        .toString();
  }
}

class $EntryExamplesTable extends EntryExamples
    with TableInfo<$EntryExamplesTable, EntryExample> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EntryExamplesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _entryIdMeta = const VerificationMeta(
    'entryId',
  );
  @override
  late final GeneratedColumn<int> entryId = GeneratedColumn<int>(
    'entry_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES lexical_entries (id) ON DELETE CASCADE',
    ),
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
  static const VerificationMeta _sentenceMeta = const VerificationMeta(
    'sentence',
  );
  @override
  late final GeneratedColumn<String> sentence = GeneratedColumn<String>(
    'sentence',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _normalizedHashMeta = const VerificationMeta(
    'normalizedHash',
  );
  @override
  late final GeneratedColumn<String> normalizedHash = GeneratedColumn<String>(
    'normalized_hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceBookMeta = const VerificationMeta(
    'sourceBook',
  );
  @override
  late final GeneratedColumn<String> sourceBook = GeneratedColumn<String>(
    'source_book',
    aliasedName,
    true,
    type: DriftSqlType.string,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    entryId,
    kind,
    sentence,
    normalizedHash,
    sourceBook,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'entry_examples';
  @override
  VerificationContext validateIntegrity(
    Insertable<EntryExample> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('entry_id')) {
      context.handle(
        _entryIdMeta,
        entryId.isAcceptableOrUnknown(data['entry_id']!, _entryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entryIdMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('sentence')) {
      context.handle(
        _sentenceMeta,
        sentence.isAcceptableOrUnknown(data['sentence']!, _sentenceMeta),
      );
    } else if (isInserting) {
      context.missing(_sentenceMeta);
    }
    if (data.containsKey('normalized_hash')) {
      context.handle(
        _normalizedHashMeta,
        normalizedHash.isAcceptableOrUnknown(
          data['normalized_hash']!,
          _normalizedHashMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_normalizedHashMeta);
    }
    if (data.containsKey('source_book')) {
      context.handle(
        _sourceBookMeta,
        sourceBook.isAcceptableOrUnknown(data['source_book']!, _sourceBookMeta),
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {entryId, normalizedHash},
  ];
  @override
  EntryExample map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EntryExample(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      entryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}entry_id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      sentence: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sentence'],
      )!,
      normalizedHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}normalized_hash'],
      )!,
      sourceBook: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_book'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $EntryExamplesTable createAlias(String alias) {
    return $EntryExamplesTable(attachedDatabase, alias);
  }
}

class EntryExample extends DataClass implements Insertable<EntryExample> {
  final int id;
  final int entryId;
  final String kind;
  final String sentence;
  final String normalizedHash;
  final String? sourceBook;
  final DateTime createdAt;
  const EntryExample({
    required this.id,
    required this.entryId,
    required this.kind,
    required this.sentence,
    required this.normalizedHash,
    this.sourceBook,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['entry_id'] = Variable<int>(entryId);
    map['kind'] = Variable<String>(kind);
    map['sentence'] = Variable<String>(sentence);
    map['normalized_hash'] = Variable<String>(normalizedHash);
    if (!nullToAbsent || sourceBook != null) {
      map['source_book'] = Variable<String>(sourceBook);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  EntryExamplesCompanion toCompanion(bool nullToAbsent) {
    return EntryExamplesCompanion(
      id: Value(id),
      entryId: Value(entryId),
      kind: Value(kind),
      sentence: Value(sentence),
      normalizedHash: Value(normalizedHash),
      sourceBook: sourceBook == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceBook),
      createdAt: Value(createdAt),
    );
  }

  factory EntryExample.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EntryExample(
      id: serializer.fromJson<int>(json['id']),
      entryId: serializer.fromJson<int>(json['entryId']),
      kind: serializer.fromJson<String>(json['kind']),
      sentence: serializer.fromJson<String>(json['sentence']),
      normalizedHash: serializer.fromJson<String>(json['normalizedHash']),
      sourceBook: serializer.fromJson<String?>(json['sourceBook']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'entryId': serializer.toJson<int>(entryId),
      'kind': serializer.toJson<String>(kind),
      'sentence': serializer.toJson<String>(sentence),
      'normalizedHash': serializer.toJson<String>(normalizedHash),
      'sourceBook': serializer.toJson<String?>(sourceBook),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  EntryExample copyWith({
    int? id,
    int? entryId,
    String? kind,
    String? sentence,
    String? normalizedHash,
    Value<String?> sourceBook = const Value.absent(),
    DateTime? createdAt,
  }) => EntryExample(
    id: id ?? this.id,
    entryId: entryId ?? this.entryId,
    kind: kind ?? this.kind,
    sentence: sentence ?? this.sentence,
    normalizedHash: normalizedHash ?? this.normalizedHash,
    sourceBook: sourceBook.present ? sourceBook.value : this.sourceBook,
    createdAt: createdAt ?? this.createdAt,
  );
  EntryExample copyWithCompanion(EntryExamplesCompanion data) {
    return EntryExample(
      id: data.id.present ? data.id.value : this.id,
      entryId: data.entryId.present ? data.entryId.value : this.entryId,
      kind: data.kind.present ? data.kind.value : this.kind,
      sentence: data.sentence.present ? data.sentence.value : this.sentence,
      normalizedHash: data.normalizedHash.present
          ? data.normalizedHash.value
          : this.normalizedHash,
      sourceBook: data.sourceBook.present
          ? data.sourceBook.value
          : this.sourceBook,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EntryExample(')
          ..write('id: $id, ')
          ..write('entryId: $entryId, ')
          ..write('kind: $kind, ')
          ..write('sentence: $sentence, ')
          ..write('normalizedHash: $normalizedHash, ')
          ..write('sourceBook: $sourceBook, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    entryId,
    kind,
    sentence,
    normalizedHash,
    sourceBook,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EntryExample &&
          other.id == this.id &&
          other.entryId == this.entryId &&
          other.kind == this.kind &&
          other.sentence == this.sentence &&
          other.normalizedHash == this.normalizedHash &&
          other.sourceBook == this.sourceBook &&
          other.createdAt == this.createdAt);
}

class EntryExamplesCompanion extends UpdateCompanion<EntryExample> {
  final Value<int> id;
  final Value<int> entryId;
  final Value<String> kind;
  final Value<String> sentence;
  final Value<String> normalizedHash;
  final Value<String?> sourceBook;
  final Value<DateTime> createdAt;
  const EntryExamplesCompanion({
    this.id = const Value.absent(),
    this.entryId = const Value.absent(),
    this.kind = const Value.absent(),
    this.sentence = const Value.absent(),
    this.normalizedHash = const Value.absent(),
    this.sourceBook = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  EntryExamplesCompanion.insert({
    this.id = const Value.absent(),
    required int entryId,
    required String kind,
    required String sentence,
    required String normalizedHash,
    this.sourceBook = const Value.absent(),
    required DateTime createdAt,
  }) : entryId = Value(entryId),
       kind = Value(kind),
       sentence = Value(sentence),
       normalizedHash = Value(normalizedHash),
       createdAt = Value(createdAt);
  static Insertable<EntryExample> custom({
    Expression<int>? id,
    Expression<int>? entryId,
    Expression<String>? kind,
    Expression<String>? sentence,
    Expression<String>? normalizedHash,
    Expression<String>? sourceBook,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entryId != null) 'entry_id': entryId,
      if (kind != null) 'kind': kind,
      if (sentence != null) 'sentence': sentence,
      if (normalizedHash != null) 'normalized_hash': normalizedHash,
      if (sourceBook != null) 'source_book': sourceBook,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  EntryExamplesCompanion copyWith({
    Value<int>? id,
    Value<int>? entryId,
    Value<String>? kind,
    Value<String>? sentence,
    Value<String>? normalizedHash,
    Value<String?>? sourceBook,
    Value<DateTime>? createdAt,
  }) {
    return EntryExamplesCompanion(
      id: id ?? this.id,
      entryId: entryId ?? this.entryId,
      kind: kind ?? this.kind,
      sentence: sentence ?? this.sentence,
      normalizedHash: normalizedHash ?? this.normalizedHash,
      sourceBook: sourceBook ?? this.sourceBook,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (entryId.present) {
      map['entry_id'] = Variable<int>(entryId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (sentence.present) {
      map['sentence'] = Variable<String>(sentence.value);
    }
    if (normalizedHash.present) {
      map['normalized_hash'] = Variable<String>(normalizedHash.value);
    }
    if (sourceBook.present) {
      map['source_book'] = Variable<String>(sourceBook.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EntryExamplesCompanion(')
          ..write('id: $id, ')
          ..write('entryId: $entryId, ')
          ..write('kind: $kind, ')
          ..write('sentence: $sentence, ')
          ..write('normalizedHash: $normalizedHash, ')
          ..write('sourceBook: $sourceBook, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $SessionsTable extends Sessions with TableInfo<$SessionsTable, Session> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SessionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _languageMeta = const VerificationMeta(
    'language',
  );
  @override
  late final GeneratedColumn<String> language = GeneratedColumn<String>(
    'language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _summaryMeta = const VerificationMeta(
    'summary',
  );
  @override
  late final GeneratedColumn<String> summary = GeneratedColumn<String>(
    'summary',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _importedAtMeta = const VerificationMeta(
    'importedAt',
  );
  @override
  late final GeneratedColumn<DateTime> importedAt = GeneratedColumn<DateTime>(
    'imported_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _promotionsCountMeta = const VerificationMeta(
    'promotionsCount',
  );
  @override
  late final GeneratedColumn<int> promotionsCount = GeneratedColumn<int>(
    'promotions_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _newItemsCountMeta = const VerificationMeta(
    'newItemsCount',
  );
  @override
  late final GeneratedColumn<int> newItemsCount = GeneratedColumn<int>(
    'new_items_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _interferencesCountMeta =
      const VerificationMeta('interferencesCount');
  @override
  late final GeneratedColumn<int> interferencesCount = GeneratedColumn<int>(
    'interferences_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _processedInboxCountMeta =
      const VerificationMeta('processedInboxCount');
  @override
  late final GeneratedColumn<int> processedInboxCount = GeneratedColumn<int>(
    'processed_inbox_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    language,
    summary,
    importedAt,
    promotionsCount,
    newItemsCount,
    interferencesCount,
    processedInboxCount,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Session> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('language')) {
      context.handle(
        _languageMeta,
        language.isAcceptableOrUnknown(data['language']!, _languageMeta),
      );
    } else if (isInserting) {
      context.missing(_languageMeta);
    }
    if (data.containsKey('summary')) {
      context.handle(
        _summaryMeta,
        summary.isAcceptableOrUnknown(data['summary']!, _summaryMeta),
      );
    } else if (isInserting) {
      context.missing(_summaryMeta);
    }
    if (data.containsKey('imported_at')) {
      context.handle(
        _importedAtMeta,
        importedAt.isAcceptableOrUnknown(data['imported_at']!, _importedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_importedAtMeta);
    }
    if (data.containsKey('promotions_count')) {
      context.handle(
        _promotionsCountMeta,
        promotionsCount.isAcceptableOrUnknown(
          data['promotions_count']!,
          _promotionsCountMeta,
        ),
      );
    }
    if (data.containsKey('new_items_count')) {
      context.handle(
        _newItemsCountMeta,
        newItemsCount.isAcceptableOrUnknown(
          data['new_items_count']!,
          _newItemsCountMeta,
        ),
      );
    }
    if (data.containsKey('interferences_count')) {
      context.handle(
        _interferencesCountMeta,
        interferencesCount.isAcceptableOrUnknown(
          data['interferences_count']!,
          _interferencesCountMeta,
        ),
      );
    }
    if (data.containsKey('processed_inbox_count')) {
      context.handle(
        _processedInboxCountMeta,
        processedInboxCount.isAcceptableOrUnknown(
          data['processed_inbox_count']!,
          _processedInboxCountMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Session map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Session(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      language: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language'],
      )!,
      summary: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}summary'],
      )!,
      importedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}imported_at'],
      )!,
      promotionsCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}promotions_count'],
      )!,
      newItemsCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}new_items_count'],
      )!,
      interferencesCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}interferences_count'],
      )!,
      processedInboxCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}processed_inbox_count'],
      )!,
    );
  }

  @override
  $SessionsTable createAlias(String alias) {
    return $SessionsTable(attachedDatabase, alias);
  }
}

class Session extends DataClass implements Insertable<Session> {
  final int id;
  final String language;
  final String summary;
  final DateTime importedAt;
  final int promotionsCount;
  final int newItemsCount;
  final int interferencesCount;
  final int processedInboxCount;
  const Session({
    required this.id,
    required this.language,
    required this.summary,
    required this.importedAt,
    required this.promotionsCount,
    required this.newItemsCount,
    required this.interferencesCount,
    required this.processedInboxCount,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['language'] = Variable<String>(language);
    map['summary'] = Variable<String>(summary);
    map['imported_at'] = Variable<DateTime>(importedAt);
    map['promotions_count'] = Variable<int>(promotionsCount);
    map['new_items_count'] = Variable<int>(newItemsCount);
    map['interferences_count'] = Variable<int>(interferencesCount);
    map['processed_inbox_count'] = Variable<int>(processedInboxCount);
    return map;
  }

  SessionsCompanion toCompanion(bool nullToAbsent) {
    return SessionsCompanion(
      id: Value(id),
      language: Value(language),
      summary: Value(summary),
      importedAt: Value(importedAt),
      promotionsCount: Value(promotionsCount),
      newItemsCount: Value(newItemsCount),
      interferencesCount: Value(interferencesCount),
      processedInboxCount: Value(processedInboxCount),
    );
  }

  factory Session.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Session(
      id: serializer.fromJson<int>(json['id']),
      language: serializer.fromJson<String>(json['language']),
      summary: serializer.fromJson<String>(json['summary']),
      importedAt: serializer.fromJson<DateTime>(json['importedAt']),
      promotionsCount: serializer.fromJson<int>(json['promotionsCount']),
      newItemsCount: serializer.fromJson<int>(json['newItemsCount']),
      interferencesCount: serializer.fromJson<int>(json['interferencesCount']),
      processedInboxCount: serializer.fromJson<int>(
        json['processedInboxCount'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'language': serializer.toJson<String>(language),
      'summary': serializer.toJson<String>(summary),
      'importedAt': serializer.toJson<DateTime>(importedAt),
      'promotionsCount': serializer.toJson<int>(promotionsCount),
      'newItemsCount': serializer.toJson<int>(newItemsCount),
      'interferencesCount': serializer.toJson<int>(interferencesCount),
      'processedInboxCount': serializer.toJson<int>(processedInboxCount),
    };
  }

  Session copyWith({
    int? id,
    String? language,
    String? summary,
    DateTime? importedAt,
    int? promotionsCount,
    int? newItemsCount,
    int? interferencesCount,
    int? processedInboxCount,
  }) => Session(
    id: id ?? this.id,
    language: language ?? this.language,
    summary: summary ?? this.summary,
    importedAt: importedAt ?? this.importedAt,
    promotionsCount: promotionsCount ?? this.promotionsCount,
    newItemsCount: newItemsCount ?? this.newItemsCount,
    interferencesCount: interferencesCount ?? this.interferencesCount,
    processedInboxCount: processedInboxCount ?? this.processedInboxCount,
  );
  Session copyWithCompanion(SessionsCompanion data) {
    return Session(
      id: data.id.present ? data.id.value : this.id,
      language: data.language.present ? data.language.value : this.language,
      summary: data.summary.present ? data.summary.value : this.summary,
      importedAt: data.importedAt.present
          ? data.importedAt.value
          : this.importedAt,
      promotionsCount: data.promotionsCount.present
          ? data.promotionsCount.value
          : this.promotionsCount,
      newItemsCount: data.newItemsCount.present
          ? data.newItemsCount.value
          : this.newItemsCount,
      interferencesCount: data.interferencesCount.present
          ? data.interferencesCount.value
          : this.interferencesCount,
      processedInboxCount: data.processedInboxCount.present
          ? data.processedInboxCount.value
          : this.processedInboxCount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Session(')
          ..write('id: $id, ')
          ..write('language: $language, ')
          ..write('summary: $summary, ')
          ..write('importedAt: $importedAt, ')
          ..write('promotionsCount: $promotionsCount, ')
          ..write('newItemsCount: $newItemsCount, ')
          ..write('interferencesCount: $interferencesCount, ')
          ..write('processedInboxCount: $processedInboxCount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    language,
    summary,
    importedAt,
    promotionsCount,
    newItemsCount,
    interferencesCount,
    processedInboxCount,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Session &&
          other.id == this.id &&
          other.language == this.language &&
          other.summary == this.summary &&
          other.importedAt == this.importedAt &&
          other.promotionsCount == this.promotionsCount &&
          other.newItemsCount == this.newItemsCount &&
          other.interferencesCount == this.interferencesCount &&
          other.processedInboxCount == this.processedInboxCount);
}

class SessionsCompanion extends UpdateCompanion<Session> {
  final Value<int> id;
  final Value<String> language;
  final Value<String> summary;
  final Value<DateTime> importedAt;
  final Value<int> promotionsCount;
  final Value<int> newItemsCount;
  final Value<int> interferencesCount;
  final Value<int> processedInboxCount;
  const SessionsCompanion({
    this.id = const Value.absent(),
    this.language = const Value.absent(),
    this.summary = const Value.absent(),
    this.importedAt = const Value.absent(),
    this.promotionsCount = const Value.absent(),
    this.newItemsCount = const Value.absent(),
    this.interferencesCount = const Value.absent(),
    this.processedInboxCount = const Value.absent(),
  });
  SessionsCompanion.insert({
    this.id = const Value.absent(),
    required String language,
    required String summary,
    required DateTime importedAt,
    this.promotionsCount = const Value.absent(),
    this.newItemsCount = const Value.absent(),
    this.interferencesCount = const Value.absent(),
    this.processedInboxCount = const Value.absent(),
  }) : language = Value(language),
       summary = Value(summary),
       importedAt = Value(importedAt);
  static Insertable<Session> custom({
    Expression<int>? id,
    Expression<String>? language,
    Expression<String>? summary,
    Expression<DateTime>? importedAt,
    Expression<int>? promotionsCount,
    Expression<int>? newItemsCount,
    Expression<int>? interferencesCount,
    Expression<int>? processedInboxCount,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (language != null) 'language': language,
      if (summary != null) 'summary': summary,
      if (importedAt != null) 'imported_at': importedAt,
      if (promotionsCount != null) 'promotions_count': promotionsCount,
      if (newItemsCount != null) 'new_items_count': newItemsCount,
      if (interferencesCount != null) 'interferences_count': interferencesCount,
      if (processedInboxCount != null)
        'processed_inbox_count': processedInboxCount,
    });
  }

  SessionsCompanion copyWith({
    Value<int>? id,
    Value<String>? language,
    Value<String>? summary,
    Value<DateTime>? importedAt,
    Value<int>? promotionsCount,
    Value<int>? newItemsCount,
    Value<int>? interferencesCount,
    Value<int>? processedInboxCount,
  }) {
    return SessionsCompanion(
      id: id ?? this.id,
      language: language ?? this.language,
      summary: summary ?? this.summary,
      importedAt: importedAt ?? this.importedAt,
      promotionsCount: promotionsCount ?? this.promotionsCount,
      newItemsCount: newItemsCount ?? this.newItemsCount,
      interferencesCount: interferencesCount ?? this.interferencesCount,
      processedInboxCount: processedInboxCount ?? this.processedInboxCount,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (language.present) {
      map['language'] = Variable<String>(language.value);
    }
    if (summary.present) {
      map['summary'] = Variable<String>(summary.value);
    }
    if (importedAt.present) {
      map['imported_at'] = Variable<DateTime>(importedAt.value);
    }
    if (promotionsCount.present) {
      map['promotions_count'] = Variable<int>(promotionsCount.value);
    }
    if (newItemsCount.present) {
      map['new_items_count'] = Variable<int>(newItemsCount.value);
    }
    if (interferencesCount.present) {
      map['interferences_count'] = Variable<int>(interferencesCount.value);
    }
    if (processedInboxCount.present) {
      map['processed_inbox_count'] = Variable<int>(processedInboxCount.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SessionsCompanion(')
          ..write('id: $id, ')
          ..write('language: $language, ')
          ..write('summary: $summary, ')
          ..write('importedAt: $importedAt, ')
          ..write('promotionsCount: $promotionsCount, ')
          ..write('newItemsCount: $newItemsCount, ')
          ..write('interferencesCount: $interferencesCount, ')
          ..write('processedInboxCount: $processedInboxCount')
          ..write(')'))
        .toString();
  }
}

class $StateTransitionsTable extends StateTransitions
    with TableInfo<$StateTransitionsTable, StateTransition> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StateTransitionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _entryIdMeta = const VerificationMeta(
    'entryId',
  );
  @override
  late final GeneratedColumn<int> entryId = GeneratedColumn<int>(
    'entry_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES lexical_entries (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _fromStateMeta = const VerificationMeta(
    'fromState',
  );
  @override
  late final GeneratedColumn<String> fromState = GeneratedColumn<String>(
    'from_state',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _toStateMeta = const VerificationMeta(
    'toState',
  );
  @override
  late final GeneratedColumn<String> toState = GeneratedColumn<String>(
    'to_state',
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
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<int> sessionId = GeneratedColumn<int>(
    'session_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sessions (id) ON DELETE SET NULL',
    ),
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    entryId,
    fromState,
    toState,
    reason,
    sessionId,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'state_transitions';
  @override
  VerificationContext validateIntegrity(
    Insertable<StateTransition> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('entry_id')) {
      context.handle(
        _entryIdMeta,
        entryId.isAcceptableOrUnknown(data['entry_id']!, _entryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entryIdMeta);
    }
    if (data.containsKey('from_state')) {
      context.handle(
        _fromStateMeta,
        fromState.isAcceptableOrUnknown(data['from_state']!, _fromStateMeta),
      );
    }
    if (data.containsKey('to_state')) {
      context.handle(
        _toStateMeta,
        toState.isAcceptableOrUnknown(data['to_state']!, _toStateMeta),
      );
    } else if (isInserting) {
      context.missing(_toStateMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    } else if (isInserting) {
      context.missing(_reasonMeta);
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StateTransition map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StateTransition(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      entryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}entry_id'],
      )!,
      fromState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}from_state'],
      ),
      toState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}to_state'],
      )!,
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}session_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $StateTransitionsTable createAlias(String alias) {
    return $StateTransitionsTable(attachedDatabase, alias);
  }
}

class StateTransition extends DataClass implements Insertable<StateTransition> {
  final int id;
  final int entryId;
  final String? fromState;
  final String toState;
  final String reason;
  final int? sessionId;
  final DateTime createdAt;
  const StateTransition({
    required this.id,
    required this.entryId,
    this.fromState,
    required this.toState,
    required this.reason,
    this.sessionId,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['entry_id'] = Variable<int>(entryId);
    if (!nullToAbsent || fromState != null) {
      map['from_state'] = Variable<String>(fromState);
    }
    map['to_state'] = Variable<String>(toState);
    map['reason'] = Variable<String>(reason);
    if (!nullToAbsent || sessionId != null) {
      map['session_id'] = Variable<int>(sessionId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  StateTransitionsCompanion toCompanion(bool nullToAbsent) {
    return StateTransitionsCompanion(
      id: Value(id),
      entryId: Value(entryId),
      fromState: fromState == null && nullToAbsent
          ? const Value.absent()
          : Value(fromState),
      toState: Value(toState),
      reason: Value(reason),
      sessionId: sessionId == null && nullToAbsent
          ? const Value.absent()
          : Value(sessionId),
      createdAt: Value(createdAt),
    );
  }

  factory StateTransition.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StateTransition(
      id: serializer.fromJson<int>(json['id']),
      entryId: serializer.fromJson<int>(json['entryId']),
      fromState: serializer.fromJson<String?>(json['fromState']),
      toState: serializer.fromJson<String>(json['toState']),
      reason: serializer.fromJson<String>(json['reason']),
      sessionId: serializer.fromJson<int?>(json['sessionId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'entryId': serializer.toJson<int>(entryId),
      'fromState': serializer.toJson<String?>(fromState),
      'toState': serializer.toJson<String>(toState),
      'reason': serializer.toJson<String>(reason),
      'sessionId': serializer.toJson<int?>(sessionId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  StateTransition copyWith({
    int? id,
    int? entryId,
    Value<String?> fromState = const Value.absent(),
    String? toState,
    String? reason,
    Value<int?> sessionId = const Value.absent(),
    DateTime? createdAt,
  }) => StateTransition(
    id: id ?? this.id,
    entryId: entryId ?? this.entryId,
    fromState: fromState.present ? fromState.value : this.fromState,
    toState: toState ?? this.toState,
    reason: reason ?? this.reason,
    sessionId: sessionId.present ? sessionId.value : this.sessionId,
    createdAt: createdAt ?? this.createdAt,
  );
  StateTransition copyWithCompanion(StateTransitionsCompanion data) {
    return StateTransition(
      id: data.id.present ? data.id.value : this.id,
      entryId: data.entryId.present ? data.entryId.value : this.entryId,
      fromState: data.fromState.present ? data.fromState.value : this.fromState,
      toState: data.toState.present ? data.toState.value : this.toState,
      reason: data.reason.present ? data.reason.value : this.reason,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StateTransition(')
          ..write('id: $id, ')
          ..write('entryId: $entryId, ')
          ..write('fromState: $fromState, ')
          ..write('toState: $toState, ')
          ..write('reason: $reason, ')
          ..write('sessionId: $sessionId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    entryId,
    fromState,
    toState,
    reason,
    sessionId,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StateTransition &&
          other.id == this.id &&
          other.entryId == this.entryId &&
          other.fromState == this.fromState &&
          other.toState == this.toState &&
          other.reason == this.reason &&
          other.sessionId == this.sessionId &&
          other.createdAt == this.createdAt);
}

class StateTransitionsCompanion extends UpdateCompanion<StateTransition> {
  final Value<int> id;
  final Value<int> entryId;
  final Value<String?> fromState;
  final Value<String> toState;
  final Value<String> reason;
  final Value<int?> sessionId;
  final Value<DateTime> createdAt;
  const StateTransitionsCompanion({
    this.id = const Value.absent(),
    this.entryId = const Value.absent(),
    this.fromState = const Value.absent(),
    this.toState = const Value.absent(),
    this.reason = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  StateTransitionsCompanion.insert({
    this.id = const Value.absent(),
    required int entryId,
    this.fromState = const Value.absent(),
    required String toState,
    required String reason,
    this.sessionId = const Value.absent(),
    required DateTime createdAt,
  }) : entryId = Value(entryId),
       toState = Value(toState),
       reason = Value(reason),
       createdAt = Value(createdAt);
  static Insertable<StateTransition> custom({
    Expression<int>? id,
    Expression<int>? entryId,
    Expression<String>? fromState,
    Expression<String>? toState,
    Expression<String>? reason,
    Expression<int>? sessionId,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entryId != null) 'entry_id': entryId,
      if (fromState != null) 'from_state': fromState,
      if (toState != null) 'to_state': toState,
      if (reason != null) 'reason': reason,
      if (sessionId != null) 'session_id': sessionId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  StateTransitionsCompanion copyWith({
    Value<int>? id,
    Value<int>? entryId,
    Value<String?>? fromState,
    Value<String>? toState,
    Value<String>? reason,
    Value<int?>? sessionId,
    Value<DateTime>? createdAt,
  }) {
    return StateTransitionsCompanion(
      id: id ?? this.id,
      entryId: entryId ?? this.entryId,
      fromState: fromState ?? this.fromState,
      toState: toState ?? this.toState,
      reason: reason ?? this.reason,
      sessionId: sessionId ?? this.sessionId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (entryId.present) {
      map['entry_id'] = Variable<int>(entryId.value);
    }
    if (fromState.present) {
      map['from_state'] = Variable<String>(fromState.value);
    }
    if (toState.present) {
      map['to_state'] = Variable<String>(toState.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<int>(sessionId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StateTransitionsCompanion(')
          ..write('id: $id, ')
          ..write('entryId: $entryId, ')
          ..write('fromState: $fromState, ')
          ..write('toState: $toState, ')
          ..write('reason: $reason, ')
          ..write('sessionId: $sessionId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $FsrsCardsTable extends FsrsCards
    with TableInfo<$FsrsCardsTable, FsrsCard> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FsrsCardsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _entryIdMeta = const VerificationMeta(
    'entryId',
  );
  @override
  late final GeneratedColumn<int> entryId = GeneratedColumn<int>(
    'entry_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES lexical_entries (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _languageMeta = const VerificationMeta(
    'language',
  );
  @override
  late final GeneratedColumn<String> language = GeneratedColumn<String>(
    'language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _promptMeta = const VerificationMeta('prompt');
  @override
  late final GeneratedColumn<String> prompt = GeneratedColumn<String>(
    'prompt',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _answerMeta = const VerificationMeta('answer');
  @override
  late final GeneratedColumn<String> answer = GeneratedColumn<String>(
    'answer',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hintMeta = const VerificationMeta('hint');
  @override
  late final GeneratedColumn<String> hint = GeneratedColumn<String>(
    'hint',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _accentKindMeta = const VerificationMeta(
    'accentKind',
  );
  @override
  late final GeneratedColumn<String> accentKind = GeneratedColumn<String>(
    'accent_kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('sage'),
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _fsrsStateMeta = const VerificationMeta(
    'fsrsState',
  );
  @override
  late final GeneratedColumn<int> fsrsState = GeneratedColumn<int>(
    'fsrs_state',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _stepMeta = const VerificationMeta('step');
  @override
  late final GeneratedColumn<int> step = GeneratedColumn<int>(
    'step',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stabilityMeta = const VerificationMeta(
    'stability',
  );
  @override
  late final GeneratedColumn<double> stability = GeneratedColumn<double>(
    'stability',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _difficultyMeta = const VerificationMeta(
    'difficulty',
  );
  @override
  late final GeneratedColumn<double> difficulty = GeneratedColumn<double>(
    'difficulty',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dueAtMeta = const VerificationMeta('dueAt');
  @override
  late final GeneratedColumn<DateTime> dueAt = GeneratedColumn<DateTime>(
    'due_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastReviewAtMeta = const VerificationMeta(
    'lastReviewAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastReviewAt = GeneratedColumn<DateTime>(
    'last_review_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reviewCountMeta = const VerificationMeta(
    'reviewCount',
  );
  @override
  late final GeneratedColumn<int> reviewCount = GeneratedColumn<int>(
    'review_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    entryId,
    language,
    prompt,
    answer,
    hint,
    accentKind,
    isActive,
    fsrsState,
    step,
    stability,
    difficulty,
    dueAt,
    lastReviewAt,
    reviewCount,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fsrs_cards';
  @override
  VerificationContext validateIntegrity(
    Insertable<FsrsCard> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('entry_id')) {
      context.handle(
        _entryIdMeta,
        entryId.isAcceptableOrUnknown(data['entry_id']!, _entryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entryIdMeta);
    }
    if (data.containsKey('language')) {
      context.handle(
        _languageMeta,
        language.isAcceptableOrUnknown(data['language']!, _languageMeta),
      );
    } else if (isInserting) {
      context.missing(_languageMeta);
    }
    if (data.containsKey('prompt')) {
      context.handle(
        _promptMeta,
        prompt.isAcceptableOrUnknown(data['prompt']!, _promptMeta),
      );
    } else if (isInserting) {
      context.missing(_promptMeta);
    }
    if (data.containsKey('answer')) {
      context.handle(
        _answerMeta,
        answer.isAcceptableOrUnknown(data['answer']!, _answerMeta),
      );
    } else if (isInserting) {
      context.missing(_answerMeta);
    }
    if (data.containsKey('hint')) {
      context.handle(
        _hintMeta,
        hint.isAcceptableOrUnknown(data['hint']!, _hintMeta),
      );
    }
    if (data.containsKey('accent_kind')) {
      context.handle(
        _accentKindMeta,
        accentKind.isAcceptableOrUnknown(data['accent_kind']!, _accentKindMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('fsrs_state')) {
      context.handle(
        _fsrsStateMeta,
        fsrsState.isAcceptableOrUnknown(data['fsrs_state']!, _fsrsStateMeta),
      );
    }
    if (data.containsKey('step')) {
      context.handle(
        _stepMeta,
        step.isAcceptableOrUnknown(data['step']!, _stepMeta),
      );
    }
    if (data.containsKey('stability')) {
      context.handle(
        _stabilityMeta,
        stability.isAcceptableOrUnknown(data['stability']!, _stabilityMeta),
      );
    }
    if (data.containsKey('difficulty')) {
      context.handle(
        _difficultyMeta,
        difficulty.isAcceptableOrUnknown(data['difficulty']!, _difficultyMeta),
      );
    }
    if (data.containsKey('due_at')) {
      context.handle(
        _dueAtMeta,
        dueAt.isAcceptableOrUnknown(data['due_at']!, _dueAtMeta),
      );
    } else if (isInserting) {
      context.missing(_dueAtMeta);
    }
    if (data.containsKey('last_review_at')) {
      context.handle(
        _lastReviewAtMeta,
        lastReviewAt.isAcceptableOrUnknown(
          data['last_review_at']!,
          _lastReviewAtMeta,
        ),
      );
    }
    if (data.containsKey('review_count')) {
      context.handle(
        _reviewCountMeta,
        reviewCount.isAcceptableOrUnknown(
          data['review_count']!,
          _reviewCountMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FsrsCard map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FsrsCard(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      entryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}entry_id'],
      )!,
      language: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language'],
      )!,
      prompt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prompt'],
      )!,
      answer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}answer'],
      )!,
      hint: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hint'],
      )!,
      accentKind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}accent_kind'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      fsrsState: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fsrs_state'],
      )!,
      step: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}step'],
      ),
      stability: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}stability'],
      ),
      difficulty: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}difficulty'],
      ),
      dueAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}due_at'],
      )!,
      lastReviewAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_review_at'],
      ),
      reviewCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}review_count'],
      )!,
    );
  }

  @override
  $FsrsCardsTable createAlias(String alias) {
    return $FsrsCardsTable(attachedDatabase, alias);
  }
}

class FsrsCard extends DataClass implements Insertable<FsrsCard> {
  final int id;
  final int entryId;
  final String language;
  final String prompt;
  final String answer;
  final String hint;
  final String accentKind;
  final bool isActive;
  final int fsrsState;
  final int? step;
  final double? stability;
  final double? difficulty;
  final DateTime dueAt;
  final DateTime? lastReviewAt;
  final int reviewCount;
  const FsrsCard({
    required this.id,
    required this.entryId,
    required this.language,
    required this.prompt,
    required this.answer,
    required this.hint,
    required this.accentKind,
    required this.isActive,
    required this.fsrsState,
    this.step,
    this.stability,
    this.difficulty,
    required this.dueAt,
    this.lastReviewAt,
    required this.reviewCount,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['entry_id'] = Variable<int>(entryId);
    map['language'] = Variable<String>(language);
    map['prompt'] = Variable<String>(prompt);
    map['answer'] = Variable<String>(answer);
    map['hint'] = Variable<String>(hint);
    map['accent_kind'] = Variable<String>(accentKind);
    map['is_active'] = Variable<bool>(isActive);
    map['fsrs_state'] = Variable<int>(fsrsState);
    if (!nullToAbsent || step != null) {
      map['step'] = Variable<int>(step);
    }
    if (!nullToAbsent || stability != null) {
      map['stability'] = Variable<double>(stability);
    }
    if (!nullToAbsent || difficulty != null) {
      map['difficulty'] = Variable<double>(difficulty);
    }
    map['due_at'] = Variable<DateTime>(dueAt);
    if (!nullToAbsent || lastReviewAt != null) {
      map['last_review_at'] = Variable<DateTime>(lastReviewAt);
    }
    map['review_count'] = Variable<int>(reviewCount);
    return map;
  }

  FsrsCardsCompanion toCompanion(bool nullToAbsent) {
    return FsrsCardsCompanion(
      id: Value(id),
      entryId: Value(entryId),
      language: Value(language),
      prompt: Value(prompt),
      answer: Value(answer),
      hint: Value(hint),
      accentKind: Value(accentKind),
      isActive: Value(isActive),
      fsrsState: Value(fsrsState),
      step: step == null && nullToAbsent ? const Value.absent() : Value(step),
      stability: stability == null && nullToAbsent
          ? const Value.absent()
          : Value(stability),
      difficulty: difficulty == null && nullToAbsent
          ? const Value.absent()
          : Value(difficulty),
      dueAt: Value(dueAt),
      lastReviewAt: lastReviewAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastReviewAt),
      reviewCount: Value(reviewCount),
    );
  }

  factory FsrsCard.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FsrsCard(
      id: serializer.fromJson<int>(json['id']),
      entryId: serializer.fromJson<int>(json['entryId']),
      language: serializer.fromJson<String>(json['language']),
      prompt: serializer.fromJson<String>(json['prompt']),
      answer: serializer.fromJson<String>(json['answer']),
      hint: serializer.fromJson<String>(json['hint']),
      accentKind: serializer.fromJson<String>(json['accentKind']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      fsrsState: serializer.fromJson<int>(json['fsrsState']),
      step: serializer.fromJson<int?>(json['step']),
      stability: serializer.fromJson<double?>(json['stability']),
      difficulty: serializer.fromJson<double?>(json['difficulty']),
      dueAt: serializer.fromJson<DateTime>(json['dueAt']),
      lastReviewAt: serializer.fromJson<DateTime?>(json['lastReviewAt']),
      reviewCount: serializer.fromJson<int>(json['reviewCount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'entryId': serializer.toJson<int>(entryId),
      'language': serializer.toJson<String>(language),
      'prompt': serializer.toJson<String>(prompt),
      'answer': serializer.toJson<String>(answer),
      'hint': serializer.toJson<String>(hint),
      'accentKind': serializer.toJson<String>(accentKind),
      'isActive': serializer.toJson<bool>(isActive),
      'fsrsState': serializer.toJson<int>(fsrsState),
      'step': serializer.toJson<int?>(step),
      'stability': serializer.toJson<double?>(stability),
      'difficulty': serializer.toJson<double?>(difficulty),
      'dueAt': serializer.toJson<DateTime>(dueAt),
      'lastReviewAt': serializer.toJson<DateTime?>(lastReviewAt),
      'reviewCount': serializer.toJson<int>(reviewCount),
    };
  }

  FsrsCard copyWith({
    int? id,
    int? entryId,
    String? language,
    String? prompt,
    String? answer,
    String? hint,
    String? accentKind,
    bool? isActive,
    int? fsrsState,
    Value<int?> step = const Value.absent(),
    Value<double?> stability = const Value.absent(),
    Value<double?> difficulty = const Value.absent(),
    DateTime? dueAt,
    Value<DateTime?> lastReviewAt = const Value.absent(),
    int? reviewCount,
  }) => FsrsCard(
    id: id ?? this.id,
    entryId: entryId ?? this.entryId,
    language: language ?? this.language,
    prompt: prompt ?? this.prompt,
    answer: answer ?? this.answer,
    hint: hint ?? this.hint,
    accentKind: accentKind ?? this.accentKind,
    isActive: isActive ?? this.isActive,
    fsrsState: fsrsState ?? this.fsrsState,
    step: step.present ? step.value : this.step,
    stability: stability.present ? stability.value : this.stability,
    difficulty: difficulty.present ? difficulty.value : this.difficulty,
    dueAt: dueAt ?? this.dueAt,
    lastReviewAt: lastReviewAt.present ? lastReviewAt.value : this.lastReviewAt,
    reviewCount: reviewCount ?? this.reviewCount,
  );
  FsrsCard copyWithCompanion(FsrsCardsCompanion data) {
    return FsrsCard(
      id: data.id.present ? data.id.value : this.id,
      entryId: data.entryId.present ? data.entryId.value : this.entryId,
      language: data.language.present ? data.language.value : this.language,
      prompt: data.prompt.present ? data.prompt.value : this.prompt,
      answer: data.answer.present ? data.answer.value : this.answer,
      hint: data.hint.present ? data.hint.value : this.hint,
      accentKind: data.accentKind.present
          ? data.accentKind.value
          : this.accentKind,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      fsrsState: data.fsrsState.present ? data.fsrsState.value : this.fsrsState,
      step: data.step.present ? data.step.value : this.step,
      stability: data.stability.present ? data.stability.value : this.stability,
      difficulty: data.difficulty.present
          ? data.difficulty.value
          : this.difficulty,
      dueAt: data.dueAt.present ? data.dueAt.value : this.dueAt,
      lastReviewAt: data.lastReviewAt.present
          ? data.lastReviewAt.value
          : this.lastReviewAt,
      reviewCount: data.reviewCount.present
          ? data.reviewCount.value
          : this.reviewCount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FsrsCard(')
          ..write('id: $id, ')
          ..write('entryId: $entryId, ')
          ..write('language: $language, ')
          ..write('prompt: $prompt, ')
          ..write('answer: $answer, ')
          ..write('hint: $hint, ')
          ..write('accentKind: $accentKind, ')
          ..write('isActive: $isActive, ')
          ..write('fsrsState: $fsrsState, ')
          ..write('step: $step, ')
          ..write('stability: $stability, ')
          ..write('difficulty: $difficulty, ')
          ..write('dueAt: $dueAt, ')
          ..write('lastReviewAt: $lastReviewAt, ')
          ..write('reviewCount: $reviewCount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    entryId,
    language,
    prompt,
    answer,
    hint,
    accentKind,
    isActive,
    fsrsState,
    step,
    stability,
    difficulty,
    dueAt,
    lastReviewAt,
    reviewCount,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FsrsCard &&
          other.id == this.id &&
          other.entryId == this.entryId &&
          other.language == this.language &&
          other.prompt == this.prompt &&
          other.answer == this.answer &&
          other.hint == this.hint &&
          other.accentKind == this.accentKind &&
          other.isActive == this.isActive &&
          other.fsrsState == this.fsrsState &&
          other.step == this.step &&
          other.stability == this.stability &&
          other.difficulty == this.difficulty &&
          other.dueAt == this.dueAt &&
          other.lastReviewAt == this.lastReviewAt &&
          other.reviewCount == this.reviewCount);
}

class FsrsCardsCompanion extends UpdateCompanion<FsrsCard> {
  final Value<int> id;
  final Value<int> entryId;
  final Value<String> language;
  final Value<String> prompt;
  final Value<String> answer;
  final Value<String> hint;
  final Value<String> accentKind;
  final Value<bool> isActive;
  final Value<int> fsrsState;
  final Value<int?> step;
  final Value<double?> stability;
  final Value<double?> difficulty;
  final Value<DateTime> dueAt;
  final Value<DateTime?> lastReviewAt;
  final Value<int> reviewCount;
  const FsrsCardsCompanion({
    this.id = const Value.absent(),
    this.entryId = const Value.absent(),
    this.language = const Value.absent(),
    this.prompt = const Value.absent(),
    this.answer = const Value.absent(),
    this.hint = const Value.absent(),
    this.accentKind = const Value.absent(),
    this.isActive = const Value.absent(),
    this.fsrsState = const Value.absent(),
    this.step = const Value.absent(),
    this.stability = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.dueAt = const Value.absent(),
    this.lastReviewAt = const Value.absent(),
    this.reviewCount = const Value.absent(),
  });
  FsrsCardsCompanion.insert({
    this.id = const Value.absent(),
    required int entryId,
    required String language,
    required String prompt,
    required String answer,
    this.hint = const Value.absent(),
    this.accentKind = const Value.absent(),
    this.isActive = const Value.absent(),
    this.fsrsState = const Value.absent(),
    this.step = const Value.absent(),
    this.stability = const Value.absent(),
    this.difficulty = const Value.absent(),
    required DateTime dueAt,
    this.lastReviewAt = const Value.absent(),
    this.reviewCount = const Value.absent(),
  }) : entryId = Value(entryId),
       language = Value(language),
       prompt = Value(prompt),
       answer = Value(answer),
       dueAt = Value(dueAt);
  static Insertable<FsrsCard> custom({
    Expression<int>? id,
    Expression<int>? entryId,
    Expression<String>? language,
    Expression<String>? prompt,
    Expression<String>? answer,
    Expression<String>? hint,
    Expression<String>? accentKind,
    Expression<bool>? isActive,
    Expression<int>? fsrsState,
    Expression<int>? step,
    Expression<double>? stability,
    Expression<double>? difficulty,
    Expression<DateTime>? dueAt,
    Expression<DateTime>? lastReviewAt,
    Expression<int>? reviewCount,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entryId != null) 'entry_id': entryId,
      if (language != null) 'language': language,
      if (prompt != null) 'prompt': prompt,
      if (answer != null) 'answer': answer,
      if (hint != null) 'hint': hint,
      if (accentKind != null) 'accent_kind': accentKind,
      if (isActive != null) 'is_active': isActive,
      if (fsrsState != null) 'fsrs_state': fsrsState,
      if (step != null) 'step': step,
      if (stability != null) 'stability': stability,
      if (difficulty != null) 'difficulty': difficulty,
      if (dueAt != null) 'due_at': dueAt,
      if (lastReviewAt != null) 'last_review_at': lastReviewAt,
      if (reviewCount != null) 'review_count': reviewCount,
    });
  }

  FsrsCardsCompanion copyWith({
    Value<int>? id,
    Value<int>? entryId,
    Value<String>? language,
    Value<String>? prompt,
    Value<String>? answer,
    Value<String>? hint,
    Value<String>? accentKind,
    Value<bool>? isActive,
    Value<int>? fsrsState,
    Value<int?>? step,
    Value<double?>? stability,
    Value<double?>? difficulty,
    Value<DateTime>? dueAt,
    Value<DateTime?>? lastReviewAt,
    Value<int>? reviewCount,
  }) {
    return FsrsCardsCompanion(
      id: id ?? this.id,
      entryId: entryId ?? this.entryId,
      language: language ?? this.language,
      prompt: prompt ?? this.prompt,
      answer: answer ?? this.answer,
      hint: hint ?? this.hint,
      accentKind: accentKind ?? this.accentKind,
      isActive: isActive ?? this.isActive,
      fsrsState: fsrsState ?? this.fsrsState,
      step: step ?? this.step,
      stability: stability ?? this.stability,
      difficulty: difficulty ?? this.difficulty,
      dueAt: dueAt ?? this.dueAt,
      lastReviewAt: lastReviewAt ?? this.lastReviewAt,
      reviewCount: reviewCount ?? this.reviewCount,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (entryId.present) {
      map['entry_id'] = Variable<int>(entryId.value);
    }
    if (language.present) {
      map['language'] = Variable<String>(language.value);
    }
    if (prompt.present) {
      map['prompt'] = Variable<String>(prompt.value);
    }
    if (answer.present) {
      map['answer'] = Variable<String>(answer.value);
    }
    if (hint.present) {
      map['hint'] = Variable<String>(hint.value);
    }
    if (accentKind.present) {
      map['accent_kind'] = Variable<String>(accentKind.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (fsrsState.present) {
      map['fsrs_state'] = Variable<int>(fsrsState.value);
    }
    if (step.present) {
      map['step'] = Variable<int>(step.value);
    }
    if (stability.present) {
      map['stability'] = Variable<double>(stability.value);
    }
    if (difficulty.present) {
      map['difficulty'] = Variable<double>(difficulty.value);
    }
    if (dueAt.present) {
      map['due_at'] = Variable<DateTime>(dueAt.value);
    }
    if (lastReviewAt.present) {
      map['last_review_at'] = Variable<DateTime>(lastReviewAt.value);
    }
    if (reviewCount.present) {
      map['review_count'] = Variable<int>(reviewCount.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FsrsCardsCompanion(')
          ..write('id: $id, ')
          ..write('entryId: $entryId, ')
          ..write('language: $language, ')
          ..write('prompt: $prompt, ')
          ..write('answer: $answer, ')
          ..write('hint: $hint, ')
          ..write('accentKind: $accentKind, ')
          ..write('isActive: $isActive, ')
          ..write('fsrsState: $fsrsState, ')
          ..write('step: $step, ')
          ..write('stability: $stability, ')
          ..write('difficulty: $difficulty, ')
          ..write('dueAt: $dueAt, ')
          ..write('lastReviewAt: $lastReviewAt, ')
          ..write('reviewCount: $reviewCount')
          ..write(')'))
        .toString();
  }
}

class $FsrsReviewLogsTable extends FsrsReviewLogs
    with TableInfo<$FsrsReviewLogsTable, FsrsReviewLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FsrsReviewLogsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _cardIdMeta = const VerificationMeta('cardId');
  @override
  late final GeneratedColumn<int> cardId = GeneratedColumn<int>(
    'card_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES fsrs_cards (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _entryIdMeta = const VerificationMeta(
    'entryId',
  );
  @override
  late final GeneratedColumn<int> entryId = GeneratedColumn<int>(
    'entry_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES lexical_entries (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _languageMeta = const VerificationMeta(
    'language',
  );
  @override
  late final GeneratedColumn<String> language = GeneratedColumn<String>(
    'language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ratingMeta = const VerificationMeta('rating');
  @override
  late final GeneratedColumn<int> rating = GeneratedColumn<int>(
    'rating',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reviewAtMeta = const VerificationMeta(
    'reviewAt',
  );
  @override
  late final GeneratedColumn<DateTime> reviewAt = GeneratedColumn<DateTime>(
    'review_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stateBeforeMeta = const VerificationMeta(
    'stateBefore',
  );
  @override
  late final GeneratedColumn<int> stateBefore = GeneratedColumn<int>(
    'state_before',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stabilityAfterMeta = const VerificationMeta(
    'stabilityAfter',
  );
  @override
  late final GeneratedColumn<double> stabilityAfter = GeneratedColumn<double>(
    'stability_after',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _difficultyAfterMeta = const VerificationMeta(
    'difficultyAfter',
  );
  @override
  late final GeneratedColumn<double> difficultyAfter = GeneratedColumn<double>(
    'difficulty_after',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    cardId,
    entryId,
    language,
    rating,
    reviewAt,
    stateBefore,
    stabilityAfter,
    difficultyAfter,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fsrs_review_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<FsrsReviewLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('card_id')) {
      context.handle(
        _cardIdMeta,
        cardId.isAcceptableOrUnknown(data['card_id']!, _cardIdMeta),
      );
    } else if (isInserting) {
      context.missing(_cardIdMeta);
    }
    if (data.containsKey('entry_id')) {
      context.handle(
        _entryIdMeta,
        entryId.isAcceptableOrUnknown(data['entry_id']!, _entryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entryIdMeta);
    }
    if (data.containsKey('language')) {
      context.handle(
        _languageMeta,
        language.isAcceptableOrUnknown(data['language']!, _languageMeta),
      );
    } else if (isInserting) {
      context.missing(_languageMeta);
    }
    if (data.containsKey('rating')) {
      context.handle(
        _ratingMeta,
        rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta),
      );
    } else if (isInserting) {
      context.missing(_ratingMeta);
    }
    if (data.containsKey('review_at')) {
      context.handle(
        _reviewAtMeta,
        reviewAt.isAcceptableOrUnknown(data['review_at']!, _reviewAtMeta),
      );
    } else if (isInserting) {
      context.missing(_reviewAtMeta);
    }
    if (data.containsKey('state_before')) {
      context.handle(
        _stateBeforeMeta,
        stateBefore.isAcceptableOrUnknown(
          data['state_before']!,
          _stateBeforeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_stateBeforeMeta);
    }
    if (data.containsKey('stability_after')) {
      context.handle(
        _stabilityAfterMeta,
        stabilityAfter.isAcceptableOrUnknown(
          data['stability_after']!,
          _stabilityAfterMeta,
        ),
      );
    }
    if (data.containsKey('difficulty_after')) {
      context.handle(
        _difficultyAfterMeta,
        difficultyAfter.isAcceptableOrUnknown(
          data['difficulty_after']!,
          _difficultyAfterMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FsrsReviewLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FsrsReviewLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      cardId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}card_id'],
      )!,
      entryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}entry_id'],
      )!,
      language: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language'],
      )!,
      rating: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rating'],
      )!,
      reviewAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}review_at'],
      )!,
      stateBefore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}state_before'],
      )!,
      stabilityAfter: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}stability_after'],
      ),
      difficultyAfter: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}difficulty_after'],
      ),
    );
  }

  @override
  $FsrsReviewLogsTable createAlias(String alias) {
    return $FsrsReviewLogsTable(attachedDatabase, alias);
  }
}

class FsrsReviewLog extends DataClass implements Insertable<FsrsReviewLog> {
  final int id;
  final int cardId;
  final int entryId;
  final String language;
  final int rating;
  final DateTime reviewAt;
  final int stateBefore;
  final double? stabilityAfter;
  final double? difficultyAfter;
  const FsrsReviewLog({
    required this.id,
    required this.cardId,
    required this.entryId,
    required this.language,
    required this.rating,
    required this.reviewAt,
    required this.stateBefore,
    this.stabilityAfter,
    this.difficultyAfter,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['card_id'] = Variable<int>(cardId);
    map['entry_id'] = Variable<int>(entryId);
    map['language'] = Variable<String>(language);
    map['rating'] = Variable<int>(rating);
    map['review_at'] = Variable<DateTime>(reviewAt);
    map['state_before'] = Variable<int>(stateBefore);
    if (!nullToAbsent || stabilityAfter != null) {
      map['stability_after'] = Variable<double>(stabilityAfter);
    }
    if (!nullToAbsent || difficultyAfter != null) {
      map['difficulty_after'] = Variable<double>(difficultyAfter);
    }
    return map;
  }

  FsrsReviewLogsCompanion toCompanion(bool nullToAbsent) {
    return FsrsReviewLogsCompanion(
      id: Value(id),
      cardId: Value(cardId),
      entryId: Value(entryId),
      language: Value(language),
      rating: Value(rating),
      reviewAt: Value(reviewAt),
      stateBefore: Value(stateBefore),
      stabilityAfter: stabilityAfter == null && nullToAbsent
          ? const Value.absent()
          : Value(stabilityAfter),
      difficultyAfter: difficultyAfter == null && nullToAbsent
          ? const Value.absent()
          : Value(difficultyAfter),
    );
  }

  factory FsrsReviewLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FsrsReviewLog(
      id: serializer.fromJson<int>(json['id']),
      cardId: serializer.fromJson<int>(json['cardId']),
      entryId: serializer.fromJson<int>(json['entryId']),
      language: serializer.fromJson<String>(json['language']),
      rating: serializer.fromJson<int>(json['rating']),
      reviewAt: serializer.fromJson<DateTime>(json['reviewAt']),
      stateBefore: serializer.fromJson<int>(json['stateBefore']),
      stabilityAfter: serializer.fromJson<double?>(json['stabilityAfter']),
      difficultyAfter: serializer.fromJson<double?>(json['difficultyAfter']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'cardId': serializer.toJson<int>(cardId),
      'entryId': serializer.toJson<int>(entryId),
      'language': serializer.toJson<String>(language),
      'rating': serializer.toJson<int>(rating),
      'reviewAt': serializer.toJson<DateTime>(reviewAt),
      'stateBefore': serializer.toJson<int>(stateBefore),
      'stabilityAfter': serializer.toJson<double?>(stabilityAfter),
      'difficultyAfter': serializer.toJson<double?>(difficultyAfter),
    };
  }

  FsrsReviewLog copyWith({
    int? id,
    int? cardId,
    int? entryId,
    String? language,
    int? rating,
    DateTime? reviewAt,
    int? stateBefore,
    Value<double?> stabilityAfter = const Value.absent(),
    Value<double?> difficultyAfter = const Value.absent(),
  }) => FsrsReviewLog(
    id: id ?? this.id,
    cardId: cardId ?? this.cardId,
    entryId: entryId ?? this.entryId,
    language: language ?? this.language,
    rating: rating ?? this.rating,
    reviewAt: reviewAt ?? this.reviewAt,
    stateBefore: stateBefore ?? this.stateBefore,
    stabilityAfter: stabilityAfter.present
        ? stabilityAfter.value
        : this.stabilityAfter,
    difficultyAfter: difficultyAfter.present
        ? difficultyAfter.value
        : this.difficultyAfter,
  );
  FsrsReviewLog copyWithCompanion(FsrsReviewLogsCompanion data) {
    return FsrsReviewLog(
      id: data.id.present ? data.id.value : this.id,
      cardId: data.cardId.present ? data.cardId.value : this.cardId,
      entryId: data.entryId.present ? data.entryId.value : this.entryId,
      language: data.language.present ? data.language.value : this.language,
      rating: data.rating.present ? data.rating.value : this.rating,
      reviewAt: data.reviewAt.present ? data.reviewAt.value : this.reviewAt,
      stateBefore: data.stateBefore.present
          ? data.stateBefore.value
          : this.stateBefore,
      stabilityAfter: data.stabilityAfter.present
          ? data.stabilityAfter.value
          : this.stabilityAfter,
      difficultyAfter: data.difficultyAfter.present
          ? data.difficultyAfter.value
          : this.difficultyAfter,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FsrsReviewLog(')
          ..write('id: $id, ')
          ..write('cardId: $cardId, ')
          ..write('entryId: $entryId, ')
          ..write('language: $language, ')
          ..write('rating: $rating, ')
          ..write('reviewAt: $reviewAt, ')
          ..write('stateBefore: $stateBefore, ')
          ..write('stabilityAfter: $stabilityAfter, ')
          ..write('difficultyAfter: $difficultyAfter')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    cardId,
    entryId,
    language,
    rating,
    reviewAt,
    stateBefore,
    stabilityAfter,
    difficultyAfter,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FsrsReviewLog &&
          other.id == this.id &&
          other.cardId == this.cardId &&
          other.entryId == this.entryId &&
          other.language == this.language &&
          other.rating == this.rating &&
          other.reviewAt == this.reviewAt &&
          other.stateBefore == this.stateBefore &&
          other.stabilityAfter == this.stabilityAfter &&
          other.difficultyAfter == this.difficultyAfter);
}

class FsrsReviewLogsCompanion extends UpdateCompanion<FsrsReviewLog> {
  final Value<int> id;
  final Value<int> cardId;
  final Value<int> entryId;
  final Value<String> language;
  final Value<int> rating;
  final Value<DateTime> reviewAt;
  final Value<int> stateBefore;
  final Value<double?> stabilityAfter;
  final Value<double?> difficultyAfter;
  const FsrsReviewLogsCompanion({
    this.id = const Value.absent(),
    this.cardId = const Value.absent(),
    this.entryId = const Value.absent(),
    this.language = const Value.absent(),
    this.rating = const Value.absent(),
    this.reviewAt = const Value.absent(),
    this.stateBefore = const Value.absent(),
    this.stabilityAfter = const Value.absent(),
    this.difficultyAfter = const Value.absent(),
  });
  FsrsReviewLogsCompanion.insert({
    this.id = const Value.absent(),
    required int cardId,
    required int entryId,
    required String language,
    required int rating,
    required DateTime reviewAt,
    required int stateBefore,
    this.stabilityAfter = const Value.absent(),
    this.difficultyAfter = const Value.absent(),
  }) : cardId = Value(cardId),
       entryId = Value(entryId),
       language = Value(language),
       rating = Value(rating),
       reviewAt = Value(reviewAt),
       stateBefore = Value(stateBefore);
  static Insertable<FsrsReviewLog> custom({
    Expression<int>? id,
    Expression<int>? cardId,
    Expression<int>? entryId,
    Expression<String>? language,
    Expression<int>? rating,
    Expression<DateTime>? reviewAt,
    Expression<int>? stateBefore,
    Expression<double>? stabilityAfter,
    Expression<double>? difficultyAfter,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cardId != null) 'card_id': cardId,
      if (entryId != null) 'entry_id': entryId,
      if (language != null) 'language': language,
      if (rating != null) 'rating': rating,
      if (reviewAt != null) 'review_at': reviewAt,
      if (stateBefore != null) 'state_before': stateBefore,
      if (stabilityAfter != null) 'stability_after': stabilityAfter,
      if (difficultyAfter != null) 'difficulty_after': difficultyAfter,
    });
  }

  FsrsReviewLogsCompanion copyWith({
    Value<int>? id,
    Value<int>? cardId,
    Value<int>? entryId,
    Value<String>? language,
    Value<int>? rating,
    Value<DateTime>? reviewAt,
    Value<int>? stateBefore,
    Value<double?>? stabilityAfter,
    Value<double?>? difficultyAfter,
  }) {
    return FsrsReviewLogsCompanion(
      id: id ?? this.id,
      cardId: cardId ?? this.cardId,
      entryId: entryId ?? this.entryId,
      language: language ?? this.language,
      rating: rating ?? this.rating,
      reviewAt: reviewAt ?? this.reviewAt,
      stateBefore: stateBefore ?? this.stateBefore,
      stabilityAfter: stabilityAfter ?? this.stabilityAfter,
      difficultyAfter: difficultyAfter ?? this.difficultyAfter,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (cardId.present) {
      map['card_id'] = Variable<int>(cardId.value);
    }
    if (entryId.present) {
      map['entry_id'] = Variable<int>(entryId.value);
    }
    if (language.present) {
      map['language'] = Variable<String>(language.value);
    }
    if (rating.present) {
      map['rating'] = Variable<int>(rating.value);
    }
    if (reviewAt.present) {
      map['review_at'] = Variable<DateTime>(reviewAt.value);
    }
    if (stateBefore.present) {
      map['state_before'] = Variable<int>(stateBefore.value);
    }
    if (stabilityAfter.present) {
      map['stability_after'] = Variable<double>(stabilityAfter.value);
    }
    if (difficultyAfter.present) {
      map['difficulty_after'] = Variable<double>(difficultyAfter.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FsrsReviewLogsCompanion(')
          ..write('id: $id, ')
          ..write('cardId: $cardId, ')
          ..write('entryId: $entryId, ')
          ..write('language: $language, ')
          ..write('rating: $rating, ')
          ..write('reviewAt: $reviewAt, ')
          ..write('stateBefore: $stateBefore, ')
          ..write('stabilityAfter: $stabilityAfter, ')
          ..write('difficultyAfter: $difficultyAfter')
          ..write(')'))
        .toString();
  }
}

class $InboxItemsTable extends InboxItems
    with TableInfo<$InboxItemsTable, InboxItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InboxItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _languageMeta = const VerificationMeta(
    'language',
  );
  @override
  late final GeneratedColumn<String> language = GeneratedColumn<String>(
    'language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _textContentMeta = const VerificationMeta(
    'textContent',
  );
  @override
  late final GeneratedColumn<String> textContent = GeneratedColumn<String>(
    'text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _normalizedHashMeta = const VerificationMeta(
    'normalizedHash',
  );
  @override
  late final GeneratedColumn<String> normalizedHash = GeneratedColumn<String>(
    'normalized_hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bookTitleMeta = const VerificationMeta(
    'bookTitle',
  );
  @override
  late final GeneratedColumn<String> bookTitle = GeneratedColumn<String>(
    'book_title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Shared Capture'),
  );
  static const VerificationMeta _chapterMeta = const VerificationMeta(
    'chapter',
  );
  @override
  late final GeneratedColumn<String> chapter = GeneratedColumn<String>(
    'chapter',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cfiMeta = const VerificationMeta('cfi');
  @override
  late final GeneratedColumn<String> cfi = GeneratedColumn<String>(
    'cfi',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rawColorMeta = const VerificationMeta(
    'rawColor',
  );
  @override
  late final GeneratedColumn<String> rawColor = GeneratedColumn<String>(
    'raw_color',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _intentMeta = const VerificationMeta('intent');
  @override
  late final GeneratedColumn<String> intent = GeneratedColumn<String>(
    'intent',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceTypeMeta = const VerificationMeta(
    'sourceType',
  );
  @override
  late final GeneratedColumn<String> sourceType = GeneratedColumn<String>(
    'source_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isSelectedMeta = const VerificationMeta(
    'isSelected',
  );
  @override
  late final GeneratedColumn<bool> isSelected = GeneratedColumn<bool>(
    'is_selected',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_selected" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isProcessedMeta = const VerificationMeta(
    'isProcessed',
  );
  @override
  late final GeneratedColumn<bool> isProcessed = GeneratedColumn<bool>(
    'is_processed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_processed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _processedAtMeta = const VerificationMeta(
    'processedAt',
  );
  @override
  late final GeneratedColumn<DateTime> processedAt = GeneratedColumn<DateTime>(
    'processed_at',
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    language,
    textContent,
    normalizedHash,
    bookTitle,
    chapter,
    cfi,
    rawColor,
    intent,
    sourceType,
    isSelected,
    isProcessed,
    processedAt,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'inbox_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<InboxItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('language')) {
      context.handle(
        _languageMeta,
        language.isAcceptableOrUnknown(data['language']!, _languageMeta),
      );
    } else if (isInserting) {
      context.missing(_languageMeta);
    }
    if (data.containsKey('text')) {
      context.handle(
        _textContentMeta,
        textContent.isAcceptableOrUnknown(data['text']!, _textContentMeta),
      );
    } else if (isInserting) {
      context.missing(_textContentMeta);
    }
    if (data.containsKey('normalized_hash')) {
      context.handle(
        _normalizedHashMeta,
        normalizedHash.isAcceptableOrUnknown(
          data['normalized_hash']!,
          _normalizedHashMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_normalizedHashMeta);
    }
    if (data.containsKey('book_title')) {
      context.handle(
        _bookTitleMeta,
        bookTitle.isAcceptableOrUnknown(data['book_title']!, _bookTitleMeta),
      );
    }
    if (data.containsKey('chapter')) {
      context.handle(
        _chapterMeta,
        chapter.isAcceptableOrUnknown(data['chapter']!, _chapterMeta),
      );
    }
    if (data.containsKey('cfi')) {
      context.handle(
        _cfiMeta,
        cfi.isAcceptableOrUnknown(data['cfi']!, _cfiMeta),
      );
    }
    if (data.containsKey('raw_color')) {
      context.handle(
        _rawColorMeta,
        rawColor.isAcceptableOrUnknown(data['raw_color']!, _rawColorMeta),
      );
    }
    if (data.containsKey('intent')) {
      context.handle(
        _intentMeta,
        intent.isAcceptableOrUnknown(data['intent']!, _intentMeta),
      );
    } else if (isInserting) {
      context.missing(_intentMeta);
    }
    if (data.containsKey('source_type')) {
      context.handle(
        _sourceTypeMeta,
        sourceType.isAcceptableOrUnknown(data['source_type']!, _sourceTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceTypeMeta);
    }
    if (data.containsKey('is_selected')) {
      context.handle(
        _isSelectedMeta,
        isSelected.isAcceptableOrUnknown(data['is_selected']!, _isSelectedMeta),
      );
    }
    if (data.containsKey('is_processed')) {
      context.handle(
        _isProcessedMeta,
        isProcessed.isAcceptableOrUnknown(
          data['is_processed']!,
          _isProcessedMeta,
        ),
      );
    }
    if (data.containsKey('processed_at')) {
      context.handle(
        _processedAtMeta,
        processedAt.isAcceptableOrUnknown(
          data['processed_at']!,
          _processedAtMeta,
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InboxItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InboxItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      language: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language'],
      )!,
      textContent: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}text'],
      )!,
      normalizedHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}normalized_hash'],
      )!,
      bookTitle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}book_title'],
      )!,
      chapter: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chapter'],
      ),
      cfi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cfi'],
      ),
      rawColor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}raw_color'],
      ),
      intent: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}intent'],
      )!,
      sourceType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_type'],
      )!,
      isSelected: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_selected'],
      )!,
      isProcessed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_processed'],
      )!,
      processedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}processed_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $InboxItemsTable createAlias(String alias) {
    return $InboxItemsTable(attachedDatabase, alias);
  }
}

class InboxItem extends DataClass implements Insertable<InboxItem> {
  final String id;
  final String language;
  final String textContent;
  final String normalizedHash;
  final String bookTitle;
  final String? chapter;
  final String? cfi;
  final String? rawColor;
  final String intent;
  final String sourceType;
  final bool isSelected;
  final bool isProcessed;
  final DateTime? processedAt;
  final DateTime createdAt;
  const InboxItem({
    required this.id,
    required this.language,
    required this.textContent,
    required this.normalizedHash,
    required this.bookTitle,
    this.chapter,
    this.cfi,
    this.rawColor,
    required this.intent,
    required this.sourceType,
    required this.isSelected,
    required this.isProcessed,
    this.processedAt,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['language'] = Variable<String>(language);
    map['text'] = Variable<String>(textContent);
    map['normalized_hash'] = Variable<String>(normalizedHash);
    map['book_title'] = Variable<String>(bookTitle);
    if (!nullToAbsent || chapter != null) {
      map['chapter'] = Variable<String>(chapter);
    }
    if (!nullToAbsent || cfi != null) {
      map['cfi'] = Variable<String>(cfi);
    }
    if (!nullToAbsent || rawColor != null) {
      map['raw_color'] = Variable<String>(rawColor);
    }
    map['intent'] = Variable<String>(intent);
    map['source_type'] = Variable<String>(sourceType);
    map['is_selected'] = Variable<bool>(isSelected);
    map['is_processed'] = Variable<bool>(isProcessed);
    if (!nullToAbsent || processedAt != null) {
      map['processed_at'] = Variable<DateTime>(processedAt);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  InboxItemsCompanion toCompanion(bool nullToAbsent) {
    return InboxItemsCompanion(
      id: Value(id),
      language: Value(language),
      textContent: Value(textContent),
      normalizedHash: Value(normalizedHash),
      bookTitle: Value(bookTitle),
      chapter: chapter == null && nullToAbsent
          ? const Value.absent()
          : Value(chapter),
      cfi: cfi == null && nullToAbsent ? const Value.absent() : Value(cfi),
      rawColor: rawColor == null && nullToAbsent
          ? const Value.absent()
          : Value(rawColor),
      intent: Value(intent),
      sourceType: Value(sourceType),
      isSelected: Value(isSelected),
      isProcessed: Value(isProcessed),
      processedAt: processedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(processedAt),
      createdAt: Value(createdAt),
    );
  }

  factory InboxItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InboxItem(
      id: serializer.fromJson<String>(json['id']),
      language: serializer.fromJson<String>(json['language']),
      textContent: serializer.fromJson<String>(json['textContent']),
      normalizedHash: serializer.fromJson<String>(json['normalizedHash']),
      bookTitle: serializer.fromJson<String>(json['bookTitle']),
      chapter: serializer.fromJson<String?>(json['chapter']),
      cfi: serializer.fromJson<String?>(json['cfi']),
      rawColor: serializer.fromJson<String?>(json['rawColor']),
      intent: serializer.fromJson<String>(json['intent']),
      sourceType: serializer.fromJson<String>(json['sourceType']),
      isSelected: serializer.fromJson<bool>(json['isSelected']),
      isProcessed: serializer.fromJson<bool>(json['isProcessed']),
      processedAt: serializer.fromJson<DateTime?>(json['processedAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'language': serializer.toJson<String>(language),
      'textContent': serializer.toJson<String>(textContent),
      'normalizedHash': serializer.toJson<String>(normalizedHash),
      'bookTitle': serializer.toJson<String>(bookTitle),
      'chapter': serializer.toJson<String?>(chapter),
      'cfi': serializer.toJson<String?>(cfi),
      'rawColor': serializer.toJson<String?>(rawColor),
      'intent': serializer.toJson<String>(intent),
      'sourceType': serializer.toJson<String>(sourceType),
      'isSelected': serializer.toJson<bool>(isSelected),
      'isProcessed': serializer.toJson<bool>(isProcessed),
      'processedAt': serializer.toJson<DateTime?>(processedAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  InboxItem copyWith({
    String? id,
    String? language,
    String? textContent,
    String? normalizedHash,
    String? bookTitle,
    Value<String?> chapter = const Value.absent(),
    Value<String?> cfi = const Value.absent(),
    Value<String?> rawColor = const Value.absent(),
    String? intent,
    String? sourceType,
    bool? isSelected,
    bool? isProcessed,
    Value<DateTime?> processedAt = const Value.absent(),
    DateTime? createdAt,
  }) => InboxItem(
    id: id ?? this.id,
    language: language ?? this.language,
    textContent: textContent ?? this.textContent,
    normalizedHash: normalizedHash ?? this.normalizedHash,
    bookTitle: bookTitle ?? this.bookTitle,
    chapter: chapter.present ? chapter.value : this.chapter,
    cfi: cfi.present ? cfi.value : this.cfi,
    rawColor: rawColor.present ? rawColor.value : this.rawColor,
    intent: intent ?? this.intent,
    sourceType: sourceType ?? this.sourceType,
    isSelected: isSelected ?? this.isSelected,
    isProcessed: isProcessed ?? this.isProcessed,
    processedAt: processedAt.present ? processedAt.value : this.processedAt,
    createdAt: createdAt ?? this.createdAt,
  );
  InboxItem copyWithCompanion(InboxItemsCompanion data) {
    return InboxItem(
      id: data.id.present ? data.id.value : this.id,
      language: data.language.present ? data.language.value : this.language,
      textContent: data.textContent.present
          ? data.textContent.value
          : this.textContent,
      normalizedHash: data.normalizedHash.present
          ? data.normalizedHash.value
          : this.normalizedHash,
      bookTitle: data.bookTitle.present ? data.bookTitle.value : this.bookTitle,
      chapter: data.chapter.present ? data.chapter.value : this.chapter,
      cfi: data.cfi.present ? data.cfi.value : this.cfi,
      rawColor: data.rawColor.present ? data.rawColor.value : this.rawColor,
      intent: data.intent.present ? data.intent.value : this.intent,
      sourceType: data.sourceType.present
          ? data.sourceType.value
          : this.sourceType,
      isSelected: data.isSelected.present
          ? data.isSelected.value
          : this.isSelected,
      isProcessed: data.isProcessed.present
          ? data.isProcessed.value
          : this.isProcessed,
      processedAt: data.processedAt.present
          ? data.processedAt.value
          : this.processedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InboxItem(')
          ..write('id: $id, ')
          ..write('language: $language, ')
          ..write('textContent: $textContent, ')
          ..write('normalizedHash: $normalizedHash, ')
          ..write('bookTitle: $bookTitle, ')
          ..write('chapter: $chapter, ')
          ..write('cfi: $cfi, ')
          ..write('rawColor: $rawColor, ')
          ..write('intent: $intent, ')
          ..write('sourceType: $sourceType, ')
          ..write('isSelected: $isSelected, ')
          ..write('isProcessed: $isProcessed, ')
          ..write('processedAt: $processedAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    language,
    textContent,
    normalizedHash,
    bookTitle,
    chapter,
    cfi,
    rawColor,
    intent,
    sourceType,
    isSelected,
    isProcessed,
    processedAt,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InboxItem &&
          other.id == this.id &&
          other.language == this.language &&
          other.textContent == this.textContent &&
          other.normalizedHash == this.normalizedHash &&
          other.bookTitle == this.bookTitle &&
          other.chapter == this.chapter &&
          other.cfi == this.cfi &&
          other.rawColor == this.rawColor &&
          other.intent == this.intent &&
          other.sourceType == this.sourceType &&
          other.isSelected == this.isSelected &&
          other.isProcessed == this.isProcessed &&
          other.processedAt == this.processedAt &&
          other.createdAt == this.createdAt);
}

class InboxItemsCompanion extends UpdateCompanion<InboxItem> {
  final Value<String> id;
  final Value<String> language;
  final Value<String> textContent;
  final Value<String> normalizedHash;
  final Value<String> bookTitle;
  final Value<String?> chapter;
  final Value<String?> cfi;
  final Value<String?> rawColor;
  final Value<String> intent;
  final Value<String> sourceType;
  final Value<bool> isSelected;
  final Value<bool> isProcessed;
  final Value<DateTime?> processedAt;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const InboxItemsCompanion({
    this.id = const Value.absent(),
    this.language = const Value.absent(),
    this.textContent = const Value.absent(),
    this.normalizedHash = const Value.absent(),
    this.bookTitle = const Value.absent(),
    this.chapter = const Value.absent(),
    this.cfi = const Value.absent(),
    this.rawColor = const Value.absent(),
    this.intent = const Value.absent(),
    this.sourceType = const Value.absent(),
    this.isSelected = const Value.absent(),
    this.isProcessed = const Value.absent(),
    this.processedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InboxItemsCompanion.insert({
    required String id,
    required String language,
    required String textContent,
    required String normalizedHash,
    this.bookTitle = const Value.absent(),
    this.chapter = const Value.absent(),
    this.cfi = const Value.absent(),
    this.rawColor = const Value.absent(),
    required String intent,
    required String sourceType,
    this.isSelected = const Value.absent(),
    this.isProcessed = const Value.absent(),
    this.processedAt = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       language = Value(language),
       textContent = Value(textContent),
       normalizedHash = Value(normalizedHash),
       intent = Value(intent),
       sourceType = Value(sourceType),
       createdAt = Value(createdAt);
  static Insertable<InboxItem> custom({
    Expression<String>? id,
    Expression<String>? language,
    Expression<String>? textContent,
    Expression<String>? normalizedHash,
    Expression<String>? bookTitle,
    Expression<String>? chapter,
    Expression<String>? cfi,
    Expression<String>? rawColor,
    Expression<String>? intent,
    Expression<String>? sourceType,
    Expression<bool>? isSelected,
    Expression<bool>? isProcessed,
    Expression<DateTime>? processedAt,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (language != null) 'language': language,
      if (textContent != null) 'text': textContent,
      if (normalizedHash != null) 'normalized_hash': normalizedHash,
      if (bookTitle != null) 'book_title': bookTitle,
      if (chapter != null) 'chapter': chapter,
      if (cfi != null) 'cfi': cfi,
      if (rawColor != null) 'raw_color': rawColor,
      if (intent != null) 'intent': intent,
      if (sourceType != null) 'source_type': sourceType,
      if (isSelected != null) 'is_selected': isSelected,
      if (isProcessed != null) 'is_processed': isProcessed,
      if (processedAt != null) 'processed_at': processedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InboxItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? language,
    Value<String>? textContent,
    Value<String>? normalizedHash,
    Value<String>? bookTitle,
    Value<String?>? chapter,
    Value<String?>? cfi,
    Value<String?>? rawColor,
    Value<String>? intent,
    Value<String>? sourceType,
    Value<bool>? isSelected,
    Value<bool>? isProcessed,
    Value<DateTime?>? processedAt,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return InboxItemsCompanion(
      id: id ?? this.id,
      language: language ?? this.language,
      textContent: textContent ?? this.textContent,
      normalizedHash: normalizedHash ?? this.normalizedHash,
      bookTitle: bookTitle ?? this.bookTitle,
      chapter: chapter ?? this.chapter,
      cfi: cfi ?? this.cfi,
      rawColor: rawColor ?? this.rawColor,
      intent: intent ?? this.intent,
      sourceType: sourceType ?? this.sourceType,
      isSelected: isSelected ?? this.isSelected,
      isProcessed: isProcessed ?? this.isProcessed,
      processedAt: processedAt ?? this.processedAt,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (language.present) {
      map['language'] = Variable<String>(language.value);
    }
    if (textContent.present) {
      map['text'] = Variable<String>(textContent.value);
    }
    if (normalizedHash.present) {
      map['normalized_hash'] = Variable<String>(normalizedHash.value);
    }
    if (bookTitle.present) {
      map['book_title'] = Variable<String>(bookTitle.value);
    }
    if (chapter.present) {
      map['chapter'] = Variable<String>(chapter.value);
    }
    if (cfi.present) {
      map['cfi'] = Variable<String>(cfi.value);
    }
    if (rawColor.present) {
      map['raw_color'] = Variable<String>(rawColor.value);
    }
    if (intent.present) {
      map['intent'] = Variable<String>(intent.value);
    }
    if (sourceType.present) {
      map['source_type'] = Variable<String>(sourceType.value);
    }
    if (isSelected.present) {
      map['is_selected'] = Variable<bool>(isSelected.value);
    }
    if (isProcessed.present) {
      map['is_processed'] = Variable<bool>(isProcessed.value);
    }
    if (processedAt.present) {
      map['processed_at'] = Variable<DateTime>(processedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InboxItemsCompanion(')
          ..write('id: $id, ')
          ..write('language: $language, ')
          ..write('textContent: $textContent, ')
          ..write('normalizedHash: $normalizedHash, ')
          ..write('bookTitle: $bookTitle, ')
          ..write('chapter: $chapter, ')
          ..write('cfi: $cfi, ')
          ..write('rawColor: $rawColor, ')
          ..write('intent: $intent, ')
          ..write('sourceType: $sourceType, ')
          ..write('isSelected: $isSelected, ')
          ..write('isProcessed: $isProcessed, ')
          ..write('processedAt: $processedAt, ')
          ..write('createdAt: $createdAt, ')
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

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $LexicalEntriesTable lexicalEntries = $LexicalEntriesTable(this);
  late final $EntryExamplesTable entryExamples = $EntryExamplesTable(this);
  late final $SessionsTable sessions = $SessionsTable(this);
  late final $StateTransitionsTable stateTransitions = $StateTransitionsTable(
    this,
  );
  late final $FsrsCardsTable fsrsCards = $FsrsCardsTable(this);
  late final $FsrsReviewLogsTable fsrsReviewLogs = $FsrsReviewLogsTable(this);
  late final $InboxItemsTable inboxItems = $InboxItemsTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  late final LexicalDao lexicalDao = LexicalDao(this as AppDatabase);
  late final FsrsDao fsrsDao = FsrsDao(this as AppDatabase);
  late final InboxDao inboxDao = InboxDao(this as AppDatabase);
  late final SettingsDao settingsDao = SettingsDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    lexicalEntries,
    entryExamples,
    sessions,
    stateTransitions,
    fsrsCards,
    fsrsReviewLogs,
    inboxItems,
    appSettings,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'lexical_entries',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('entry_examples', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'lexical_entries',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('state_transitions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('state_transitions', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'lexical_entries',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('fsrs_cards', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'fsrs_cards',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('fsrs_review_logs', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'lexical_entries',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('fsrs_review_logs', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$LexicalEntriesTableCreateCompanionBuilder =
    LexicalEntriesCompanion Function({
      Value<int> id,
      required String language,
      required String canonical,
      required String displayChunk,
      required String category,
      Value<String> register,
      Value<String> state,
      Value<bool> isInterference,
      Value<String?> b2Original,
      Value<String?> interferenceType,
      Value<String?> roSource,
      Value<String?> userSaid,
      Value<String?> naturalIt,
      Value<String> note,
      required DateTime createdAt,
      required DateTime updatedAt,
      required DateTime stateChangedAt,
      Value<DateTime?> lastRelapseAt,
    });
typedef $$LexicalEntriesTableUpdateCompanionBuilder =
    LexicalEntriesCompanion Function({
      Value<int> id,
      Value<String> language,
      Value<String> canonical,
      Value<String> displayChunk,
      Value<String> category,
      Value<String> register,
      Value<String> state,
      Value<bool> isInterference,
      Value<String?> b2Original,
      Value<String?> interferenceType,
      Value<String?> roSource,
      Value<String?> userSaid,
      Value<String?> naturalIt,
      Value<String> note,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime> stateChangedAt,
      Value<DateTime?> lastRelapseAt,
    });

final class $$LexicalEntriesTableReferences
    extends BaseReferences<_$AppDatabase, $LexicalEntriesTable, LexicalEntry> {
  $$LexicalEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$EntryExamplesTable, List<EntryExample>>
  _entryExamplesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.entryExamples,
    aliasName: 'lexical_entries__id__entry_examples__entry_id',
  );

  $$EntryExamplesTableProcessedTableManager get entryExamplesRefs {
    final manager = $$EntryExamplesTableTableManager(
      $_db,
      $_db.entryExamples,
    ).filter((f) => f.entryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_entryExamplesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$StateTransitionsTable, List<StateTransition>>
  _stateTransitionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.stateTransitions,
    aliasName: 'lexical_entries__id__state_transitions__entry_id',
  );

  $$StateTransitionsTableProcessedTableManager get stateTransitionsRefs {
    final manager = $$StateTransitionsTableTableManager(
      $_db,
      $_db.stateTransitions,
    ).filter((f) => f.entryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _stateTransitionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$FsrsCardsTable, List<FsrsCard>>
  _fsrsCardsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.fsrsCards,
    aliasName: 'lexical_entries__id__fsrs_cards__entry_id',
  );

  $$FsrsCardsTableProcessedTableManager get fsrsCardsRefs {
    final manager = $$FsrsCardsTableTableManager(
      $_db,
      $_db.fsrsCards,
    ).filter((f) => f.entryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_fsrsCardsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$FsrsReviewLogsTable, List<FsrsReviewLog>>
  _fsrsReviewLogsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.fsrsReviewLogs,
    aliasName: 'lexical_entries__id__fsrs_review_logs__entry_id',
  );

  $$FsrsReviewLogsTableProcessedTableManager get fsrsReviewLogsRefs {
    final manager = $$FsrsReviewLogsTableTableManager(
      $_db,
      $_db.fsrsReviewLogs,
    ).filter((f) => f.entryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_fsrsReviewLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$LexicalEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $LexicalEntriesTable> {
  $$LexicalEntriesTableFilterComposer({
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

  ColumnFilters<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get canonical => $composableBuilder(
    column: $table.canonical,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayChunk => $composableBuilder(
    column: $table.displayChunk,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get register => $composableBuilder(
    column: $table.register,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isInterference => $composableBuilder(
    column: $table.isInterference,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get b2Original => $composableBuilder(
    column: $table.b2Original,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get interferenceType => $composableBuilder(
    column: $table.interferenceType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get roSource => $composableBuilder(
    column: $table.roSource,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userSaid => $composableBuilder(
    column: $table.userSaid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get naturalIt => $composableBuilder(
    column: $table.naturalIt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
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

  ColumnFilters<DateTime> get stateChangedAt => $composableBuilder(
    column: $table.stateChangedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastRelapseAt => $composableBuilder(
    column: $table.lastRelapseAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> entryExamplesRefs(
    Expression<bool> Function($$EntryExamplesTableFilterComposer f) f,
  ) {
    final $$EntryExamplesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.entryExamples,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EntryExamplesTableFilterComposer(
            $db: $db,
            $table: $db.entryExamples,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> stateTransitionsRefs(
    Expression<bool> Function($$StateTransitionsTableFilterComposer f) f,
  ) {
    final $$StateTransitionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.stateTransitions,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StateTransitionsTableFilterComposer(
            $db: $db,
            $table: $db.stateTransitions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> fsrsCardsRefs(
    Expression<bool> Function($$FsrsCardsTableFilterComposer f) f,
  ) {
    final $$FsrsCardsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.fsrsCards,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FsrsCardsTableFilterComposer(
            $db: $db,
            $table: $db.fsrsCards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> fsrsReviewLogsRefs(
    Expression<bool> Function($$FsrsReviewLogsTableFilterComposer f) f,
  ) {
    final $$FsrsReviewLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.fsrsReviewLogs,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FsrsReviewLogsTableFilterComposer(
            $db: $db,
            $table: $db.fsrsReviewLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LexicalEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $LexicalEntriesTable> {
  $$LexicalEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get canonical => $composableBuilder(
    column: $table.canonical,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayChunk => $composableBuilder(
    column: $table.displayChunk,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get register => $composableBuilder(
    column: $table.register,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isInterference => $composableBuilder(
    column: $table.isInterference,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get b2Original => $composableBuilder(
    column: $table.b2Original,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get interferenceType => $composableBuilder(
    column: $table.interferenceType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get roSource => $composableBuilder(
    column: $table.roSource,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userSaid => $composableBuilder(
    column: $table.userSaid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get naturalIt => $composableBuilder(
    column: $table.naturalIt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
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

  ColumnOrderings<DateTime> get stateChangedAt => $composableBuilder(
    column: $table.stateChangedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastRelapseAt => $composableBuilder(
    column: $table.lastRelapseAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LexicalEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LexicalEntriesTable> {
  $$LexicalEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get language =>
      $composableBuilder(column: $table.language, builder: (column) => column);

  GeneratedColumn<String> get canonical =>
      $composableBuilder(column: $table.canonical, builder: (column) => column);

  GeneratedColumn<String> get displayChunk => $composableBuilder(
    column: $table.displayChunk,
    builder: (column) => column,
  );

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get register =>
      $composableBuilder(column: $table.register, builder: (column) => column);

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<bool> get isInterference => $composableBuilder(
    column: $table.isInterference,
    builder: (column) => column,
  );

  GeneratedColumn<String> get b2Original => $composableBuilder(
    column: $table.b2Original,
    builder: (column) => column,
  );

  GeneratedColumn<String> get interferenceType => $composableBuilder(
    column: $table.interferenceType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get roSource =>
      $composableBuilder(column: $table.roSource, builder: (column) => column);

  GeneratedColumn<String> get userSaid =>
      $composableBuilder(column: $table.userSaid, builder: (column) => column);

  GeneratedColumn<String> get naturalIt =>
      $composableBuilder(column: $table.naturalIt, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get stateChangedAt => $composableBuilder(
    column: $table.stateChangedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastRelapseAt => $composableBuilder(
    column: $table.lastRelapseAt,
    builder: (column) => column,
  );

  Expression<T> entryExamplesRefs<T extends Object>(
    Expression<T> Function($$EntryExamplesTableAnnotationComposer a) f,
  ) {
    final $$EntryExamplesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.entryExamples,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EntryExamplesTableAnnotationComposer(
            $db: $db,
            $table: $db.entryExamples,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> stateTransitionsRefs<T extends Object>(
    Expression<T> Function($$StateTransitionsTableAnnotationComposer a) f,
  ) {
    final $$StateTransitionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.stateTransitions,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StateTransitionsTableAnnotationComposer(
            $db: $db,
            $table: $db.stateTransitions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> fsrsCardsRefs<T extends Object>(
    Expression<T> Function($$FsrsCardsTableAnnotationComposer a) f,
  ) {
    final $$FsrsCardsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.fsrsCards,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FsrsCardsTableAnnotationComposer(
            $db: $db,
            $table: $db.fsrsCards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> fsrsReviewLogsRefs<T extends Object>(
    Expression<T> Function($$FsrsReviewLogsTableAnnotationComposer a) f,
  ) {
    final $$FsrsReviewLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.fsrsReviewLogs,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FsrsReviewLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.fsrsReviewLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LexicalEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LexicalEntriesTable,
          LexicalEntry,
          $$LexicalEntriesTableFilterComposer,
          $$LexicalEntriesTableOrderingComposer,
          $$LexicalEntriesTableAnnotationComposer,
          $$LexicalEntriesTableCreateCompanionBuilder,
          $$LexicalEntriesTableUpdateCompanionBuilder,
          (LexicalEntry, $$LexicalEntriesTableReferences),
          LexicalEntry,
          PrefetchHooks Function({
            bool entryExamplesRefs,
            bool stateTransitionsRefs,
            bool fsrsCardsRefs,
            bool fsrsReviewLogsRefs,
          })
        > {
  $$LexicalEntriesTableTableManager(
    _$AppDatabase db,
    $LexicalEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LexicalEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LexicalEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LexicalEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> language = const Value.absent(),
                Value<String> canonical = const Value.absent(),
                Value<String> displayChunk = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> register = const Value.absent(),
                Value<String> state = const Value.absent(),
                Value<bool> isInterference = const Value.absent(),
                Value<String?> b2Original = const Value.absent(),
                Value<String?> interferenceType = const Value.absent(),
                Value<String?> roSource = const Value.absent(),
                Value<String?> userSaid = const Value.absent(),
                Value<String?> naturalIt = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime> stateChangedAt = const Value.absent(),
                Value<DateTime?> lastRelapseAt = const Value.absent(),
              }) => LexicalEntriesCompanion(
                id: id,
                language: language,
                canonical: canonical,
                displayChunk: displayChunk,
                category: category,
                register: register,
                state: state,
                isInterference: isInterference,
                b2Original: b2Original,
                interferenceType: interferenceType,
                roSource: roSource,
                userSaid: userSaid,
                naturalIt: naturalIt,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                stateChangedAt: stateChangedAt,
                lastRelapseAt: lastRelapseAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String language,
                required String canonical,
                required String displayChunk,
                required String category,
                Value<String> register = const Value.absent(),
                Value<String> state = const Value.absent(),
                Value<bool> isInterference = const Value.absent(),
                Value<String?> b2Original = const Value.absent(),
                Value<String?> interferenceType = const Value.absent(),
                Value<String?> roSource = const Value.absent(),
                Value<String?> userSaid = const Value.absent(),
                Value<String?> naturalIt = const Value.absent(),
                Value<String> note = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                required DateTime stateChangedAt,
                Value<DateTime?> lastRelapseAt = const Value.absent(),
              }) => LexicalEntriesCompanion.insert(
                id: id,
                language: language,
                canonical: canonical,
                displayChunk: displayChunk,
                category: category,
                register: register,
                state: state,
                isInterference: isInterference,
                b2Original: b2Original,
                interferenceType: interferenceType,
                roSource: roSource,
                userSaid: userSaid,
                naturalIt: naturalIt,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                stateChangedAt: stateChangedAt,
                lastRelapseAt: lastRelapseAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LexicalEntriesTable, LexicalEntry>(table),
                  $$LexicalEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                entryExamplesRefs = false,
                stateTransitionsRefs = false,
                fsrsCardsRefs = false,
                fsrsReviewLogsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (entryExamplesRefs) db.entryExamples,
                    if (stateTransitionsRefs) db.stateTransitions,
                    if (fsrsCardsRefs) db.fsrsCards,
                    if (fsrsReviewLogsRefs) db.fsrsReviewLogs,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (entryExamplesRefs)
                        await $_getPrefetchedDataByColumns<
                          LexicalEntry,
                          $LexicalEntriesTable,
                          EntryExample,
                          $EntryExamplesTable
                        >(
                          currentTable: table,
                          referencedTable: $$LexicalEntriesTableReferences
                              ._entryExamplesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LexicalEntriesTableReferences(
                                db,
                                table,
                                p0,
                              ).entryExamplesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'entry_id',
                          typedResults: items,
                        ),
                      if (stateTransitionsRefs)
                        await $_getPrefetchedDataByColumns<
                          LexicalEntry,
                          $LexicalEntriesTable,
                          StateTransition,
                          $StateTransitionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$LexicalEntriesTableReferences
                              ._stateTransitionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LexicalEntriesTableReferences(
                                db,
                                table,
                                p0,
                              ).stateTransitionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'entry_id',
                          typedResults: items,
                        ),
                      if (fsrsCardsRefs)
                        await $_getPrefetchedDataByColumns<
                          LexicalEntry,
                          $LexicalEntriesTable,
                          FsrsCard,
                          $FsrsCardsTable
                        >(
                          currentTable: table,
                          referencedTable: $$LexicalEntriesTableReferences
                              ._fsrsCardsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LexicalEntriesTableReferences(
                                db,
                                table,
                                p0,
                              ).fsrsCardsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'entry_id',
                          typedResults: items,
                        ),
                      if (fsrsReviewLogsRefs)
                        await $_getPrefetchedDataByColumns<
                          LexicalEntry,
                          $LexicalEntriesTable,
                          FsrsReviewLog,
                          $FsrsReviewLogsTable
                        >(
                          currentTable: table,
                          referencedTable: $$LexicalEntriesTableReferences
                              ._fsrsReviewLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LexicalEntriesTableReferences(
                                db,
                                table,
                                p0,
                              ).fsrsReviewLogsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'entry_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$LexicalEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LexicalEntriesTable,
      LexicalEntry,
      $$LexicalEntriesTableFilterComposer,
      $$LexicalEntriesTableOrderingComposer,
      $$LexicalEntriesTableAnnotationComposer,
      $$LexicalEntriesTableCreateCompanionBuilder,
      $$LexicalEntriesTableUpdateCompanionBuilder,
      (LexicalEntry, $$LexicalEntriesTableReferences),
      LexicalEntry,
      PrefetchHooks Function({
        bool entryExamplesRefs,
        bool stateTransitionsRefs,
        bool fsrsCardsRefs,
        bool fsrsReviewLogsRefs,
      })
    >;
typedef $$EntryExamplesTableCreateCompanionBuilder =
    EntryExamplesCompanion Function({
      Value<int> id,
      required int entryId,
      required String kind,
      required String sentence,
      required String normalizedHash,
      Value<String?> sourceBook,
      required DateTime createdAt,
    });
typedef $$EntryExamplesTableUpdateCompanionBuilder =
    EntryExamplesCompanion Function({
      Value<int> id,
      Value<int> entryId,
      Value<String> kind,
      Value<String> sentence,
      Value<String> normalizedHash,
      Value<String?> sourceBook,
      Value<DateTime> createdAt,
    });

final class $$EntryExamplesTableReferences
    extends BaseReferences<_$AppDatabase, $EntryExamplesTable, EntryExample> {
  $$EntryExamplesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $LexicalEntriesTable _entryIdTable(_$AppDatabase db) => db
      .lexicalEntries
      .createAlias('entry_examples__entry_id__lexical_entries__id');

  $$LexicalEntriesTableProcessedTableManager get entryId {
    final $_column = $_itemColumn<int>('entry_id')!;

    final manager = $$LexicalEntriesTableTableManager(
      $_db,
      $_db.lexicalEntries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_entryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$EntryExamplesTableFilterComposer
    extends Composer<_$AppDatabase, $EntryExamplesTable> {
  $$EntryExamplesTableFilterComposer({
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

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sentence => $composableBuilder(
    column: $table.sentence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get normalizedHash => $composableBuilder(
    column: $table.normalizedHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceBook => $composableBuilder(
    column: $table.sourceBook,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$LexicalEntriesTableFilterComposer get entryId {
    final $$LexicalEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.lexicalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LexicalEntriesTableFilterComposer(
            $db: $db,
            $table: $db.lexicalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EntryExamplesTableOrderingComposer
    extends Composer<_$AppDatabase, $EntryExamplesTable> {
  $$EntryExamplesTableOrderingComposer({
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

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sentence => $composableBuilder(
    column: $table.sentence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get normalizedHash => $composableBuilder(
    column: $table.normalizedHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceBook => $composableBuilder(
    column: $table.sourceBook,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$LexicalEntriesTableOrderingComposer get entryId {
    final $$LexicalEntriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.lexicalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LexicalEntriesTableOrderingComposer(
            $db: $db,
            $table: $db.lexicalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EntryExamplesTableAnnotationComposer
    extends Composer<_$AppDatabase, $EntryExamplesTable> {
  $$EntryExamplesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get sentence =>
      $composableBuilder(column: $table.sentence, builder: (column) => column);

  GeneratedColumn<String> get normalizedHash => $composableBuilder(
    column: $table.normalizedHash,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceBook => $composableBuilder(
    column: $table.sourceBook,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$LexicalEntriesTableAnnotationComposer get entryId {
    final $$LexicalEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.lexicalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LexicalEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.lexicalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EntryExamplesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EntryExamplesTable,
          EntryExample,
          $$EntryExamplesTableFilterComposer,
          $$EntryExamplesTableOrderingComposer,
          $$EntryExamplesTableAnnotationComposer,
          $$EntryExamplesTableCreateCompanionBuilder,
          $$EntryExamplesTableUpdateCompanionBuilder,
          (EntryExample, $$EntryExamplesTableReferences),
          EntryExample,
          PrefetchHooks Function({bool entryId})
        > {
  $$EntryExamplesTableTableManager(_$AppDatabase db, $EntryExamplesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EntryExamplesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EntryExamplesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EntryExamplesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> entryId = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> sentence = const Value.absent(),
                Value<String> normalizedHash = const Value.absent(),
                Value<String?> sourceBook = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => EntryExamplesCompanion(
                id: id,
                entryId: entryId,
                kind: kind,
                sentence: sentence,
                normalizedHash: normalizedHash,
                sourceBook: sourceBook,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int entryId,
                required String kind,
                required String sentence,
                required String normalizedHash,
                Value<String?> sourceBook = const Value.absent(),
                required DateTime createdAt,
              }) => EntryExamplesCompanion.insert(
                id: id,
                entryId: entryId,
                kind: kind,
                sentence: sentence,
                normalizedHash: normalizedHash,
                sourceBook: sourceBook,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EntryExamplesTable, EntryExample>(table),
                  $$EntryExamplesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({entryId = false}) {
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
                    if (entryId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.entryId,
                                referencedTable: $$EntryExamplesTableReferences
                                    ._entryIdTable(db),
                                referencedColumn: $$EntryExamplesTableReferences
                                    ._entryIdTable(db)
                                    .id,
                              )
                              as T;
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

typedef $$EntryExamplesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EntryExamplesTable,
      EntryExample,
      $$EntryExamplesTableFilterComposer,
      $$EntryExamplesTableOrderingComposer,
      $$EntryExamplesTableAnnotationComposer,
      $$EntryExamplesTableCreateCompanionBuilder,
      $$EntryExamplesTableUpdateCompanionBuilder,
      (EntryExample, $$EntryExamplesTableReferences),
      EntryExample,
      PrefetchHooks Function({bool entryId})
    >;
typedef $$SessionsTableCreateCompanionBuilder =
    SessionsCompanion Function({
      Value<int> id,
      required String language,
      required String summary,
      required DateTime importedAt,
      Value<int> promotionsCount,
      Value<int> newItemsCount,
      Value<int> interferencesCount,
      Value<int> processedInboxCount,
    });
typedef $$SessionsTableUpdateCompanionBuilder =
    SessionsCompanion Function({
      Value<int> id,
      Value<String> language,
      Value<String> summary,
      Value<DateTime> importedAt,
      Value<int> promotionsCount,
      Value<int> newItemsCount,
      Value<int> interferencesCount,
      Value<int> processedInboxCount,
    });

final class $$SessionsTableReferences
    extends BaseReferences<_$AppDatabase, $SessionsTable, Session> {
  $$SessionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$StateTransitionsTable, List<StateTransition>>
  _stateTransitionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.stateTransitions,
    aliasName: 'sessions__id__state_transitions__session_id',
  );

  $$StateTransitionsTableProcessedTableManager get stateTransitionsRefs {
    final manager = $$StateTransitionsTableTableManager(
      $_db,
      $_db.stateTransitions,
    ).filter((f) => f.sessionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _stateTransitionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SessionsTableFilterComposer
    extends Composer<_$AppDatabase, $SessionsTable> {
  $$SessionsTableFilterComposer({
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

  ColumnFilters<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get importedAt => $composableBuilder(
    column: $table.importedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get promotionsCount => $composableBuilder(
    column: $table.promotionsCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get newItemsCount => $composableBuilder(
    column: $table.newItemsCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get interferencesCount => $composableBuilder(
    column: $table.interferencesCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get processedInboxCount => $composableBuilder(
    column: $table.processedInboxCount,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> stateTransitionsRefs(
    Expression<bool> Function($$StateTransitionsTableFilterComposer f) f,
  ) {
    final $$StateTransitionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.stateTransitions,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StateTransitionsTableFilterComposer(
            $db: $db,
            $table: $db.stateTransitions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $SessionsTable> {
  $$SessionsTableOrderingComposer({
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

  ColumnOrderings<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get importedAt => $composableBuilder(
    column: $table.importedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get promotionsCount => $composableBuilder(
    column: $table.promotionsCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get newItemsCount => $composableBuilder(
    column: $table.newItemsCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get interferencesCount => $composableBuilder(
    column: $table.interferencesCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get processedInboxCount => $composableBuilder(
    column: $table.processedInboxCount,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SessionsTable> {
  $$SessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get language =>
      $composableBuilder(column: $table.language, builder: (column) => column);

  GeneratedColumn<String> get summary =>
      $composableBuilder(column: $table.summary, builder: (column) => column);

  GeneratedColumn<DateTime> get importedAt => $composableBuilder(
    column: $table.importedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get promotionsCount => $composableBuilder(
    column: $table.promotionsCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get newItemsCount => $composableBuilder(
    column: $table.newItemsCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get interferencesCount => $composableBuilder(
    column: $table.interferencesCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get processedInboxCount => $composableBuilder(
    column: $table.processedInboxCount,
    builder: (column) => column,
  );

  Expression<T> stateTransitionsRefs<T extends Object>(
    Expression<T> Function($$StateTransitionsTableAnnotationComposer a) f,
  ) {
    final $$StateTransitionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.stateTransitions,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StateTransitionsTableAnnotationComposer(
            $db: $db,
            $table: $db.stateTransitions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SessionsTable,
          Session,
          $$SessionsTableFilterComposer,
          $$SessionsTableOrderingComposer,
          $$SessionsTableAnnotationComposer,
          $$SessionsTableCreateCompanionBuilder,
          $$SessionsTableUpdateCompanionBuilder,
          (Session, $$SessionsTableReferences),
          Session,
          PrefetchHooks Function({bool stateTransitionsRefs})
        > {
  $$SessionsTableTableManager(_$AppDatabase db, $SessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> language = const Value.absent(),
                Value<String> summary = const Value.absent(),
                Value<DateTime> importedAt = const Value.absent(),
                Value<int> promotionsCount = const Value.absent(),
                Value<int> newItemsCount = const Value.absent(),
                Value<int> interferencesCount = const Value.absent(),
                Value<int> processedInboxCount = const Value.absent(),
              }) => SessionsCompanion(
                id: id,
                language: language,
                summary: summary,
                importedAt: importedAt,
                promotionsCount: promotionsCount,
                newItemsCount: newItemsCount,
                interferencesCount: interferencesCount,
                processedInboxCount: processedInboxCount,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String language,
                required String summary,
                required DateTime importedAt,
                Value<int> promotionsCount = const Value.absent(),
                Value<int> newItemsCount = const Value.absent(),
                Value<int> interferencesCount = const Value.absent(),
                Value<int> processedInboxCount = const Value.absent(),
              }) => SessionsCompanion.insert(
                id: id,
                language: language,
                summary: summary,
                importedAt: importedAt,
                promotionsCount: promotionsCount,
                newItemsCount: newItemsCount,
                interferencesCount: interferencesCount,
                processedInboxCount: processedInboxCount,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SessionsTable, Session>(table),
                  $$SessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({stateTransitionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (stateTransitionsRefs) db.stateTransitions,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (stateTransitionsRefs)
                    await $_getPrefetchedDataByColumns<
                      Session,
                      $SessionsTable,
                      StateTransition,
                      $StateTransitionsTable
                    >(
                      currentTable: table,
                      referencedTable: $$SessionsTableReferences
                          ._stateTransitionsRefsTable(db),
                      managerFromTypedResult: (p0) => $$SessionsTableReferences(
                        db,
                        table,
                        p0,
                      ).stateTransitionsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'session_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$SessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SessionsTable,
      Session,
      $$SessionsTableFilterComposer,
      $$SessionsTableOrderingComposer,
      $$SessionsTableAnnotationComposer,
      $$SessionsTableCreateCompanionBuilder,
      $$SessionsTableUpdateCompanionBuilder,
      (Session, $$SessionsTableReferences),
      Session,
      PrefetchHooks Function({bool stateTransitionsRefs})
    >;
typedef $$StateTransitionsTableCreateCompanionBuilder =
    StateTransitionsCompanion Function({
      Value<int> id,
      required int entryId,
      Value<String?> fromState,
      required String toState,
      required String reason,
      Value<int?> sessionId,
      required DateTime createdAt,
    });
typedef $$StateTransitionsTableUpdateCompanionBuilder =
    StateTransitionsCompanion Function({
      Value<int> id,
      Value<int> entryId,
      Value<String?> fromState,
      Value<String> toState,
      Value<String> reason,
      Value<int?> sessionId,
      Value<DateTime> createdAt,
    });

final class $$StateTransitionsTableReferences
    extends
        BaseReferences<_$AppDatabase, $StateTransitionsTable, StateTransition> {
  $$StateTransitionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $LexicalEntriesTable _entryIdTable(_$AppDatabase db) => db
      .lexicalEntries
      .createAlias('state_transitions__entry_id__lexical_entries__id');

  $$LexicalEntriesTableProcessedTableManager get entryId {
    final $_column = $_itemColumn<int>('entry_id')!;

    final manager = $$LexicalEntriesTableTableManager(
      $_db,
      $_db.lexicalEntries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_entryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SessionsTable _sessionIdTable(_$AppDatabase db) =>
      db.sessions.createAlias('state_transitions__session_id__sessions__id');

  $$SessionsTableProcessedTableManager? get sessionId {
    final $_column = $_itemColumn<int>('session_id');
    if ($_column == null) return null;
    final manager = $$SessionsTableTableManager(
      $_db,
      $_db.sessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$StateTransitionsTableFilterComposer
    extends Composer<_$AppDatabase, $StateTransitionsTable> {
  $$StateTransitionsTableFilterComposer({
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

  ColumnFilters<String> get fromState => $composableBuilder(
    column: $table.fromState,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get toState => $composableBuilder(
    column: $table.toState,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$LexicalEntriesTableFilterComposer get entryId {
    final $$LexicalEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.lexicalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LexicalEntriesTableFilterComposer(
            $db: $db,
            $table: $db.lexicalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SessionsTableFilterComposer get sessionId {
    final $$SessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableFilterComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StateTransitionsTableOrderingComposer
    extends Composer<_$AppDatabase, $StateTransitionsTable> {
  $$StateTransitionsTableOrderingComposer({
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

  ColumnOrderings<String> get fromState => $composableBuilder(
    column: $table.fromState,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get toState => $composableBuilder(
    column: $table.toState,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$LexicalEntriesTableOrderingComposer get entryId {
    final $$LexicalEntriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.lexicalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LexicalEntriesTableOrderingComposer(
            $db: $db,
            $table: $db.lexicalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SessionsTableOrderingComposer get sessionId {
    final $$SessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableOrderingComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StateTransitionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $StateTransitionsTable> {
  $$StateTransitionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fromState =>
      $composableBuilder(column: $table.fromState, builder: (column) => column);

  GeneratedColumn<String> get toState =>
      $composableBuilder(column: $table.toState, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$LexicalEntriesTableAnnotationComposer get entryId {
    final $$LexicalEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.lexicalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LexicalEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.lexicalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SessionsTableAnnotationComposer get sessionId {
    final $$SessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StateTransitionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StateTransitionsTable,
          StateTransition,
          $$StateTransitionsTableFilterComposer,
          $$StateTransitionsTableOrderingComposer,
          $$StateTransitionsTableAnnotationComposer,
          $$StateTransitionsTableCreateCompanionBuilder,
          $$StateTransitionsTableUpdateCompanionBuilder,
          (StateTransition, $$StateTransitionsTableReferences),
          StateTransition,
          PrefetchHooks Function({bool entryId, bool sessionId})
        > {
  $$StateTransitionsTableTableManager(
    _$AppDatabase db,
    $StateTransitionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StateTransitionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StateTransitionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StateTransitionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> entryId = const Value.absent(),
                Value<String?> fromState = const Value.absent(),
                Value<String> toState = const Value.absent(),
                Value<String> reason = const Value.absent(),
                Value<int?> sessionId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => StateTransitionsCompanion(
                id: id,
                entryId: entryId,
                fromState: fromState,
                toState: toState,
                reason: reason,
                sessionId: sessionId,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int entryId,
                Value<String?> fromState = const Value.absent(),
                required String toState,
                required String reason,
                Value<int?> sessionId = const Value.absent(),
                required DateTime createdAt,
              }) => StateTransitionsCompanion.insert(
                id: id,
                entryId: entryId,
                fromState: fromState,
                toState: toState,
                reason: reason,
                sessionId: sessionId,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StateTransitionsTable, StateTransition>(table),
                  $$StateTransitionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({entryId = false, sessionId = false}) {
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
                    if (entryId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.entryId,
                                referencedTable:
                                    $$StateTransitionsTableReferences
                                        ._entryIdTable(db),
                                referencedColumn:
                                    $$StateTransitionsTableReferences
                                        ._entryIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (sessionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.sessionId,
                                referencedTable:
                                    $$StateTransitionsTableReferences
                                        ._sessionIdTable(db),
                                referencedColumn:
                                    $$StateTransitionsTableReferences
                                        ._sessionIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$StateTransitionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StateTransitionsTable,
      StateTransition,
      $$StateTransitionsTableFilterComposer,
      $$StateTransitionsTableOrderingComposer,
      $$StateTransitionsTableAnnotationComposer,
      $$StateTransitionsTableCreateCompanionBuilder,
      $$StateTransitionsTableUpdateCompanionBuilder,
      (StateTransition, $$StateTransitionsTableReferences),
      StateTransition,
      PrefetchHooks Function({bool entryId, bool sessionId})
    >;
typedef $$FsrsCardsTableCreateCompanionBuilder =
    FsrsCardsCompanion Function({
      Value<int> id,
      required int entryId,
      required String language,
      required String prompt,
      required String answer,
      Value<String> hint,
      Value<String> accentKind,
      Value<bool> isActive,
      Value<int> fsrsState,
      Value<int?> step,
      Value<double?> stability,
      Value<double?> difficulty,
      required DateTime dueAt,
      Value<DateTime?> lastReviewAt,
      Value<int> reviewCount,
    });
typedef $$FsrsCardsTableUpdateCompanionBuilder =
    FsrsCardsCompanion Function({
      Value<int> id,
      Value<int> entryId,
      Value<String> language,
      Value<String> prompt,
      Value<String> answer,
      Value<String> hint,
      Value<String> accentKind,
      Value<bool> isActive,
      Value<int> fsrsState,
      Value<int?> step,
      Value<double?> stability,
      Value<double?> difficulty,
      Value<DateTime> dueAt,
      Value<DateTime?> lastReviewAt,
      Value<int> reviewCount,
    });

final class $$FsrsCardsTableReferences
    extends BaseReferences<_$AppDatabase, $FsrsCardsTable, FsrsCard> {
  $$FsrsCardsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $LexicalEntriesTable _entryIdTable(_$AppDatabase db) => db
      .lexicalEntries
      .createAlias('fsrs_cards__entry_id__lexical_entries__id');

  $$LexicalEntriesTableProcessedTableManager get entryId {
    final $_column = $_itemColumn<int>('entry_id')!;

    final manager = $$LexicalEntriesTableTableManager(
      $_db,
      $_db.lexicalEntries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_entryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$FsrsReviewLogsTable, List<FsrsReviewLog>>
  _fsrsReviewLogsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.fsrsReviewLogs,
    aliasName: 'fsrs_cards__id__fsrs_review_logs__card_id',
  );

  $$FsrsReviewLogsTableProcessedTableManager get fsrsReviewLogsRefs {
    final manager = $$FsrsReviewLogsTableTableManager(
      $_db,
      $_db.fsrsReviewLogs,
    ).filter((f) => f.cardId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_fsrsReviewLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$FsrsCardsTableFilterComposer
    extends Composer<_$AppDatabase, $FsrsCardsTable> {
  $$FsrsCardsTableFilterComposer({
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

  ColumnFilters<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get prompt => $composableBuilder(
    column: $table.prompt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get answer => $composableBuilder(
    column: $table.answer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hint => $composableBuilder(
    column: $table.hint,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accentKind => $composableBuilder(
    column: $table.accentKind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fsrsState => $composableBuilder(
    column: $table.fsrsState,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get step => $composableBuilder(
    column: $table.step,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get stability => $composableBuilder(
    column: $table.stability,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastReviewAt => $composableBuilder(
    column: $table.lastReviewAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reviewCount => $composableBuilder(
    column: $table.reviewCount,
    builder: (column) => ColumnFilters(column),
  );

  $$LexicalEntriesTableFilterComposer get entryId {
    final $$LexicalEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.lexicalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LexicalEntriesTableFilterComposer(
            $db: $db,
            $table: $db.lexicalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> fsrsReviewLogsRefs(
    Expression<bool> Function($$FsrsReviewLogsTableFilterComposer f) f,
  ) {
    final $$FsrsReviewLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.fsrsReviewLogs,
      getReferencedColumn: (t) => t.cardId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FsrsReviewLogsTableFilterComposer(
            $db: $db,
            $table: $db.fsrsReviewLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FsrsCardsTableOrderingComposer
    extends Composer<_$AppDatabase, $FsrsCardsTable> {
  $$FsrsCardsTableOrderingComposer({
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

  ColumnOrderings<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get prompt => $composableBuilder(
    column: $table.prompt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get answer => $composableBuilder(
    column: $table.answer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hint => $composableBuilder(
    column: $table.hint,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accentKind => $composableBuilder(
    column: $table.accentKind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fsrsState => $composableBuilder(
    column: $table.fsrsState,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get step => $composableBuilder(
    column: $table.step,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get stability => $composableBuilder(
    column: $table.stability,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastReviewAt => $composableBuilder(
    column: $table.lastReviewAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reviewCount => $composableBuilder(
    column: $table.reviewCount,
    builder: (column) => ColumnOrderings(column),
  );

  $$LexicalEntriesTableOrderingComposer get entryId {
    final $$LexicalEntriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.lexicalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LexicalEntriesTableOrderingComposer(
            $db: $db,
            $table: $db.lexicalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FsrsCardsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FsrsCardsTable> {
  $$FsrsCardsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get language =>
      $composableBuilder(column: $table.language, builder: (column) => column);

  GeneratedColumn<String> get prompt =>
      $composableBuilder(column: $table.prompt, builder: (column) => column);

  GeneratedColumn<String> get answer =>
      $composableBuilder(column: $table.answer, builder: (column) => column);

  GeneratedColumn<String> get hint =>
      $composableBuilder(column: $table.hint, builder: (column) => column);

  GeneratedColumn<String> get accentKind => $composableBuilder(
    column: $table.accentKind,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<int> get fsrsState =>
      $composableBuilder(column: $table.fsrsState, builder: (column) => column);

  GeneratedColumn<int> get step =>
      $composableBuilder(column: $table.step, builder: (column) => column);

  GeneratedColumn<double> get stability =>
      $composableBuilder(column: $table.stability, builder: (column) => column);

  GeneratedColumn<double> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dueAt =>
      $composableBuilder(column: $table.dueAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastReviewAt => $composableBuilder(
    column: $table.lastReviewAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reviewCount => $composableBuilder(
    column: $table.reviewCount,
    builder: (column) => column,
  );

  $$LexicalEntriesTableAnnotationComposer get entryId {
    final $$LexicalEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.lexicalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LexicalEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.lexicalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> fsrsReviewLogsRefs<T extends Object>(
    Expression<T> Function($$FsrsReviewLogsTableAnnotationComposer a) f,
  ) {
    final $$FsrsReviewLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.fsrsReviewLogs,
      getReferencedColumn: (t) => t.cardId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FsrsReviewLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.fsrsReviewLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FsrsCardsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FsrsCardsTable,
          FsrsCard,
          $$FsrsCardsTableFilterComposer,
          $$FsrsCardsTableOrderingComposer,
          $$FsrsCardsTableAnnotationComposer,
          $$FsrsCardsTableCreateCompanionBuilder,
          $$FsrsCardsTableUpdateCompanionBuilder,
          (FsrsCard, $$FsrsCardsTableReferences),
          FsrsCard,
          PrefetchHooks Function({bool entryId, bool fsrsReviewLogsRefs})
        > {
  $$FsrsCardsTableTableManager(_$AppDatabase db, $FsrsCardsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FsrsCardsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FsrsCardsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FsrsCardsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> entryId = const Value.absent(),
                Value<String> language = const Value.absent(),
                Value<String> prompt = const Value.absent(),
                Value<String> answer = const Value.absent(),
                Value<String> hint = const Value.absent(),
                Value<String> accentKind = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<int> fsrsState = const Value.absent(),
                Value<int?> step = const Value.absent(),
                Value<double?> stability = const Value.absent(),
                Value<double?> difficulty = const Value.absent(),
                Value<DateTime> dueAt = const Value.absent(),
                Value<DateTime?> lastReviewAt = const Value.absent(),
                Value<int> reviewCount = const Value.absent(),
              }) => FsrsCardsCompanion(
                id: id,
                entryId: entryId,
                language: language,
                prompt: prompt,
                answer: answer,
                hint: hint,
                accentKind: accentKind,
                isActive: isActive,
                fsrsState: fsrsState,
                step: step,
                stability: stability,
                difficulty: difficulty,
                dueAt: dueAt,
                lastReviewAt: lastReviewAt,
                reviewCount: reviewCount,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int entryId,
                required String language,
                required String prompt,
                required String answer,
                Value<String> hint = const Value.absent(),
                Value<String> accentKind = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<int> fsrsState = const Value.absent(),
                Value<int?> step = const Value.absent(),
                Value<double?> stability = const Value.absent(),
                Value<double?> difficulty = const Value.absent(),
                required DateTime dueAt,
                Value<DateTime?> lastReviewAt = const Value.absent(),
                Value<int> reviewCount = const Value.absent(),
              }) => FsrsCardsCompanion.insert(
                id: id,
                entryId: entryId,
                language: language,
                prompt: prompt,
                answer: answer,
                hint: hint,
                accentKind: accentKind,
                isActive: isActive,
                fsrsState: fsrsState,
                step: step,
                stability: stability,
                difficulty: difficulty,
                dueAt: dueAt,
                lastReviewAt: lastReviewAt,
                reviewCount: reviewCount,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FsrsCardsTable, FsrsCard>(table),
                  $$FsrsCardsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({entryId = false, fsrsReviewLogsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (fsrsReviewLogsRefs) db.fsrsReviewLogs,
                  ],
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
                        if (entryId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.entryId,
                                    referencedTable: $$FsrsCardsTableReferences
                                        ._entryIdTable(db),
                                    referencedColumn: $$FsrsCardsTableReferences
                                        ._entryIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (fsrsReviewLogsRefs)
                        await $_getPrefetchedDataByColumns<
                          FsrsCard,
                          $FsrsCardsTable,
                          FsrsReviewLog,
                          $FsrsReviewLogsTable
                        >(
                          currentTable: table,
                          referencedTable: $$FsrsCardsTableReferences
                              ._fsrsReviewLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$FsrsCardsTableReferences(
                                db,
                                table,
                                p0,
                              ).fsrsReviewLogsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'card_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$FsrsCardsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FsrsCardsTable,
      FsrsCard,
      $$FsrsCardsTableFilterComposer,
      $$FsrsCardsTableOrderingComposer,
      $$FsrsCardsTableAnnotationComposer,
      $$FsrsCardsTableCreateCompanionBuilder,
      $$FsrsCardsTableUpdateCompanionBuilder,
      (FsrsCard, $$FsrsCardsTableReferences),
      FsrsCard,
      PrefetchHooks Function({bool entryId, bool fsrsReviewLogsRefs})
    >;
typedef $$FsrsReviewLogsTableCreateCompanionBuilder =
    FsrsReviewLogsCompanion Function({
      Value<int> id,
      required int cardId,
      required int entryId,
      required String language,
      required int rating,
      required DateTime reviewAt,
      required int stateBefore,
      Value<double?> stabilityAfter,
      Value<double?> difficultyAfter,
    });
typedef $$FsrsReviewLogsTableUpdateCompanionBuilder =
    FsrsReviewLogsCompanion Function({
      Value<int> id,
      Value<int> cardId,
      Value<int> entryId,
      Value<String> language,
      Value<int> rating,
      Value<DateTime> reviewAt,
      Value<int> stateBefore,
      Value<double?> stabilityAfter,
      Value<double?> difficultyAfter,
    });

final class $$FsrsReviewLogsTableReferences
    extends BaseReferences<_$AppDatabase, $FsrsReviewLogsTable, FsrsReviewLog> {
  $$FsrsReviewLogsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $FsrsCardsTable _cardIdTable(_$AppDatabase db) =>
      db.fsrsCards.createAlias('fsrs_review_logs__card_id__fsrs_cards__id');

  $$FsrsCardsTableProcessedTableManager get cardId {
    final $_column = $_itemColumn<int>('card_id')!;

    final manager = $$FsrsCardsTableTableManager(
      $_db,
      $_db.fsrsCards,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cardIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $LexicalEntriesTable _entryIdTable(_$AppDatabase db) => db
      .lexicalEntries
      .createAlias('fsrs_review_logs__entry_id__lexical_entries__id');

  $$LexicalEntriesTableProcessedTableManager get entryId {
    final $_column = $_itemColumn<int>('entry_id')!;

    final manager = $$LexicalEntriesTableTableManager(
      $_db,
      $_db.lexicalEntries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_entryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$FsrsReviewLogsTableFilterComposer
    extends Composer<_$AppDatabase, $FsrsReviewLogsTable> {
  $$FsrsReviewLogsTableFilterComposer({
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

  ColumnFilters<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get reviewAt => $composableBuilder(
    column: $table.reviewAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get stateBefore => $composableBuilder(
    column: $table.stateBefore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get stabilityAfter => $composableBuilder(
    column: $table.stabilityAfter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get difficultyAfter => $composableBuilder(
    column: $table.difficultyAfter,
    builder: (column) => ColumnFilters(column),
  );

  $$FsrsCardsTableFilterComposer get cardId {
    final $$FsrsCardsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cardId,
      referencedTable: $db.fsrsCards,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FsrsCardsTableFilterComposer(
            $db: $db,
            $table: $db.fsrsCards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LexicalEntriesTableFilterComposer get entryId {
    final $$LexicalEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.lexicalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LexicalEntriesTableFilterComposer(
            $db: $db,
            $table: $db.lexicalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FsrsReviewLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $FsrsReviewLogsTable> {
  $$FsrsReviewLogsTableOrderingComposer({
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

  ColumnOrderings<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get reviewAt => $composableBuilder(
    column: $table.reviewAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get stateBefore => $composableBuilder(
    column: $table.stateBefore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get stabilityAfter => $composableBuilder(
    column: $table.stabilityAfter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get difficultyAfter => $composableBuilder(
    column: $table.difficultyAfter,
    builder: (column) => ColumnOrderings(column),
  );

  $$FsrsCardsTableOrderingComposer get cardId {
    final $$FsrsCardsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cardId,
      referencedTable: $db.fsrsCards,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FsrsCardsTableOrderingComposer(
            $db: $db,
            $table: $db.fsrsCards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LexicalEntriesTableOrderingComposer get entryId {
    final $$LexicalEntriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.lexicalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LexicalEntriesTableOrderingComposer(
            $db: $db,
            $table: $db.lexicalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FsrsReviewLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FsrsReviewLogsTable> {
  $$FsrsReviewLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get language =>
      $composableBuilder(column: $table.language, builder: (column) => column);

  GeneratedColumn<int> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  GeneratedColumn<DateTime> get reviewAt =>
      $composableBuilder(column: $table.reviewAt, builder: (column) => column);

  GeneratedColumn<int> get stateBefore => $composableBuilder(
    column: $table.stateBefore,
    builder: (column) => column,
  );

  GeneratedColumn<double> get stabilityAfter => $composableBuilder(
    column: $table.stabilityAfter,
    builder: (column) => column,
  );

  GeneratedColumn<double> get difficultyAfter => $composableBuilder(
    column: $table.difficultyAfter,
    builder: (column) => column,
  );

  $$FsrsCardsTableAnnotationComposer get cardId {
    final $$FsrsCardsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cardId,
      referencedTable: $db.fsrsCards,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FsrsCardsTableAnnotationComposer(
            $db: $db,
            $table: $db.fsrsCards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LexicalEntriesTableAnnotationComposer get entryId {
    final $$LexicalEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.lexicalEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LexicalEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.lexicalEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FsrsReviewLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FsrsReviewLogsTable,
          FsrsReviewLog,
          $$FsrsReviewLogsTableFilterComposer,
          $$FsrsReviewLogsTableOrderingComposer,
          $$FsrsReviewLogsTableAnnotationComposer,
          $$FsrsReviewLogsTableCreateCompanionBuilder,
          $$FsrsReviewLogsTableUpdateCompanionBuilder,
          (FsrsReviewLog, $$FsrsReviewLogsTableReferences),
          FsrsReviewLog,
          PrefetchHooks Function({bool cardId, bool entryId})
        > {
  $$FsrsReviewLogsTableTableManager(
    _$AppDatabase db,
    $FsrsReviewLogsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FsrsReviewLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FsrsReviewLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FsrsReviewLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> cardId = const Value.absent(),
                Value<int> entryId = const Value.absent(),
                Value<String> language = const Value.absent(),
                Value<int> rating = const Value.absent(),
                Value<DateTime> reviewAt = const Value.absent(),
                Value<int> stateBefore = const Value.absent(),
                Value<double?> stabilityAfter = const Value.absent(),
                Value<double?> difficultyAfter = const Value.absent(),
              }) => FsrsReviewLogsCompanion(
                id: id,
                cardId: cardId,
                entryId: entryId,
                language: language,
                rating: rating,
                reviewAt: reviewAt,
                stateBefore: stateBefore,
                stabilityAfter: stabilityAfter,
                difficultyAfter: difficultyAfter,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int cardId,
                required int entryId,
                required String language,
                required int rating,
                required DateTime reviewAt,
                required int stateBefore,
                Value<double?> stabilityAfter = const Value.absent(),
                Value<double?> difficultyAfter = const Value.absent(),
              }) => FsrsReviewLogsCompanion.insert(
                id: id,
                cardId: cardId,
                entryId: entryId,
                language: language,
                rating: rating,
                reviewAt: reviewAt,
                stateBefore: stateBefore,
                stabilityAfter: stabilityAfter,
                difficultyAfter: difficultyAfter,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FsrsReviewLogsTable, FsrsReviewLog>(table),
                  $$FsrsReviewLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({cardId = false, entryId = false}) {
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
                    if (cardId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.cardId,
                                referencedTable: $$FsrsReviewLogsTableReferences
                                    ._cardIdTable(db),
                                referencedColumn:
                                    $$FsrsReviewLogsTableReferences
                                        ._cardIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (entryId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.entryId,
                                referencedTable: $$FsrsReviewLogsTableReferences
                                    ._entryIdTable(db),
                                referencedColumn:
                                    $$FsrsReviewLogsTableReferences
                                        ._entryIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$FsrsReviewLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FsrsReviewLogsTable,
      FsrsReviewLog,
      $$FsrsReviewLogsTableFilterComposer,
      $$FsrsReviewLogsTableOrderingComposer,
      $$FsrsReviewLogsTableAnnotationComposer,
      $$FsrsReviewLogsTableCreateCompanionBuilder,
      $$FsrsReviewLogsTableUpdateCompanionBuilder,
      (FsrsReviewLog, $$FsrsReviewLogsTableReferences),
      FsrsReviewLog,
      PrefetchHooks Function({bool cardId, bool entryId})
    >;
typedef $$InboxItemsTableCreateCompanionBuilder =
    InboxItemsCompanion Function({
      required String id,
      required String language,
      required String textContent,
      required String normalizedHash,
      Value<String> bookTitle,
      Value<String?> chapter,
      Value<String?> cfi,
      Value<String?> rawColor,
      required String intent,
      required String sourceType,
      Value<bool> isSelected,
      Value<bool> isProcessed,
      Value<DateTime?> processedAt,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$InboxItemsTableUpdateCompanionBuilder =
    InboxItemsCompanion Function({
      Value<String> id,
      Value<String> language,
      Value<String> textContent,
      Value<String> normalizedHash,
      Value<String> bookTitle,
      Value<String?> chapter,
      Value<String?> cfi,
      Value<String?> rawColor,
      Value<String> intent,
      Value<String> sourceType,
      Value<bool> isSelected,
      Value<bool> isProcessed,
      Value<DateTime?> processedAt,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$InboxItemsTableFilterComposer
    extends Composer<_$AppDatabase, $InboxItemsTable> {
  $$InboxItemsTableFilterComposer({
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

  ColumnFilters<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get textContent => $composableBuilder(
    column: $table.textContent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get normalizedHash => $composableBuilder(
    column: $table.normalizedHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bookTitle => $composableBuilder(
    column: $table.bookTitle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get chapter => $composableBuilder(
    column: $table.chapter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cfi => $composableBuilder(
    column: $table.cfi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rawColor => $composableBuilder(
    column: $table.rawColor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get intent => $composableBuilder(
    column: $table.intent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSelected => $composableBuilder(
    column: $table.isSelected,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isProcessed => $composableBuilder(
    column: $table.isProcessed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get processedAt => $composableBuilder(
    column: $table.processedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$InboxItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $InboxItemsTable> {
  $$InboxItemsTableOrderingComposer({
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

  ColumnOrderings<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get textContent => $composableBuilder(
    column: $table.textContent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get normalizedHash => $composableBuilder(
    column: $table.normalizedHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bookTitle => $composableBuilder(
    column: $table.bookTitle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get chapter => $composableBuilder(
    column: $table.chapter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cfi => $composableBuilder(
    column: $table.cfi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rawColor => $composableBuilder(
    column: $table.rawColor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get intent => $composableBuilder(
    column: $table.intent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSelected => $composableBuilder(
    column: $table.isSelected,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isProcessed => $composableBuilder(
    column: $table.isProcessed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get processedAt => $composableBuilder(
    column: $table.processedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$InboxItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InboxItemsTable> {
  $$InboxItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get language =>
      $composableBuilder(column: $table.language, builder: (column) => column);

  GeneratedColumn<String> get textContent => $composableBuilder(
    column: $table.textContent,
    builder: (column) => column,
  );

  GeneratedColumn<String> get normalizedHash => $composableBuilder(
    column: $table.normalizedHash,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bookTitle =>
      $composableBuilder(column: $table.bookTitle, builder: (column) => column);

  GeneratedColumn<String> get chapter =>
      $composableBuilder(column: $table.chapter, builder: (column) => column);

  GeneratedColumn<String> get cfi =>
      $composableBuilder(column: $table.cfi, builder: (column) => column);

  GeneratedColumn<String> get rawColor =>
      $composableBuilder(column: $table.rawColor, builder: (column) => column);

  GeneratedColumn<String> get intent =>
      $composableBuilder(column: $table.intent, builder: (column) => column);

  GeneratedColumn<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isSelected => $composableBuilder(
    column: $table.isSelected,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isProcessed => $composableBuilder(
    column: $table.isProcessed,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get processedAt => $composableBuilder(
    column: $table.processedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$InboxItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InboxItemsTable,
          InboxItem,
          $$InboxItemsTableFilterComposer,
          $$InboxItemsTableOrderingComposer,
          $$InboxItemsTableAnnotationComposer,
          $$InboxItemsTableCreateCompanionBuilder,
          $$InboxItemsTableUpdateCompanionBuilder,
          (
            InboxItem,
            BaseReferences<_$AppDatabase, $InboxItemsTable, InboxItem>,
          ),
          InboxItem,
          PrefetchHooks Function()
        > {
  $$InboxItemsTableTableManager(_$AppDatabase db, $InboxItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InboxItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InboxItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InboxItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> language = const Value.absent(),
                Value<String> textContent = const Value.absent(),
                Value<String> normalizedHash = const Value.absent(),
                Value<String> bookTitle = const Value.absent(),
                Value<String?> chapter = const Value.absent(),
                Value<String?> cfi = const Value.absent(),
                Value<String?> rawColor = const Value.absent(),
                Value<String> intent = const Value.absent(),
                Value<String> sourceType = const Value.absent(),
                Value<bool> isSelected = const Value.absent(),
                Value<bool> isProcessed = const Value.absent(),
                Value<DateTime?> processedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InboxItemsCompanion(
                id: id,
                language: language,
                textContent: textContent,
                normalizedHash: normalizedHash,
                bookTitle: bookTitle,
                chapter: chapter,
                cfi: cfi,
                rawColor: rawColor,
                intent: intent,
                sourceType: sourceType,
                isSelected: isSelected,
                isProcessed: isProcessed,
                processedAt: processedAt,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String language,
                required String textContent,
                required String normalizedHash,
                Value<String> bookTitle = const Value.absent(),
                Value<String?> chapter = const Value.absent(),
                Value<String?> cfi = const Value.absent(),
                Value<String?> rawColor = const Value.absent(),
                required String intent,
                required String sourceType,
                Value<bool> isSelected = const Value.absent(),
                Value<bool> isProcessed = const Value.absent(),
                Value<DateTime?> processedAt = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => InboxItemsCompanion.insert(
                id: id,
                language: language,
                textContent: textContent,
                normalizedHash: normalizedHash,
                bookTitle: bookTitle,
                chapter: chapter,
                cfi: cfi,
                rawColor: rawColor,
                intent: intent,
                sourceType: sourceType,
                isSelected: isSelected,
                isProcessed: isProcessed,
                processedAt: processedAt,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$InboxItemsTable, InboxItem>(table),
                  BaseReferences<_$AppDatabase, $InboxItemsTable, InboxItem>(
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

typedef $$InboxItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InboxItemsTable,
      InboxItem,
      $$InboxItemsTableFilterComposer,
      $$InboxItemsTableOrderingComposer,
      $$InboxItemsTableAnnotationComposer,
      $$InboxItemsTableCreateCompanionBuilder,
      $$InboxItemsTableUpdateCompanionBuilder,
      (InboxItem, BaseReferences<_$AppDatabase, $InboxItemsTable, InboxItem>),
      InboxItem,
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
    extends Composer<_$AppDatabase, $AppSettingsTable> {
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
    extends Composer<_$AppDatabase, $AppSettingsTable> {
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
    extends Composer<_$AppDatabase, $AppSettingsTable> {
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
                  BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>(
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

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$LexicalEntriesTableTableManager get lexicalEntries =>
      $$LexicalEntriesTableTableManager(_db, _db.lexicalEntries);
  $$EntryExamplesTableTableManager get entryExamples =>
      $$EntryExamplesTableTableManager(_db, _db.entryExamples);
  $$SessionsTableTableManager get sessions =>
      $$SessionsTableTableManager(_db, _db.sessions);
  $$StateTransitionsTableTableManager get stateTransitions =>
      $$StateTransitionsTableTableManager(_db, _db.stateTransitions);
  $$FsrsCardsTableTableManager get fsrsCards =>
      $$FsrsCardsTableTableManager(_db, _db.fsrsCards);
  $$FsrsReviewLogsTableTableManager get fsrsReviewLogs =>
      $$FsrsReviewLogsTableTableManager(_db, _db.fsrsReviewLogs);
  $$InboxItemsTableTableManager get inboxItems =>
      $$InboxItemsTableTableManager(_db, _db.inboxItems);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
}
