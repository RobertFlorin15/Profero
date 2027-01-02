// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $LanguageTracksTable extends LanguageTracks
    with TableInfo<$LanguageTracksTable, LanguageTrack> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LanguageTracksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetLangCodeMeta = const VerificationMeta(
    'targetLangCode',
  );
  @override
  late final GeneratedColumn<String> targetLangCode = GeneratedColumn<String>(
    'target_lang_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetLangNameMeta = const VerificationMeta(
    'targetLangName',
  );
  @override
  late final GeneratedColumn<String> targetLangName = GeneratedColumn<String>(
    'target_lang_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nativeLangCodeMeta = const VerificationMeta(
    'nativeLangCode',
  );
  @override
  late final GeneratedColumn<String> nativeLangCode = GeneratedColumn<String>(
    'native_lang_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nativeLangNameMeta = const VerificationMeta(
    'nativeLangName',
  );
  @override
  late final GeneratedColumn<String> nativeLangName = GeneratedColumn<String>(
    'native_lang_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scenarioMeta = const VerificationMeta(
    'scenario',
  );
  @override
  late final GeneratedColumn<String> scenario = GeneratedColumn<String>(
    'scenario',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currentLevelMeta = const VerificationMeta(
    'currentLevel',
  );
  @override
  late final GeneratedColumn<String> currentLevel = GeneratedColumn<String>(
    'current_level',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetLevelMeta = const VerificationMeta(
    'targetLevel',
  );
  @override
  late final GeneratedColumn<String> targetLevel = GeneratedColumn<String>(
    'target_level',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _trackInterferenceMeta = const VerificationMeta(
    'trackInterference',
  );
  @override
  late final GeneratedColumn<bool> trackInterference = GeneratedColumn<bool>(
    'track_interference',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("track_interference" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _interferenceLangCodeMeta =
      const VerificationMeta('interferenceLangCode');
  @override
  late final GeneratedColumn<String> interferenceLangCode =
      GeneratedColumn<String>(
        'interference_lang_code',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _interferenceLangNameMeta =
      const VerificationMeta('interferenceLangName');
  @override
  late final GeneratedColumn<String> interferenceLangName =
      GeneratedColumn<String>(
        'interference_lang_name',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _usesNonLatinScriptMeta =
      const VerificationMeta('usesNonLatinScript');
  @override
  late final GeneratedColumn<bool> usesNonLatinScript = GeneratedColumn<bool>(
    'uses_non_latin_script',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("uses_non_latin_script" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _personalContextMeta = const VerificationMeta(
    'personalContext',
  );
  @override
  late final GeneratedColumn<String> personalContext = GeneratedColumn<String>(
    'personal_context',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _focusTopicsJsonMeta = const VerificationMeta(
    'focusTopicsJson',
  );
  @override
  late final GeneratedColumn<String> focusTopicsJson = GeneratedColumn<String>(
    'focus_topics_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _customSystemPromptMeta =
      const VerificationMeta('customSystemPrompt');
  @override
  late final GeneratedColumn<String> customSystemPrompt =
      GeneratedColumn<String>(
        'custom_system_prompt',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _colorMapJsonMeta = const VerificationMeta(
    'colorMapJson',
  );
  @override
  late final GeneratedColumn<String> colorMapJson = GeneratedColumn<String>(
    'color_map_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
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
    targetLangCode,
    targetLangName,
    nativeLangCode,
    nativeLangName,
    scenario,
    currentLevel,
    targetLevel,
    trackInterference,
    interferenceLangCode,
    interferenceLangName,
    usesNonLatinScript,
    personalContext,
    focusTopicsJson,
    customSystemPrompt,
    colorMapJson,
    sortOrder,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'language_tracks';
  @override
  VerificationContext validateIntegrity(
    Insertable<LanguageTrack> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('target_lang_code')) {
      context.handle(
        _targetLangCodeMeta,
        targetLangCode.isAcceptableOrUnknown(
          data['target_lang_code']!,
          _targetLangCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_targetLangCodeMeta);
    }
    if (data.containsKey('target_lang_name')) {
      context.handle(
        _targetLangNameMeta,
        targetLangName.isAcceptableOrUnknown(
          data['target_lang_name']!,
          _targetLangNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_targetLangNameMeta);
    }
    if (data.containsKey('native_lang_code')) {
      context.handle(
        _nativeLangCodeMeta,
        nativeLangCode.isAcceptableOrUnknown(
          data['native_lang_code']!,
          _nativeLangCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nativeLangCodeMeta);
    }
    if (data.containsKey('native_lang_name')) {
      context.handle(
        _nativeLangNameMeta,
        nativeLangName.isAcceptableOrUnknown(
          data['native_lang_name']!,
          _nativeLangNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nativeLangNameMeta);
    }
    if (data.containsKey('scenario')) {
      context.handle(
        _scenarioMeta,
        scenario.isAcceptableOrUnknown(data['scenario']!, _scenarioMeta),
      );
    } else if (isInserting) {
      context.missing(_scenarioMeta);
    }
    if (data.containsKey('current_level')) {
      context.handle(
        _currentLevelMeta,
        currentLevel.isAcceptableOrUnknown(
          data['current_level']!,
          _currentLevelMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currentLevelMeta);
    }
    if (data.containsKey('target_level')) {
      context.handle(
        _targetLevelMeta,
        targetLevel.isAcceptableOrUnknown(
          data['target_level']!,
          _targetLevelMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_targetLevelMeta);
    }
    if (data.containsKey('track_interference')) {
      context.handle(
        _trackInterferenceMeta,
        trackInterference.isAcceptableOrUnknown(
          data['track_interference']!,
          _trackInterferenceMeta,
        ),
      );
    }
    if (data.containsKey('interference_lang_code')) {
      context.handle(
        _interferenceLangCodeMeta,
        interferenceLangCode.isAcceptableOrUnknown(
          data['interference_lang_code']!,
          _interferenceLangCodeMeta,
        ),
      );
    }
    if (data.containsKey('interference_lang_name')) {
      context.handle(
        _interferenceLangNameMeta,
        interferenceLangName.isAcceptableOrUnknown(
          data['interference_lang_name']!,
          _interferenceLangNameMeta,
        ),
      );
    }
    if (data.containsKey('uses_non_latin_script')) {
      context.handle(
        _usesNonLatinScriptMeta,
        usesNonLatinScript.isAcceptableOrUnknown(
          data['uses_non_latin_script']!,
          _usesNonLatinScriptMeta,
        ),
      );
    }
    if (data.containsKey('personal_context')) {
      context.handle(
        _personalContextMeta,
        personalContext.isAcceptableOrUnknown(
          data['personal_context']!,
          _personalContextMeta,
        ),
      );
    }
    if (data.containsKey('focus_topics_json')) {
      context.handle(
        _focusTopicsJsonMeta,
        focusTopicsJson.isAcceptableOrUnknown(
          data['focus_topics_json']!,
          _focusTopicsJsonMeta,
        ),
      );
    }
    if (data.containsKey('custom_system_prompt')) {
      context.handle(
        _customSystemPromptMeta,
        customSystemPrompt.isAcceptableOrUnknown(
          data['custom_system_prompt']!,
          _customSystemPromptMeta,
        ),
      );
    }
    if (data.containsKey('color_map_json')) {
      context.handle(
        _colorMapJsonMeta,
        colorMapJson.isAcceptableOrUnknown(
          data['color_map_json']!,
          _colorMapJsonMeta,
        ),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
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
  LanguageTrack map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LanguageTrack(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      targetLangCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_lang_code'],
      )!,
      targetLangName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_lang_name'],
      )!,
      nativeLangCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}native_lang_code'],
      )!,
      nativeLangName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}native_lang_name'],
      )!,
      scenario: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scenario'],
      )!,
      currentLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}current_level'],
      )!,
      targetLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_level'],
      )!,
      trackInterference: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}track_interference'],
      )!,
      interferenceLangCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}interference_lang_code'],
      ),
      interferenceLangName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}interference_lang_name'],
      ),
      usesNonLatinScript: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}uses_non_latin_script'],
      )!,
      personalContext: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}personal_context'],
      )!,
      focusTopicsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}focus_topics_json'],
      )!,
      customSystemPrompt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}custom_system_prompt'],
      ),
      colorMapJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color_map_json'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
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
  $LanguageTracksTable createAlias(String alias) {
    return $LanguageTracksTable(attachedDatabase, alias);
  }
}

class LanguageTrack extends DataClass implements Insertable<LanguageTrack> {
  final String id;
  final String targetLangCode;
  final String targetLangName;
  final String nativeLangCode;
  final String nativeLangName;
  final String scenario;
  final String currentLevel;
  final String targetLevel;
  final bool trackInterference;
  final String? interferenceLangCode;
  final String? interferenceLangName;
  final bool usesNonLatinScript;
  final String personalContext;
  final String focusTopicsJson;
  final String? customSystemPrompt;
  final String colorMapJson;
  final int sortOrder;
  final DateTime createdAt;
  final DateTime updatedAt;
  const LanguageTrack({
    required this.id,
    required this.targetLangCode,
    required this.targetLangName,
    required this.nativeLangCode,
    required this.nativeLangName,
    required this.scenario,
    required this.currentLevel,
    required this.targetLevel,
    required this.trackInterference,
    this.interferenceLangCode,
    this.interferenceLangName,
    required this.usesNonLatinScript,
    required this.personalContext,
    required this.focusTopicsJson,
    this.customSystemPrompt,
    required this.colorMapJson,
    required this.sortOrder,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['target_lang_code'] = Variable<String>(targetLangCode);
    map['target_lang_name'] = Variable<String>(targetLangName);
    map['native_lang_code'] = Variable<String>(nativeLangCode);
    map['native_lang_name'] = Variable<String>(nativeLangName);
    map['scenario'] = Variable<String>(scenario);
    map['current_level'] = Variable<String>(currentLevel);
    map['target_level'] = Variable<String>(targetLevel);
    map['track_interference'] = Variable<bool>(trackInterference);
    if (!nullToAbsent || interferenceLangCode != null) {
      map['interference_lang_code'] = Variable<String>(interferenceLangCode);
    }
    if (!nullToAbsent || interferenceLangName != null) {
      map['interference_lang_name'] = Variable<String>(interferenceLangName);
    }
    map['uses_non_latin_script'] = Variable<bool>(usesNonLatinScript);
    map['personal_context'] = Variable<String>(personalContext);
    map['focus_topics_json'] = Variable<String>(focusTopicsJson);
    if (!nullToAbsent || customSystemPrompt != null) {
      map['custom_system_prompt'] = Variable<String>(customSystemPrompt);
    }
    map['color_map_json'] = Variable<String>(colorMapJson);
    map['sort_order'] = Variable<int>(sortOrder);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  LanguageTracksCompanion toCompanion(bool nullToAbsent) {
    return LanguageTracksCompanion(
      id: Value(id),
      targetLangCode: Value(targetLangCode),
      targetLangName: Value(targetLangName),
      nativeLangCode: Value(nativeLangCode),
      nativeLangName: Value(nativeLangName),
      scenario: Value(scenario),
      currentLevel: Value(currentLevel),
      targetLevel: Value(targetLevel),
      trackInterference: Value(trackInterference),
      interferenceLangCode: interferenceLangCode == null && nullToAbsent
          ? const Value.absent()
          : Value(interferenceLangCode),
      interferenceLangName: interferenceLangName == null && nullToAbsent
          ? const Value.absent()
          : Value(interferenceLangName),
      usesNonLatinScript: Value(usesNonLatinScript),
      personalContext: Value(personalContext),
      focusTopicsJson: Value(focusTopicsJson),
      customSystemPrompt: customSystemPrompt == null && nullToAbsent
          ? const Value.absent()
          : Value(customSystemPrompt),
      colorMapJson: Value(colorMapJson),
      sortOrder: Value(sortOrder),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory LanguageTrack.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LanguageTrack(
      id: serializer.fromJson<String>(json['id']),
      targetLangCode: serializer.fromJson<String>(json['targetLangCode']),
      targetLangName: serializer.fromJson<String>(json['targetLangName']),
      nativeLangCode: serializer.fromJson<String>(json['nativeLangCode']),
      nativeLangName: serializer.fromJson<String>(json['nativeLangName']),
      scenario: serializer.fromJson<String>(json['scenario']),
      currentLevel: serializer.fromJson<String>(json['currentLevel']),
      targetLevel: serializer.fromJson<String>(json['targetLevel']),
      trackInterference: serializer.fromJson<bool>(json['trackInterference']),
      interferenceLangCode: serializer.fromJson<String?>(
        json['interferenceLangCode'],
      ),
      interferenceLangName: serializer.fromJson<String?>(
        json['interferenceLangName'],
      ),
      usesNonLatinScript: serializer.fromJson<bool>(json['usesNonLatinScript']),
      personalContext: serializer.fromJson<String>(json['personalContext']),
      focusTopicsJson: serializer.fromJson<String>(json['focusTopicsJson']),
      customSystemPrompt: serializer.fromJson<String?>(
        json['customSystemPrompt'],
      ),
      colorMapJson: serializer.fromJson<String>(json['colorMapJson']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'targetLangCode': serializer.toJson<String>(targetLangCode),
      'targetLangName': serializer.toJson<String>(targetLangName),
      'nativeLangCode': serializer.toJson<String>(nativeLangCode),
      'nativeLangName': serializer.toJson<String>(nativeLangName),
      'scenario': serializer.toJson<String>(scenario),
      'currentLevel': serializer.toJson<String>(currentLevel),
      'targetLevel': serializer.toJson<String>(targetLevel),
      'trackInterference': serializer.toJson<bool>(trackInterference),
      'interferenceLangCode': serializer.toJson<String?>(interferenceLangCode),
      'interferenceLangName': serializer.toJson<String?>(interferenceLangName),
      'usesNonLatinScript': serializer.toJson<bool>(usesNonLatinScript),
      'personalContext': serializer.toJson<String>(personalContext),
      'focusTopicsJson': serializer.toJson<String>(focusTopicsJson),
      'customSystemPrompt': serializer.toJson<String?>(customSystemPrompt),
      'colorMapJson': serializer.toJson<String>(colorMapJson),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  LanguageTrack copyWith({
    String? id,
    String? targetLangCode,
    String? targetLangName,
    String? nativeLangCode,
    String? nativeLangName,
    String? scenario,
    String? currentLevel,
    String? targetLevel,
    bool? trackInterference,
    Value<String?> interferenceLangCode = const Value.absent(),
    Value<String?> interferenceLangName = const Value.absent(),
    bool? usesNonLatinScript,
    String? personalContext,
    String? focusTopicsJson,
    Value<String?> customSystemPrompt = const Value.absent(),
    String? colorMapJson,
    int? sortOrder,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => LanguageTrack(
    id: id ?? this.id,
    targetLangCode: targetLangCode ?? this.targetLangCode,
    targetLangName: targetLangName ?? this.targetLangName,
    nativeLangCode: nativeLangCode ?? this.nativeLangCode,
    nativeLangName: nativeLangName ?? this.nativeLangName,
    scenario: scenario ?? this.scenario,
    currentLevel: currentLevel ?? this.currentLevel,
    targetLevel: targetLevel ?? this.targetLevel,
    trackInterference: trackInterference ?? this.trackInterference,
    interferenceLangCode: interferenceLangCode.present
        ? interferenceLangCode.value
        : this.interferenceLangCode,
    interferenceLangName: interferenceLangName.present
        ? interferenceLangName.value
        : this.interferenceLangName,
    usesNonLatinScript: usesNonLatinScript ?? this.usesNonLatinScript,
    personalContext: personalContext ?? this.personalContext,
    focusTopicsJson: focusTopicsJson ?? this.focusTopicsJson,
    customSystemPrompt: customSystemPrompt.present
        ? customSystemPrompt.value
        : this.customSystemPrompt,
    colorMapJson: colorMapJson ?? this.colorMapJson,
    sortOrder: sortOrder ?? this.sortOrder,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  LanguageTrack copyWithCompanion(LanguageTracksCompanion data) {
    return LanguageTrack(
      id: data.id.present ? data.id.value : this.id,
      targetLangCode: data.targetLangCode.present
          ? data.targetLangCode.value
          : this.targetLangCode,
      targetLangName: data.targetLangName.present
          ? data.targetLangName.value
          : this.targetLangName,
      nativeLangCode: data.nativeLangCode.present
          ? data.nativeLangCode.value
          : this.nativeLangCode,
      nativeLangName: data.nativeLangName.present
          ? data.nativeLangName.value
          : this.nativeLangName,
      scenario: data.scenario.present ? data.scenario.value : this.scenario,
      currentLevel: data.currentLevel.present
          ? data.currentLevel.value
          : this.currentLevel,
      targetLevel: data.targetLevel.present
          ? data.targetLevel.value
          : this.targetLevel,
      trackInterference: data.trackInterference.present
          ? data.trackInterference.value
          : this.trackInterference,
      interferenceLangCode: data.interferenceLangCode.present
          ? data.interferenceLangCode.value
          : this.interferenceLangCode,
      interferenceLangName: data.interferenceLangName.present
          ? data.interferenceLangName.value
          : this.interferenceLangName,
      usesNonLatinScript: data.usesNonLatinScript.present
          ? data.usesNonLatinScript.value
          : this.usesNonLatinScript,
      personalContext: data.personalContext.present
          ? data.personalContext.value
          : this.personalContext,
      focusTopicsJson: data.focusTopicsJson.present
          ? data.focusTopicsJson.value
          : this.focusTopicsJson,
      customSystemPrompt: data.customSystemPrompt.present
          ? data.customSystemPrompt.value
          : this.customSystemPrompt,
      colorMapJson: data.colorMapJson.present
          ? data.colorMapJson.value
          : this.colorMapJson,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LanguageTrack(')
          ..write('id: $id, ')
          ..write('targetLangCode: $targetLangCode, ')
          ..write('targetLangName: $targetLangName, ')
          ..write('nativeLangCode: $nativeLangCode, ')
          ..write('nativeLangName: $nativeLangName, ')
          ..write('scenario: $scenario, ')
          ..write('currentLevel: $currentLevel, ')
          ..write('targetLevel: $targetLevel, ')
          ..write('trackInterference: $trackInterference, ')
          ..write('interferenceLangCode: $interferenceLangCode, ')
          ..write('interferenceLangName: $interferenceLangName, ')
          ..write('usesNonLatinScript: $usesNonLatinScript, ')
          ..write('personalContext: $personalContext, ')
          ..write('focusTopicsJson: $focusTopicsJson, ')
          ..write('customSystemPrompt: $customSystemPrompt, ')
          ..write('colorMapJson: $colorMapJson, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    targetLangCode,
    targetLangName,
    nativeLangCode,
    nativeLangName,
    scenario,
    currentLevel,
    targetLevel,
    trackInterference,
    interferenceLangCode,
    interferenceLangName,
    usesNonLatinScript,
    personalContext,
    focusTopicsJson,
    customSystemPrompt,
    colorMapJson,
    sortOrder,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LanguageTrack &&
          other.id == this.id &&
          other.targetLangCode == this.targetLangCode &&
          other.targetLangName == this.targetLangName &&
          other.nativeLangCode == this.nativeLangCode &&
          other.nativeLangName == this.nativeLangName &&
          other.scenario == this.scenario &&
          other.currentLevel == this.currentLevel &&
          other.targetLevel == this.targetLevel &&
          other.trackInterference == this.trackInterference &&
          other.interferenceLangCode == this.interferenceLangCode &&
          other.interferenceLangName == this.interferenceLangName &&
          other.usesNonLatinScript == this.usesNonLatinScript &&
          other.personalContext == this.personalContext &&
          other.focusTopicsJson == this.focusTopicsJson &&
          other.customSystemPrompt == this.customSystemPrompt &&
          other.colorMapJson == this.colorMapJson &&
          other.sortOrder == this.sortOrder &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class LanguageTracksCompanion extends UpdateCompanion<LanguageTrack> {
  final Value<String> id;
  final Value<String> targetLangCode;
  final Value<String> targetLangName;
  final Value<String> nativeLangCode;
  final Value<String> nativeLangName;
  final Value<String> scenario;
  final Value<String> currentLevel;
  final Value<String> targetLevel;
  final Value<bool> trackInterference;
  final Value<String?> interferenceLangCode;
  final Value<String?> interferenceLangName;
  final Value<bool> usesNonLatinScript;
  final Value<String> personalContext;
  final Value<String> focusTopicsJson;
  final Value<String?> customSystemPrompt;
  final Value<String> colorMapJson;
  final Value<int> sortOrder;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const LanguageTracksCompanion({
    this.id = const Value.absent(),
    this.targetLangCode = const Value.absent(),
    this.targetLangName = const Value.absent(),
    this.nativeLangCode = const Value.absent(),
    this.nativeLangName = const Value.absent(),
    this.scenario = const Value.absent(),
    this.currentLevel = const Value.absent(),
    this.targetLevel = const Value.absent(),
    this.trackInterference = const Value.absent(),
    this.interferenceLangCode = const Value.absent(),
    this.interferenceLangName = const Value.absent(),
    this.usesNonLatinScript = const Value.absent(),
    this.personalContext = const Value.absent(),
    this.focusTopicsJson = const Value.absent(),
    this.customSystemPrompt = const Value.absent(),
    this.colorMapJson = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LanguageTracksCompanion.insert({
    required String id,
    required String targetLangCode,
    required String targetLangName,
    required String nativeLangCode,
    required String nativeLangName,
    required String scenario,
    required String currentLevel,
    required String targetLevel,
    this.trackInterference = const Value.absent(),
    this.interferenceLangCode = const Value.absent(),
    this.interferenceLangName = const Value.absent(),
    this.usesNonLatinScript = const Value.absent(),
    this.personalContext = const Value.absent(),
    this.focusTopicsJson = const Value.absent(),
    this.customSystemPrompt = const Value.absent(),
    this.colorMapJson = const Value.absent(),
    this.sortOrder = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       targetLangCode = Value(targetLangCode),
       targetLangName = Value(targetLangName),
       nativeLangCode = Value(nativeLangCode),
       nativeLangName = Value(nativeLangName),
       scenario = Value(scenario),
       currentLevel = Value(currentLevel),
       targetLevel = Value(targetLevel),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<LanguageTrack> custom({
    Expression<String>? id,
    Expression<String>? targetLangCode,
    Expression<String>? targetLangName,
    Expression<String>? nativeLangCode,
    Expression<String>? nativeLangName,
    Expression<String>? scenario,
    Expression<String>? currentLevel,
    Expression<String>? targetLevel,
    Expression<bool>? trackInterference,
    Expression<String>? interferenceLangCode,
    Expression<String>? interferenceLangName,
    Expression<bool>? usesNonLatinScript,
    Expression<String>? personalContext,
    Expression<String>? focusTopicsJson,
    Expression<String>? customSystemPrompt,
    Expression<String>? colorMapJson,
    Expression<int>? sortOrder,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (targetLangCode != null) 'target_lang_code': targetLangCode,
      if (targetLangName != null) 'target_lang_name': targetLangName,
      if (nativeLangCode != null) 'native_lang_code': nativeLangCode,
      if (nativeLangName != null) 'native_lang_name': nativeLangName,
      if (scenario != null) 'scenario': scenario,
      if (currentLevel != null) 'current_level': currentLevel,
      if (targetLevel != null) 'target_level': targetLevel,
      if (trackInterference != null) 'track_interference': trackInterference,
      if (interferenceLangCode != null)
        'interference_lang_code': interferenceLangCode,
      if (interferenceLangName != null)
        'interference_lang_name': interferenceLangName,
      if (usesNonLatinScript != null)
        'uses_non_latin_script': usesNonLatinScript,
      if (personalContext != null) 'personal_context': personalContext,
      if (focusTopicsJson != null) 'focus_topics_json': focusTopicsJson,
      if (customSystemPrompt != null)
        'custom_system_prompt': customSystemPrompt,
      if (colorMapJson != null) 'color_map_json': colorMapJson,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LanguageTracksCompanion copyWith({
    Value<String>? id,
    Value<String>? targetLangCode,
    Value<String>? targetLangName,
    Value<String>? nativeLangCode,
    Value<String>? nativeLangName,
    Value<String>? scenario,
    Value<String>? currentLevel,
    Value<String>? targetLevel,
    Value<bool>? trackInterference,
    Value<String?>? interferenceLangCode,
    Value<String?>? interferenceLangName,
    Value<bool>? usesNonLatinScript,
    Value<String>? personalContext,
    Value<String>? focusTopicsJson,
    Value<String?>? customSystemPrompt,
    Value<String>? colorMapJson,
    Value<int>? sortOrder,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return LanguageTracksCompanion(
      id: id ?? this.id,
      targetLangCode: targetLangCode ?? this.targetLangCode,
      targetLangName: targetLangName ?? this.targetLangName,
      nativeLangCode: nativeLangCode ?? this.nativeLangCode,
      nativeLangName: nativeLangName ?? this.nativeLangName,
      scenario: scenario ?? this.scenario,
      currentLevel: currentLevel ?? this.currentLevel,
      targetLevel: targetLevel ?? this.targetLevel,
      trackInterference: trackInterference ?? this.trackInterference,
      interferenceLangCode: interferenceLangCode ?? this.interferenceLangCode,
      interferenceLangName: interferenceLangName ?? this.interferenceLangName,
      usesNonLatinScript: usesNonLatinScript ?? this.usesNonLatinScript,
      personalContext: personalContext ?? this.personalContext,
      focusTopicsJson: focusTopicsJson ?? this.focusTopicsJson,
      customSystemPrompt: customSystemPrompt ?? this.customSystemPrompt,
      colorMapJson: colorMapJson ?? this.colorMapJson,
      sortOrder: sortOrder ?? this.sortOrder,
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
    if (targetLangCode.present) {
      map['target_lang_code'] = Variable<String>(targetLangCode.value);
    }
    if (targetLangName.present) {
      map['target_lang_name'] = Variable<String>(targetLangName.value);
    }
    if (nativeLangCode.present) {
      map['native_lang_code'] = Variable<String>(nativeLangCode.value);
    }
    if (nativeLangName.present) {
      map['native_lang_name'] = Variable<String>(nativeLangName.value);
    }
    if (scenario.present) {
      map['scenario'] = Variable<String>(scenario.value);
    }
    if (currentLevel.present) {
      map['current_level'] = Variable<String>(currentLevel.value);
    }
    if (targetLevel.present) {
      map['target_level'] = Variable<String>(targetLevel.value);
    }
    if (trackInterference.present) {
      map['track_interference'] = Variable<bool>(trackInterference.value);
    }
    if (interferenceLangCode.present) {
      map['interference_lang_code'] = Variable<String>(
        interferenceLangCode.value,
      );
    }
    if (interferenceLangName.present) {
      map['interference_lang_name'] = Variable<String>(
        interferenceLangName.value,
      );
    }
    if (usesNonLatinScript.present) {
      map['uses_non_latin_script'] = Variable<bool>(usesNonLatinScript.value);
    }
    if (personalContext.present) {
      map['personal_context'] = Variable<String>(personalContext.value);
    }
    if (focusTopicsJson.present) {
      map['focus_topics_json'] = Variable<String>(focusTopicsJson.value);
    }
    if (customSystemPrompt.present) {
      map['custom_system_prompt'] = Variable<String>(customSystemPrompt.value);
    }
    if (colorMapJson.present) {
      map['color_map_json'] = Variable<String>(colorMapJson.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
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
    return (StringBuffer('LanguageTracksCompanion(')
          ..write('id: $id, ')
          ..write('targetLangCode: $targetLangCode, ')
          ..write('targetLangName: $targetLangName, ')
          ..write('nativeLangCode: $nativeLangCode, ')
          ..write('nativeLangName: $nativeLangName, ')
          ..write('scenario: $scenario, ')
          ..write('currentLevel: $currentLevel, ')
          ..write('targetLevel: $targetLevel, ')
          ..write('trackInterference: $trackInterference, ')
          ..write('interferenceLangCode: $interferenceLangCode, ')
          ..write('interferenceLangName: $interferenceLangName, ')
          ..write('usesNonLatinScript: $usesNonLatinScript, ')
          ..write('personalContext: $personalContext, ')
          ..write('focusTopicsJson: $focusTopicsJson, ')
          ..write('customSystemPrompt: $customSystemPrompt, ')
          ..write('colorMapJson: $colorMapJson, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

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
  static const VerificationMeta _trackIdMeta = const VerificationMeta(
    'trackId',
  );
  @override
  late final GeneratedColumn<String> trackId = GeneratedColumn<String>(
    'track_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES language_tracks (id) ON DELETE CASCADE',
    ),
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
  static const VerificationMeta _translationMeta = const VerificationMeta(
    'translation',
  );
  @override
  late final GeneratedColumn<String> translation = GeneratedColumn<String>(
    'translation',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pronunciationMeta = const VerificationMeta(
    'pronunciation',
  );
  @override
  late final GeneratedColumn<String> pronunciation = GeneratedColumn<String>(
    'pronunciation',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  static const VerificationMeta _basePhrasingMeta = const VerificationMeta(
    'basePhrasing',
  );
  @override
  late final GeneratedColumn<String> basePhrasing = GeneratedColumn<String>(
    'base_phrasing',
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
  static const VerificationMeta _sourceTransferMeta = const VerificationMeta(
    'sourceTransfer',
  );
  @override
  late final GeneratedColumn<String> sourceTransfer = GeneratedColumn<String>(
    'source_transfer',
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
  static const VerificationMeta _naturalTargetMeta = const VerificationMeta(
    'naturalTarget',
  );
  @override
  late final GeneratedColumn<String> naturalTarget = GeneratedColumn<String>(
    'natural_target',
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
    trackId,
    canonical,
    displayChunk,
    translation,
    pronunciation,
    category,
    register,
    state,
    isInterference,
    basePhrasing,
    interferenceType,
    sourceTransfer,
    userSaid,
    naturalTarget,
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
    if (data.containsKey('track_id')) {
      context.handle(
        _trackIdMeta,
        trackId.isAcceptableOrUnknown(data['track_id']!, _trackIdMeta),
      );
    } else if (isInserting) {
      context.missing(_trackIdMeta);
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
    if (data.containsKey('translation')) {
      context.handle(
        _translationMeta,
        translation.isAcceptableOrUnknown(
          data['translation']!,
          _translationMeta,
        ),
      );
    }
    if (data.containsKey('pronunciation')) {
      context.handle(
        _pronunciationMeta,
        pronunciation.isAcceptableOrUnknown(
          data['pronunciation']!,
          _pronunciationMeta,
        ),
      );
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
    if (data.containsKey('base_phrasing')) {
      context.handle(
        _basePhrasingMeta,
        basePhrasing.isAcceptableOrUnknown(
          data['base_phrasing']!,
          _basePhrasingMeta,
        ),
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
    if (data.containsKey('source_transfer')) {
      context.handle(
        _sourceTransferMeta,
        sourceTransfer.isAcceptableOrUnknown(
          data['source_transfer']!,
          _sourceTransferMeta,
        ),
      );
    }
    if (data.containsKey('user_said')) {
      context.handle(
        _userSaidMeta,
        userSaid.isAcceptableOrUnknown(data['user_said']!, _userSaidMeta),
      );
    }
    if (data.containsKey('natural_target')) {
      context.handle(
        _naturalTargetMeta,
        naturalTarget.isAcceptableOrUnknown(
          data['natural_target']!,
          _naturalTargetMeta,
        ),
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
    {trackId, canonical},
  ];
  @override
  LexicalEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LexicalEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      trackId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}track_id'],
      )!,
      canonical: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}canonical'],
      )!,
      displayChunk: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_chunk'],
      )!,
      translation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}translation'],
      ),
      pronunciation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pronunciation'],
      ),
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
      basePhrasing: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}base_phrasing'],
      ),
      interferenceType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}interference_type'],
      ),
      sourceTransfer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_transfer'],
      ),
      userSaid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_said'],
      ),
      naturalTarget: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}natural_target'],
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
  final String trackId;
  final String canonical;
  final String displayChunk;
  final String? translation;
  final String? pronunciation;
  final String category;
  final String register;
  final String state;
  final bool isInterference;
  final String? basePhrasing;
  final String? interferenceType;
  final String? sourceTransfer;
  final String? userSaid;
  final String? naturalTarget;
  final String note;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime stateChangedAt;
  final DateTime? lastRelapseAt;
  const LexicalEntry({
    required this.id,
    required this.trackId,
    required this.canonical,
    required this.displayChunk,
    this.translation,
    this.pronunciation,
    required this.category,
    required this.register,
    required this.state,
    required this.isInterference,
    this.basePhrasing,
    this.interferenceType,
    this.sourceTransfer,
    this.userSaid,
    this.naturalTarget,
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
    map['track_id'] = Variable<String>(trackId);
    map['canonical'] = Variable<String>(canonical);
    map['display_chunk'] = Variable<String>(displayChunk);
    if (!nullToAbsent || translation != null) {
      map['translation'] = Variable<String>(translation);
    }
    if (!nullToAbsent || pronunciation != null) {
      map['pronunciation'] = Variable<String>(pronunciation);
    }
    map['category'] = Variable<String>(category);
    map['register'] = Variable<String>(register);
    map['state'] = Variable<String>(state);
    map['is_interference'] = Variable<bool>(isInterference);
    if (!nullToAbsent || basePhrasing != null) {
      map['base_phrasing'] = Variable<String>(basePhrasing);
    }
    if (!nullToAbsent || interferenceType != null) {
      map['interference_type'] = Variable<String>(interferenceType);
    }
    if (!nullToAbsent || sourceTransfer != null) {
      map['source_transfer'] = Variable<String>(sourceTransfer);
    }
    if (!nullToAbsent || userSaid != null) {
      map['user_said'] = Variable<String>(userSaid);
    }
    if (!nullToAbsent || naturalTarget != null) {
      map['natural_target'] = Variable<String>(naturalTarget);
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
      trackId: Value(trackId),
      canonical: Value(canonical),
      displayChunk: Value(displayChunk),
      translation: translation == null && nullToAbsent
          ? const Value.absent()
          : Value(translation),
      pronunciation: pronunciation == null && nullToAbsent
          ? const Value.absent()
          : Value(pronunciation),
      category: Value(category),
      register: Value(register),
      state: Value(state),
      isInterference: Value(isInterference),
      basePhrasing: basePhrasing == null && nullToAbsent
          ? const Value.absent()
          : Value(basePhrasing),
      interferenceType: interferenceType == null && nullToAbsent
          ? const Value.absent()
          : Value(interferenceType),
      sourceTransfer: sourceTransfer == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceTransfer),
      userSaid: userSaid == null && nullToAbsent
          ? const Value.absent()
          : Value(userSaid),
      naturalTarget: naturalTarget == null && nullToAbsent
          ? const Value.absent()
          : Value(naturalTarget),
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
      trackId: serializer.fromJson<String>(json['trackId']),
      canonical: serializer.fromJson<String>(json['canonical']),
      displayChunk: serializer.fromJson<String>(json['displayChunk']),
      translation: serializer.fromJson<String?>(json['translation']),
      pronunciation: serializer.fromJson<String?>(json['pronunciation']),
      category: serializer.fromJson<String>(json['category']),
      register: serializer.fromJson<String>(json['register']),
      state: serializer.fromJson<String>(json['state']),
      isInterference: serializer.fromJson<bool>(json['isInterference']),
      basePhrasing: serializer.fromJson<String?>(json['basePhrasing']),
      interferenceType: serializer.fromJson<String?>(json['interferenceType']),
      sourceTransfer: serializer.fromJson<String?>(json['sourceTransfer']),
      userSaid: serializer.fromJson<String?>(json['userSaid']),
      naturalTarget: serializer.fromJson<String?>(json['naturalTarget']),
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
      'trackId': serializer.toJson<String>(trackId),
      'canonical': serializer.toJson<String>(canonical),
      'displayChunk': serializer.toJson<String>(displayChunk),
      'translation': serializer.toJson<String?>(translation),
      'pronunciation': serializer.toJson<String?>(pronunciation),
      'category': serializer.toJson<String>(category),
      'register': serializer.toJson<String>(register),
      'state': serializer.toJson<String>(state),
      'isInterference': serializer.toJson<bool>(isInterference),
      'basePhrasing': serializer.toJson<String?>(basePhrasing),
      'interferenceType': serializer.toJson<String?>(interferenceType),
      'sourceTransfer': serializer.toJson<String?>(sourceTransfer),
      'userSaid': serializer.toJson<String?>(userSaid),
      'naturalTarget': serializer.toJson<String?>(naturalTarget),
      'note': serializer.toJson<String>(note),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'stateChangedAt': serializer.toJson<DateTime>(stateChangedAt),
      'lastRelapseAt': serializer.toJson<DateTime?>(lastRelapseAt),
    };
  }

  LexicalEntry copyWith({
    int? id,
    String? trackId,
    String? canonical,
    String? displayChunk,
    Value<String?> translation = const Value.absent(),
    Value<String?> pronunciation = const Value.absent(),
    String? category,
    String? register,
    String? state,
    bool? isInterference,
    Value<String?> basePhrasing = const Value.absent(),
    Value<String?> interferenceType = const Value.absent(),
    Value<String?> sourceTransfer = const Value.absent(),
    Value<String?> userSaid = const Value.absent(),
    Value<String?> naturalTarget = const Value.absent(),
    String? note,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? stateChangedAt,
    Value<DateTime?> lastRelapseAt = const Value.absent(),
  }) => LexicalEntry(
    id: id ?? this.id,
    trackId: trackId ?? this.trackId,
    canonical: canonical ?? this.canonical,
    displayChunk: displayChunk ?? this.displayChunk,
    translation: translation.present ? translation.value : this.translation,
    pronunciation: pronunciation.present
        ? pronunciation.value
        : this.pronunciation,
    category: category ?? this.category,
    register: register ?? this.register,
    state: state ?? this.state,
    isInterference: isInterference ?? this.isInterference,
    basePhrasing: basePhrasing.present ? basePhrasing.value : this.basePhrasing,
    interferenceType: interferenceType.present
        ? interferenceType.value
        : this.interferenceType,
    sourceTransfer: sourceTransfer.present
        ? sourceTransfer.value
        : this.sourceTransfer,
    userSaid: userSaid.present ? userSaid.value : this.userSaid,
    naturalTarget: naturalTarget.present
        ? naturalTarget.value
        : this.naturalTarget,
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
      trackId: data.trackId.present ? data.trackId.value : this.trackId,
      canonical: data.canonical.present ? data.canonical.value : this.canonical,
      displayChunk: data.displayChunk.present
          ? data.displayChunk.value
          : this.displayChunk,
      translation: data.translation.present
          ? data.translation.value
          : this.translation,
      pronunciation: data.pronunciation.present
          ? data.pronunciation.value
          : this.pronunciation,
      category: data.category.present ? data.category.value : this.category,
      register: data.register.present ? data.register.value : this.register,
      state: data.state.present ? data.state.value : this.state,
      isInterference: data.isInterference.present
          ? data.isInterference.value
          : this.isInterference,
      basePhrasing: data.basePhrasing.present
          ? data.basePhrasing.value
          : this.basePhrasing,
      interferenceType: data.interferenceType.present
          ? data.interferenceType.value
          : this.interferenceType,
      sourceTransfer: data.sourceTransfer.present
          ? data.sourceTransfer.value
          : this.sourceTransfer,
      userSaid: data.userSaid.present ? data.userSaid.value : this.userSaid,
      naturalTarget: data.naturalTarget.present
          ? data.naturalTarget.value
          : this.naturalTarget,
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
          ..write('trackId: $trackId, ')
          ..write('canonical: $canonical, ')
          ..write('displayChunk: $displayChunk, ')
          ..write('translation: $translation, ')
          ..write('pronunciation: $pronunciation, ')
          ..write('category: $category, ')
          ..write('register: $register, ')
          ..write('state: $state, ')
          ..write('isInterference: $isInterference, ')
          ..write('basePhrasing: $basePhrasing, ')
          ..write('interferenceType: $interferenceType, ')
          ..write('sourceTransfer: $sourceTransfer, ')
          ..write('userSaid: $userSaid, ')
          ..write('naturalTarget: $naturalTarget, ')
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
    trackId,
    canonical,
    displayChunk,
    translation,
    pronunciation,
    category,
    register,
    state,
    isInterference,
    basePhrasing,
    interferenceType,
    sourceTransfer,
    userSaid,
    naturalTarget,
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
          other.trackId == this.trackId &&
          other.canonical == this.canonical &&
          other.displayChunk == this.displayChunk &&
          other.translation == this.translation &&
          other.pronunciation == this.pronunciation &&
          other.category == this.category &&
          other.register == this.register &&
          other.state == this.state &&
          other.isInterference == this.isInterference &&
          other.basePhrasing == this.basePhrasing &&
          other.interferenceType == this.interferenceType &&
          other.sourceTransfer == this.sourceTransfer &&
          other.userSaid == this.userSaid &&
          other.naturalTarget == this.naturalTarget &&
          other.note == this.note &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.stateChangedAt == this.stateChangedAt &&
          other.lastRelapseAt == this.lastRelapseAt);
}

class LexicalEntriesCompanion extends UpdateCompanion<LexicalEntry> {
  final Value<int> id;
  final Value<String> trackId;
  final Value<String> canonical;
  final Value<String> displayChunk;
  final Value<String?> translation;
  final Value<String?> pronunciation;
  final Value<String> category;
  final Value<String> register;
  final Value<String> state;
  final Value<bool> isInterference;
  final Value<String?> basePhrasing;
  final Value<String?> interferenceType;
  final Value<String?> sourceTransfer;
  final Value<String?> userSaid;
  final Value<String?> naturalTarget;
  final Value<String> note;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime> stateChangedAt;
  final Value<DateTime?> lastRelapseAt;
  const LexicalEntriesCompanion({
    this.id = const Value.absent(),
    this.trackId = const Value.absent(),
    this.canonical = const Value.absent(),
    this.displayChunk = const Value.absent(),
    this.translation = const Value.absent(),
    this.pronunciation = const Value.absent(),
    this.category = const Value.absent(),
    this.register = const Value.absent(),
    this.state = const Value.absent(),
    this.isInterference = const Value.absent(),
    this.basePhrasing = const Value.absent(),
    this.interferenceType = const Value.absent(),
    this.sourceTransfer = const Value.absent(),
    this.userSaid = const Value.absent(),
    this.naturalTarget = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.stateChangedAt = const Value.absent(),
    this.lastRelapseAt = const Value.absent(),
  });
  LexicalEntriesCompanion.insert({
    this.id = const Value.absent(),
    required String trackId,
    required String canonical,
    required String displayChunk,
    this.translation = const Value.absent(),
    this.pronunciation = const Value.absent(),
    required String category,
    this.register = const Value.absent(),
    this.state = const Value.absent(),
    this.isInterference = const Value.absent(),
    this.basePhrasing = const Value.absent(),
    this.interferenceType = const Value.absent(),
    this.sourceTransfer = const Value.absent(),
    this.userSaid = const Value.absent(),
    this.naturalTarget = const Value.absent(),
    this.note = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    required DateTime stateChangedAt,
    this.lastRelapseAt = const Value.absent(),
  }) : trackId = Value(trackId),
       canonical = Value(canonical),
       displayChunk = Value(displayChunk),
       category = Value(category),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       stateChangedAt = Value(stateChangedAt);
  static Insertable<LexicalEntry> custom({
    Expression<int>? id,
    Expression<String>? trackId,
    Expression<String>? canonical,
    Expression<String>? displayChunk,
    Expression<String>? translation,
    Expression<String>? pronunciation,
    Expression<String>? category,
    Expression<String>? register,
    Expression<String>? state,
    Expression<bool>? isInterference,
    Expression<String>? basePhrasing,
    Expression<String>? interferenceType,
    Expression<String>? sourceTransfer,
    Expression<String>? userSaid,
    Expression<String>? naturalTarget,
    Expression<String>? note,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? stateChangedAt,
    Expression<DateTime>? lastRelapseAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (trackId != null) 'track_id': trackId,
      if (canonical != null) 'canonical': canonical,
      if (displayChunk != null) 'display_chunk': displayChunk,
      if (translation != null) 'translation': translation,
      if (pronunciation != null) 'pronunciation': pronunciation,
      if (category != null) 'category': category,
      if (register != null) 'register': register,
      if (state != null) 'state': state,
      if (isInterference != null) 'is_interference': isInterference,
      if (basePhrasing != null) 'base_phrasing': basePhrasing,
      if (interferenceType != null) 'interference_type': interferenceType,
      if (sourceTransfer != null) 'source_transfer': sourceTransfer,
      if (userSaid != null) 'user_said': userSaid,
      if (naturalTarget != null) 'natural_target': naturalTarget,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (stateChangedAt != null) 'state_changed_at': stateChangedAt,
      if (lastRelapseAt != null) 'last_relapse_at': lastRelapseAt,
    });
  }

  LexicalEntriesCompanion copyWith({
    Value<int>? id,
    Value<String>? trackId,
    Value<String>? canonical,
    Value<String>? displayChunk,
    Value<String?>? translation,
    Value<String?>? pronunciation,
    Value<String>? category,
    Value<String>? register,
    Value<String>? state,
    Value<bool>? isInterference,
    Value<String?>? basePhrasing,
    Value<String?>? interferenceType,
    Value<String?>? sourceTransfer,
    Value<String?>? userSaid,
    Value<String?>? naturalTarget,
    Value<String>? note,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime>? stateChangedAt,
    Value<DateTime?>? lastRelapseAt,
  }) {
    return LexicalEntriesCompanion(
      id: id ?? this.id,
      trackId: trackId ?? this.trackId,
      canonical: canonical ?? this.canonical,
      displayChunk: displayChunk ?? this.displayChunk,
      translation: translation ?? this.translation,
      pronunciation: pronunciation ?? this.pronunciation,
      category: category ?? this.category,
      register: register ?? this.register,
      state: state ?? this.state,
      isInterference: isInterference ?? this.isInterference,
      basePhrasing: basePhrasing ?? this.basePhrasing,
      interferenceType: interferenceType ?? this.interferenceType,
      sourceTransfer: sourceTransfer ?? this.sourceTransfer,
      userSaid: userSaid ?? this.userSaid,
      naturalTarget: naturalTarget ?? this.naturalTarget,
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
    if (trackId.present) {
      map['track_id'] = Variable<String>(trackId.value);
    }
    if (canonical.present) {
      map['canonical'] = Variable<String>(canonical.value);
    }
    if (displayChunk.present) {
      map['display_chunk'] = Variable<String>(displayChunk.value);
    }
    if (translation.present) {
      map['translation'] = Variable<String>(translation.value);
    }
    if (pronunciation.present) {
      map['pronunciation'] = Variable<String>(pronunciation.value);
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
    if (basePhrasing.present) {
      map['base_phrasing'] = Variable<String>(basePhrasing.value);
    }
    if (interferenceType.present) {
      map['interference_type'] = Variable<String>(interferenceType.value);
    }
    if (sourceTransfer.present) {
      map['source_transfer'] = Variable<String>(sourceTransfer.value);
    }
    if (userSaid.present) {
      map['user_said'] = Variable<String>(userSaid.value);
    }
    if (naturalTarget.present) {
      map['natural_target'] = Variable<String>(naturalTarget.value);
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
          ..write('trackId: $trackId, ')
          ..write('canonical: $canonical, ')
          ..write('displayChunk: $displayChunk, ')
          ..write('translation: $translation, ')
          ..write('pronunciation: $pronunciation, ')
          ..write('category: $category, ')
          ..write('register: $register, ')
          ..write('state: $state, ')
          ..write('isInterference: $isInterference, ')
          ..write('basePhrasing: $basePhrasing, ')
          ..write('interferenceType: $interferenceType, ')
          ..write('sourceTransfer: $sourceTransfer, ')
          ..write('userSaid: $userSaid, ')
          ..write('naturalTarget: $naturalTarget, ')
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
  static const VerificationMeta _sourceLabelMeta = const VerificationMeta(
    'sourceLabel',
  );
  @override
  late final GeneratedColumn<String> sourceLabel = GeneratedColumn<String>(
    'source_label',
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
    sourceLabel,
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
    if (data.containsKey('source_label')) {
      context.handle(
        _sourceLabelMeta,
        sourceLabel.isAcceptableOrUnknown(
          data['source_label']!,
          _sourceLabelMeta,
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
      sourceLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_label'],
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
  final String? sourceLabel;
  final DateTime createdAt;
  const EntryExample({
    required this.id,
    required this.entryId,
    required this.kind,
    required this.sentence,
    required this.normalizedHash,
    this.sourceLabel,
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
    if (!nullToAbsent || sourceLabel != null) {
      map['source_label'] = Variable<String>(sourceLabel);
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
      sourceLabel: sourceLabel == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceLabel),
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
      sourceLabel: serializer.fromJson<String?>(json['sourceLabel']),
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
      'sourceLabel': serializer.toJson<String?>(sourceLabel),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  EntryExample copyWith({
    int? id,
    int? entryId,
    String? kind,
    String? sentence,
    String? normalizedHash,
    Value<String?> sourceLabel = const Value.absent(),
    DateTime? createdAt,
  }) => EntryExample(
    id: id ?? this.id,
    entryId: entryId ?? this.entryId,
    kind: kind ?? this.kind,
    sentence: sentence ?? this.sentence,
    normalizedHash: normalizedHash ?? this.normalizedHash,
    sourceLabel: sourceLabel.present ? sourceLabel.value : this.sourceLabel,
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
      sourceLabel: data.sourceLabel.present
          ? data.sourceLabel.value
          : this.sourceLabel,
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
          ..write('sourceLabel: $sourceLabel, ')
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
    sourceLabel,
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
          other.sourceLabel == this.sourceLabel &&
          other.createdAt == this.createdAt);
}

class EntryExamplesCompanion extends UpdateCompanion<EntryExample> {
  final Value<int> id;
  final Value<int> entryId;
  final Value<String> kind;
  final Value<String> sentence;
  final Value<String> normalizedHash;
  final Value<String?> sourceLabel;
  final Value<DateTime> createdAt;
  const EntryExamplesCompanion({
    this.id = const Value.absent(),
    this.entryId = const Value.absent(),
    this.kind = const Value.absent(),
    this.sentence = const Value.absent(),
    this.normalizedHash = const Value.absent(),
    this.sourceLabel = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  EntryExamplesCompanion.insert({
    this.id = const Value.absent(),
    required int entryId,
    required String kind,
    required String sentence,
    required String normalizedHash,
    this.sourceLabel = const Value.absent(),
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
    Expression<String>? sourceLabel,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entryId != null) 'entry_id': entryId,
      if (kind != null) 'kind': kind,
      if (sentence != null) 'sentence': sentence,
      if (normalizedHash != null) 'normalized_hash': normalizedHash,
      if (sourceLabel != null) 'source_label': sourceLabel,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  EntryExamplesCompanion copyWith({
    Value<int>? id,
    Value<int>? entryId,
    Value<String>? kind,
    Value<String>? sentence,
    Value<String>? normalizedHash,
    Value<String?>? sourceLabel,
    Value<DateTime>? createdAt,
  }) {
    return EntryExamplesCompanion(
      id: id ?? this.id,
      entryId: entryId ?? this.entryId,
      kind: kind ?? this.kind,
      sentence: sentence ?? this.sentence,
      normalizedHash: normalizedHash ?? this.normalizedHash,
      sourceLabel: sourceLabel ?? this.sourceLabel,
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
    if (sourceLabel.present) {
      map['source_label'] = Variable<String>(sourceLabel.value);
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
          ..write('sourceLabel: $sourceLabel, ')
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
  static const VerificationMeta _trackIdMeta = const VerificationMeta(
    'trackId',
  );
  @override
  late final GeneratedColumn<String> trackId = GeneratedColumn<String>(
    'track_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES language_tracks (id) ON DELETE CASCADE',
    ),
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
    trackId,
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
    if (data.containsKey('track_id')) {
      context.handle(
        _trackIdMeta,
        trackId.isAcceptableOrUnknown(data['track_id']!, _trackIdMeta),
      );
    } else if (isInserting) {
      context.missing(_trackIdMeta);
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
      trackId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}track_id'],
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
  final String trackId;
  final String summary;
  final DateTime importedAt;
  final int promotionsCount;
  final int newItemsCount;
  final int interferencesCount;
  final int processedInboxCount;
  const Session({
    required this.id,
    required this.trackId,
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
    map['track_id'] = Variable<String>(trackId);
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
      trackId: Value(trackId),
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
      trackId: serializer.fromJson<String>(json['trackId']),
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
      'trackId': serializer.toJson<String>(trackId),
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
    String? trackId,
    String? summary,
    DateTime? importedAt,
    int? promotionsCount,
    int? newItemsCount,
    int? interferencesCount,
    int? processedInboxCount,
  }) => Session(
    id: id ?? this.id,
    trackId: trackId ?? this.trackId,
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
      trackId: data.trackId.present ? data.trackId.value : this.trackId,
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
          ..write('trackId: $trackId, ')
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
    trackId,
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
          other.trackId == this.trackId &&
          other.summary == this.summary &&
          other.importedAt == this.importedAt &&
          other.promotionsCount == this.promotionsCount &&
          other.newItemsCount == this.newItemsCount &&
          other.interferencesCount == this.interferencesCount &&
          other.processedInboxCount == this.processedInboxCount);
}

class SessionsCompanion extends UpdateCompanion<Session> {
  final Value<int> id;
  final Value<String> trackId;
  final Value<String> summary;
  final Value<DateTime> importedAt;
  final Value<int> promotionsCount;
  final Value<int> newItemsCount;
  final Value<int> interferencesCount;
  final Value<int> processedInboxCount;
  const SessionsCompanion({
    this.id = const Value.absent(),
    this.trackId = const Value.absent(),
    this.summary = const Value.absent(),
    this.importedAt = const Value.absent(),
    this.promotionsCount = const Value.absent(),
    this.newItemsCount = const Value.absent(),
    this.interferencesCount = const Value.absent(),
    this.processedInboxCount = const Value.absent(),
  });
  SessionsCompanion.insert({
    this.id = const Value.absent(),
    required String trackId,
    required String summary,
    required DateTime importedAt,
    this.promotionsCount = const Value.absent(),
    this.newItemsCount = const Value.absent(),
    this.interferencesCount = const Value.absent(),
    this.processedInboxCount = const Value.absent(),
  }) : trackId = Value(trackId),
       summary = Value(summary),
       importedAt = Value(importedAt);
  static Insertable<Session> custom({
    Expression<int>? id,
    Expression<String>? trackId,
    Expression<String>? summary,
    Expression<DateTime>? importedAt,
    Expression<int>? promotionsCount,
    Expression<int>? newItemsCount,
    Expression<int>? interferencesCount,
    Expression<int>? processedInboxCount,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (trackId != null) 'track_id': trackId,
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
    Value<String>? trackId,
    Value<String>? summary,
    Value<DateTime>? importedAt,
    Value<int>? promotionsCount,
    Value<int>? newItemsCount,
    Value<int>? interferencesCount,
    Value<int>? processedInboxCount,
  }) {
    return SessionsCompanion(
      id: id ?? this.id,
      trackId: trackId ?? this.trackId,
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
    if (trackId.present) {
      map['track_id'] = Variable<String>(trackId.value);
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
          ..write('trackId: $trackId, ')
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
  static const VerificationMeta _trackIdMeta = const VerificationMeta(
    'trackId',
  );
  @override
  late final GeneratedColumn<String> trackId = GeneratedColumn<String>(
    'track_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES language_tracks (id) ON DELETE CASCADE',
    ),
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
    defaultValue: const Constant('neutral'),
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
    trackId,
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
    if (data.containsKey('track_id')) {
      context.handle(
        _trackIdMeta,
        trackId.isAcceptableOrUnknown(data['track_id']!, _trackIdMeta),
      );
    } else if (isInserting) {
      context.missing(_trackIdMeta);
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
      trackId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}track_id'],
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
  final String trackId;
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
    required this.trackId,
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
    map['track_id'] = Variable<String>(trackId);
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
      trackId: Value(trackId),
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
      trackId: serializer.fromJson<String>(json['trackId']),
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
      'trackId': serializer.toJson<String>(trackId),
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
    String? trackId,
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
    trackId: trackId ?? this.trackId,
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
      trackId: data.trackId.present ? data.trackId.value : this.trackId,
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
          ..write('trackId: $trackId, ')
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
    trackId,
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
          other.trackId == this.trackId &&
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
  final Value<String> trackId;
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
    this.trackId = const Value.absent(),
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
    required String trackId,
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
       trackId = Value(trackId),
       prompt = Value(prompt),
       answer = Value(answer),
       dueAt = Value(dueAt);
  static Insertable<FsrsCard> custom({
    Expression<int>? id,
    Expression<int>? entryId,
    Expression<String>? trackId,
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
      if (trackId != null) 'track_id': trackId,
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
    Value<String>? trackId,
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
      trackId: trackId ?? this.trackId,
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
    if (trackId.present) {
      map['track_id'] = Variable<String>(trackId.value);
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
          ..write('trackId: $trackId, ')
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
  static const VerificationMeta _trackIdMeta = const VerificationMeta(
    'trackId',
  );
  @override
  late final GeneratedColumn<String> trackId = GeneratedColumn<String>(
    'track_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES language_tracks (id) ON DELETE CASCADE',
    ),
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
    trackId,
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
    if (data.containsKey('track_id')) {
      context.handle(
        _trackIdMeta,
        trackId.isAcceptableOrUnknown(data['track_id']!, _trackIdMeta),
      );
    } else if (isInserting) {
      context.missing(_trackIdMeta);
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
      trackId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}track_id'],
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
  final String trackId;
  final int rating;
  final DateTime reviewAt;
  final int stateBefore;
  final double? stabilityAfter;
  final double? difficultyAfter;
  const FsrsReviewLog({
    required this.id,
    required this.cardId,
    required this.entryId,
    required this.trackId,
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
    map['track_id'] = Variable<String>(trackId);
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
      trackId: Value(trackId),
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
      trackId: serializer.fromJson<String>(json['trackId']),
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
      'trackId': serializer.toJson<String>(trackId),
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
    String? trackId,
    int? rating,
    DateTime? reviewAt,
    int? stateBefore,
    Value<double?> stabilityAfter = const Value.absent(),
    Value<double?> difficultyAfter = const Value.absent(),
  }) => FsrsReviewLog(
    id: id ?? this.id,
    cardId: cardId ?? this.cardId,
    entryId: entryId ?? this.entryId,
    trackId: trackId ?? this.trackId,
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
      trackId: data.trackId.present ? data.trackId.value : this.trackId,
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
          ..write('trackId: $trackId, ')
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
    trackId,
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
          other.trackId == this.trackId &&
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
  final Value<String> trackId;
  final Value<int> rating;
  final Value<DateTime> reviewAt;
  final Value<int> stateBefore;
  final Value<double?> stabilityAfter;
  final Value<double?> difficultyAfter;
  const FsrsReviewLogsCompanion({
    this.id = const Value.absent(),
    this.cardId = const Value.absent(),
    this.entryId = const Value.absent(),
    this.trackId = const Value.absent(),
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
    required String trackId,
    required int rating,
    required DateTime reviewAt,
    required int stateBefore,
    this.stabilityAfter = const Value.absent(),
    this.difficultyAfter = const Value.absent(),
  }) : cardId = Value(cardId),
       entryId = Value(entryId),
       trackId = Value(trackId),
       rating = Value(rating),
       reviewAt = Value(reviewAt),
       stateBefore = Value(stateBefore);
  static Insertable<FsrsReviewLog> custom({
    Expression<int>? id,
    Expression<int>? cardId,
    Expression<int>? entryId,
    Expression<String>? trackId,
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
      if (trackId != null) 'track_id': trackId,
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
    Value<String>? trackId,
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
      trackId: trackId ?? this.trackId,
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
    if (trackId.present) {
      map['track_id'] = Variable<String>(trackId.value);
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
          ..write('trackId: $trackId, ')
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
  static const VerificationMeta _trackIdMeta = const VerificationMeta(
    'trackId',
  );
  @override
  late final GeneratedColumn<String> trackId = GeneratedColumn<String>(
    'track_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES language_tracks (id) ON DELETE CASCADE',
    ),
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
  static const VerificationMeta _sourceTitleMeta = const VerificationMeta(
    'sourceTitle',
  );
  @override
  late final GeneratedColumn<String> sourceTitle = GeneratedColumn<String>(
    'source_title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Quick Capture'),
  );
  static const VerificationMeta _sectionMeta = const VerificationMeta(
    'section',
  );
  @override
  late final GeneratedColumn<String> section = GeneratedColumn<String>(
    'section',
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
    trackId,
    textContent,
    normalizedHash,
    sourceTitle,
    section,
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
    if (data.containsKey('track_id')) {
      context.handle(
        _trackIdMeta,
        trackId.isAcceptableOrUnknown(data['track_id']!, _trackIdMeta),
      );
    } else if (isInserting) {
      context.missing(_trackIdMeta);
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
    if (data.containsKey('source_title')) {
      context.handle(
        _sourceTitleMeta,
        sourceTitle.isAcceptableOrUnknown(
          data['source_title']!,
          _sourceTitleMeta,
        ),
      );
    }
    if (data.containsKey('section')) {
      context.handle(
        _sectionMeta,
        section.isAcceptableOrUnknown(data['section']!, _sectionMeta),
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
      trackId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}track_id'],
      )!,
      textContent: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}text'],
      )!,
      normalizedHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}normalized_hash'],
      )!,
      sourceTitle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_title'],
      )!,
      section: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}section'],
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
  final String trackId;
  final String textContent;
  final String normalizedHash;
  final String sourceTitle;
  final String? section;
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
    required this.trackId,
    required this.textContent,
    required this.normalizedHash,
    required this.sourceTitle,
    this.section,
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
    map['track_id'] = Variable<String>(trackId);
    map['text'] = Variable<String>(textContent);
    map['normalized_hash'] = Variable<String>(normalizedHash);
    map['source_title'] = Variable<String>(sourceTitle);
    if (!nullToAbsent || section != null) {
      map['section'] = Variable<String>(section);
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
      trackId: Value(trackId),
      textContent: Value(textContent),
      normalizedHash: Value(normalizedHash),
      sourceTitle: Value(sourceTitle),
      section: section == null && nullToAbsent
          ? const Value.absent()
          : Value(section),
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
      trackId: serializer.fromJson<String>(json['trackId']),
      textContent: serializer.fromJson<String>(json['textContent']),
      normalizedHash: serializer.fromJson<String>(json['normalizedHash']),
      sourceTitle: serializer.fromJson<String>(json['sourceTitle']),
      section: serializer.fromJson<String?>(json['section']),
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
      'trackId': serializer.toJson<String>(trackId),
      'textContent': serializer.toJson<String>(textContent),
      'normalizedHash': serializer.toJson<String>(normalizedHash),
      'sourceTitle': serializer.toJson<String>(sourceTitle),
      'section': serializer.toJson<String?>(section),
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
    String? trackId,
    String? textContent,
    String? normalizedHash,
    String? sourceTitle,
    Value<String?> section = const Value.absent(),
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
    trackId: trackId ?? this.trackId,
    textContent: textContent ?? this.textContent,
    normalizedHash: normalizedHash ?? this.normalizedHash,
    sourceTitle: sourceTitle ?? this.sourceTitle,
    section: section.present ? section.value : this.section,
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
      trackId: data.trackId.present ? data.trackId.value : this.trackId,
      textContent: data.textContent.present
          ? data.textContent.value
          : this.textContent,
      normalizedHash: data.normalizedHash.present
          ? data.normalizedHash.value
          : this.normalizedHash,
      sourceTitle: data.sourceTitle.present
          ? data.sourceTitle.value
          : this.sourceTitle,
      section: data.section.present ? data.section.value : this.section,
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
          ..write('trackId: $trackId, ')
          ..write('textContent: $textContent, ')
          ..write('normalizedHash: $normalizedHash, ')
          ..write('sourceTitle: $sourceTitle, ')
          ..write('section: $section, ')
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
    trackId,
    textContent,
    normalizedHash,
    sourceTitle,
    section,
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
          other.trackId == this.trackId &&
          other.textContent == this.textContent &&
          other.normalizedHash == this.normalizedHash &&
          other.sourceTitle == this.sourceTitle &&
          other.section == this.section &&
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
  final Value<String> trackId;
  final Value<String> textContent;
  final Value<String> normalizedHash;
  final Value<String> sourceTitle;
  final Value<String?> section;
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
    this.trackId = const Value.absent(),
    this.textContent = const Value.absent(),
    this.normalizedHash = const Value.absent(),
    this.sourceTitle = const Value.absent(),
    this.section = const Value.absent(),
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
    required String trackId,
    required String textContent,
    required String normalizedHash,
    this.sourceTitle = const Value.absent(),
    this.section = const Value.absent(),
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
       trackId = Value(trackId),
       textContent = Value(textContent),
       normalizedHash = Value(normalizedHash),
       intent = Value(intent),
       sourceType = Value(sourceType),
       createdAt = Value(createdAt);
  static Insertable<InboxItem> custom({
    Expression<String>? id,
    Expression<String>? trackId,
    Expression<String>? textContent,
    Expression<String>? normalizedHash,
    Expression<String>? sourceTitle,
    Expression<String>? section,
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
      if (trackId != null) 'track_id': trackId,
      if (textContent != null) 'text': textContent,
      if (normalizedHash != null) 'normalized_hash': normalizedHash,
      if (sourceTitle != null) 'source_title': sourceTitle,
      if (section != null) 'section': section,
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
    Value<String>? trackId,
    Value<String>? textContent,
    Value<String>? normalizedHash,
    Value<String>? sourceTitle,
    Value<String?>? section,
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
      trackId: trackId ?? this.trackId,
      textContent: textContent ?? this.textContent,
      normalizedHash: normalizedHash ?? this.normalizedHash,
      sourceTitle: sourceTitle ?? this.sourceTitle,
      section: section ?? this.section,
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
    if (trackId.present) {
      map['track_id'] = Variable<String>(trackId.value);
    }
    if (textContent.present) {
      map['text'] = Variable<String>(textContent.value);
    }
    if (normalizedHash.present) {
      map['normalized_hash'] = Variable<String>(normalizedHash.value);
    }
    if (sourceTitle.present) {
      map['source_title'] = Variable<String>(sourceTitle.value);
    }
    if (section.present) {
      map['section'] = Variable<String>(section.value);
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
          ..write('trackId: $trackId, ')
          ..write('textContent: $textContent, ')
          ..write('normalizedHash: $normalizedHash, ')
          ..write('sourceTitle: $sourceTitle, ')
          ..write('section: $section, ')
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

class $GrammarTopicsTable extends GrammarTopics
    with TableInfo<$GrammarTopicsTable, GrammarTopic> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GrammarTopicsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _trackIdMeta = const VerificationMeta(
    'trackId',
  );
  @override
  late final GeneratedColumn<String> trackId = GeneratedColumn<String>(
    'track_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES language_tracks (id) ON DELETE CASCADE',
    ),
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
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cefrLevelMeta = const VerificationMeta(
    'cefrLevel',
  );
  @override
  late final GeneratedColumn<String> cefrLevel = GeneratedColumn<String>(
    'cefr_level',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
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
    requiredDuringInsert: false,
    defaultValue: const Constant('structure'),
  );
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
    'state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('queued'),
  );
  static const VerificationMeta _formulaMeta = const VerificationMeta(
    'formula',
  );
  @override
  late final GeneratedColumn<String> formula = GeneratedColumn<String>(
    'formula',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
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
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _contrastNoteMeta = const VerificationMeta(
    'contrastNote',
  );
  @override
  late final GeneratedColumn<String> contrastNote = GeneratedColumn<String>(
    'contrast_note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    trackId,
    canonical,
    title,
    cefrLevel,
    category,
    state,
    formula,
    summary,
    contrastNote,
    sortOrder,
    createdAt,
    updatedAt,
    stateChangedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'grammar_topics';
  @override
  VerificationContext validateIntegrity(
    Insertable<GrammarTopic> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('track_id')) {
      context.handle(
        _trackIdMeta,
        trackId.isAcceptableOrUnknown(data['track_id']!, _trackIdMeta),
      );
    } else if (isInserting) {
      context.missing(_trackIdMeta);
    }
    if (data.containsKey('canonical')) {
      context.handle(
        _canonicalMeta,
        canonical.isAcceptableOrUnknown(data['canonical']!, _canonicalMeta),
      );
    } else if (isInserting) {
      context.missing(_canonicalMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('cefr_level')) {
      context.handle(
        _cefrLevelMeta,
        cefrLevel.isAcceptableOrUnknown(data['cefr_level']!, _cefrLevelMeta),
      );
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('state')) {
      context.handle(
        _stateMeta,
        state.isAcceptableOrUnknown(data['state']!, _stateMeta),
      );
    }
    if (data.containsKey('formula')) {
      context.handle(
        _formulaMeta,
        formula.isAcceptableOrUnknown(data['formula']!, _formulaMeta),
      );
    }
    if (data.containsKey('summary')) {
      context.handle(
        _summaryMeta,
        summary.isAcceptableOrUnknown(data['summary']!, _summaryMeta),
      );
    }
    if (data.containsKey('contrast_note')) {
      context.handle(
        _contrastNoteMeta,
        contrastNote.isAcceptableOrUnknown(
          data['contrast_note']!,
          _contrastNoteMeta,
        ),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {trackId, canonical},
  ];
  @override
  GrammarTopic map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GrammarTopic(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      trackId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}track_id'],
      )!,
      canonical: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}canonical'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      cefrLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cefr_level'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      state: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}state'],
      )!,
      formula: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}formula'],
      )!,
      summary: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}summary'],
      )!,
      contrastNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}contrast_note'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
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
    );
  }

  @override
  $GrammarTopicsTable createAlias(String alias) {
    return $GrammarTopicsTable(attachedDatabase, alias);
  }
}

class GrammarTopic extends DataClass implements Insertable<GrammarTopic> {
  final int id;
  final String trackId;
  final String canonical;
  final String title;
  final String cefrLevel;
  final String category;
  final String state;
  final String formula;
  final String summary;
  final String contrastNote;
  final int sortOrder;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime stateChangedAt;
  const GrammarTopic({
    required this.id,
    required this.trackId,
    required this.canonical,
    required this.title,
    required this.cefrLevel,
    required this.category,
    required this.state,
    required this.formula,
    required this.summary,
    required this.contrastNote,
    required this.sortOrder,
    required this.createdAt,
    required this.updatedAt,
    required this.stateChangedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['track_id'] = Variable<String>(trackId);
    map['canonical'] = Variable<String>(canonical);
    map['title'] = Variable<String>(title);
    map['cefr_level'] = Variable<String>(cefrLevel);
    map['category'] = Variable<String>(category);
    map['state'] = Variable<String>(state);
    map['formula'] = Variable<String>(formula);
    map['summary'] = Variable<String>(summary);
    map['contrast_note'] = Variable<String>(contrastNote);
    map['sort_order'] = Variable<int>(sortOrder);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['state_changed_at'] = Variable<DateTime>(stateChangedAt);
    return map;
  }

  GrammarTopicsCompanion toCompanion(bool nullToAbsent) {
    return GrammarTopicsCompanion(
      id: Value(id),
      trackId: Value(trackId),
      canonical: Value(canonical),
      title: Value(title),
      cefrLevel: Value(cefrLevel),
      category: Value(category),
      state: Value(state),
      formula: Value(formula),
      summary: Value(summary),
      contrastNote: Value(contrastNote),
      sortOrder: Value(sortOrder),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      stateChangedAt: Value(stateChangedAt),
    );
  }

  factory GrammarTopic.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GrammarTopic(
      id: serializer.fromJson<int>(json['id']),
      trackId: serializer.fromJson<String>(json['trackId']),
      canonical: serializer.fromJson<String>(json['canonical']),
      title: serializer.fromJson<String>(json['title']),
      cefrLevel: serializer.fromJson<String>(json['cefrLevel']),
      category: serializer.fromJson<String>(json['category']),
      state: serializer.fromJson<String>(json['state']),
      formula: serializer.fromJson<String>(json['formula']),
      summary: serializer.fromJson<String>(json['summary']),
      contrastNote: serializer.fromJson<String>(json['contrastNote']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      stateChangedAt: serializer.fromJson<DateTime>(json['stateChangedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'trackId': serializer.toJson<String>(trackId),
      'canonical': serializer.toJson<String>(canonical),
      'title': serializer.toJson<String>(title),
      'cefrLevel': serializer.toJson<String>(cefrLevel),
      'category': serializer.toJson<String>(category),
      'state': serializer.toJson<String>(state),
      'formula': serializer.toJson<String>(formula),
      'summary': serializer.toJson<String>(summary),
      'contrastNote': serializer.toJson<String>(contrastNote),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'stateChangedAt': serializer.toJson<DateTime>(stateChangedAt),
    };
  }

  GrammarTopic copyWith({
    int? id,
    String? trackId,
    String? canonical,
    String? title,
    String? cefrLevel,
    String? category,
    String? state,
    String? formula,
    String? summary,
    String? contrastNote,
    int? sortOrder,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? stateChangedAt,
  }) => GrammarTopic(
    id: id ?? this.id,
    trackId: trackId ?? this.trackId,
    canonical: canonical ?? this.canonical,
    title: title ?? this.title,
    cefrLevel: cefrLevel ?? this.cefrLevel,
    category: category ?? this.category,
    state: state ?? this.state,
    formula: formula ?? this.formula,
    summary: summary ?? this.summary,
    contrastNote: contrastNote ?? this.contrastNote,
    sortOrder: sortOrder ?? this.sortOrder,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    stateChangedAt: stateChangedAt ?? this.stateChangedAt,
  );
  GrammarTopic copyWithCompanion(GrammarTopicsCompanion data) {
    return GrammarTopic(
      id: data.id.present ? data.id.value : this.id,
      trackId: data.trackId.present ? data.trackId.value : this.trackId,
      canonical: data.canonical.present ? data.canonical.value : this.canonical,
      title: data.title.present ? data.title.value : this.title,
      cefrLevel: data.cefrLevel.present ? data.cefrLevel.value : this.cefrLevel,
      category: data.category.present ? data.category.value : this.category,
      state: data.state.present ? data.state.value : this.state,
      formula: data.formula.present ? data.formula.value : this.formula,
      summary: data.summary.present ? data.summary.value : this.summary,
      contrastNote: data.contrastNote.present
          ? data.contrastNote.value
          : this.contrastNote,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      stateChangedAt: data.stateChangedAt.present
          ? data.stateChangedAt.value
          : this.stateChangedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GrammarTopic(')
          ..write('id: $id, ')
          ..write('trackId: $trackId, ')
          ..write('canonical: $canonical, ')
          ..write('title: $title, ')
          ..write('cefrLevel: $cefrLevel, ')
          ..write('category: $category, ')
          ..write('state: $state, ')
          ..write('formula: $formula, ')
          ..write('summary: $summary, ')
          ..write('contrastNote: $contrastNote, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('stateChangedAt: $stateChangedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    trackId,
    canonical,
    title,
    cefrLevel,
    category,
    state,
    formula,
    summary,
    contrastNote,
    sortOrder,
    createdAt,
    updatedAt,
    stateChangedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GrammarTopic &&
          other.id == this.id &&
          other.trackId == this.trackId &&
          other.canonical == this.canonical &&
          other.title == this.title &&
          other.cefrLevel == this.cefrLevel &&
          other.category == this.category &&
          other.state == this.state &&
          other.formula == this.formula &&
          other.summary == this.summary &&
          other.contrastNote == this.contrastNote &&
          other.sortOrder == this.sortOrder &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.stateChangedAt == this.stateChangedAt);
}

class GrammarTopicsCompanion extends UpdateCompanion<GrammarTopic> {
  final Value<int> id;
  final Value<String> trackId;
  final Value<String> canonical;
  final Value<String> title;
  final Value<String> cefrLevel;
  final Value<String> category;
  final Value<String> state;
  final Value<String> formula;
  final Value<String> summary;
  final Value<String> contrastNote;
  final Value<int> sortOrder;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime> stateChangedAt;
  const GrammarTopicsCompanion({
    this.id = const Value.absent(),
    this.trackId = const Value.absent(),
    this.canonical = const Value.absent(),
    this.title = const Value.absent(),
    this.cefrLevel = const Value.absent(),
    this.category = const Value.absent(),
    this.state = const Value.absent(),
    this.formula = const Value.absent(),
    this.summary = const Value.absent(),
    this.contrastNote = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.stateChangedAt = const Value.absent(),
  });
  GrammarTopicsCompanion.insert({
    this.id = const Value.absent(),
    required String trackId,
    required String canonical,
    required String title,
    this.cefrLevel = const Value.absent(),
    this.category = const Value.absent(),
    this.state = const Value.absent(),
    this.formula = const Value.absent(),
    this.summary = const Value.absent(),
    this.contrastNote = const Value.absent(),
    this.sortOrder = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    required DateTime stateChangedAt,
  }) : trackId = Value(trackId),
       canonical = Value(canonical),
       title = Value(title),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       stateChangedAt = Value(stateChangedAt);
  static Insertable<GrammarTopic> custom({
    Expression<int>? id,
    Expression<String>? trackId,
    Expression<String>? canonical,
    Expression<String>? title,
    Expression<String>? cefrLevel,
    Expression<String>? category,
    Expression<String>? state,
    Expression<String>? formula,
    Expression<String>? summary,
    Expression<String>? contrastNote,
    Expression<int>? sortOrder,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? stateChangedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (trackId != null) 'track_id': trackId,
      if (canonical != null) 'canonical': canonical,
      if (title != null) 'title': title,
      if (cefrLevel != null) 'cefr_level': cefrLevel,
      if (category != null) 'category': category,
      if (state != null) 'state': state,
      if (formula != null) 'formula': formula,
      if (summary != null) 'summary': summary,
      if (contrastNote != null) 'contrast_note': contrastNote,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (stateChangedAt != null) 'state_changed_at': stateChangedAt,
    });
  }

  GrammarTopicsCompanion copyWith({
    Value<int>? id,
    Value<String>? trackId,
    Value<String>? canonical,
    Value<String>? title,
    Value<String>? cefrLevel,
    Value<String>? category,
    Value<String>? state,
    Value<String>? formula,
    Value<String>? summary,
    Value<String>? contrastNote,
    Value<int>? sortOrder,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime>? stateChangedAt,
  }) {
    return GrammarTopicsCompanion(
      id: id ?? this.id,
      trackId: trackId ?? this.trackId,
      canonical: canonical ?? this.canonical,
      title: title ?? this.title,
      cefrLevel: cefrLevel ?? this.cefrLevel,
      category: category ?? this.category,
      state: state ?? this.state,
      formula: formula ?? this.formula,
      summary: summary ?? this.summary,
      contrastNote: contrastNote ?? this.contrastNote,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      stateChangedAt: stateChangedAt ?? this.stateChangedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (trackId.present) {
      map['track_id'] = Variable<String>(trackId.value);
    }
    if (canonical.present) {
      map['canonical'] = Variable<String>(canonical.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (cefrLevel.present) {
      map['cefr_level'] = Variable<String>(cefrLevel.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (formula.present) {
      map['formula'] = Variable<String>(formula.value);
    }
    if (summary.present) {
      map['summary'] = Variable<String>(summary.value);
    }
    if (contrastNote.present) {
      map['contrast_note'] = Variable<String>(contrastNote.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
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
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GrammarTopicsCompanion(')
          ..write('id: $id, ')
          ..write('trackId: $trackId, ')
          ..write('canonical: $canonical, ')
          ..write('title: $title, ')
          ..write('cefrLevel: $cefrLevel, ')
          ..write('category: $category, ')
          ..write('state: $state, ')
          ..write('formula: $formula, ')
          ..write('summary: $summary, ')
          ..write('contrastNote: $contrastNote, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('stateChangedAt: $stateChangedAt')
          ..write(')'))
        .toString();
  }
}

class $GrammarExamplesTable extends GrammarExamples
    with TableInfo<$GrammarExamplesTable, GrammarExample> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GrammarExamplesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _topicIdMeta = const VerificationMeta(
    'topicId',
  );
  @override
  late final GeneratedColumn<int> topicId = GeneratedColumn<int>(
    'topic_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES grammar_topics (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('correct'),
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
  static const VerificationMeta _wrongSentenceMeta = const VerificationMeta(
    'wrongSentence',
  );
  @override
  late final GeneratedColumn<String> wrongSentence = GeneratedColumn<String>(
    'wrong_sentence',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _translationMeta = const VerificationMeta(
    'translation',
  );
  @override
  late final GeneratedColumn<String> translation = GeneratedColumn<String>(
    'translation',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pronunciationMeta = const VerificationMeta(
    'pronunciation',
  );
  @override
  late final GeneratedColumn<String> pronunciation = GeneratedColumn<String>(
    'pronunciation',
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
    topicId,
    kind,
    sentence,
    wrongSentence,
    translation,
    pronunciation,
    note,
    normalizedHash,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'grammar_examples';
  @override
  VerificationContext validateIntegrity(
    Insertable<GrammarExample> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('topic_id')) {
      context.handle(
        _topicIdMeta,
        topicId.isAcceptableOrUnknown(data['topic_id']!, _topicIdMeta),
      );
    } else if (isInserting) {
      context.missing(_topicIdMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    }
    if (data.containsKey('sentence')) {
      context.handle(
        _sentenceMeta,
        sentence.isAcceptableOrUnknown(data['sentence']!, _sentenceMeta),
      );
    } else if (isInserting) {
      context.missing(_sentenceMeta);
    }
    if (data.containsKey('wrong_sentence')) {
      context.handle(
        _wrongSentenceMeta,
        wrongSentence.isAcceptableOrUnknown(
          data['wrong_sentence']!,
          _wrongSentenceMeta,
        ),
      );
    }
    if (data.containsKey('translation')) {
      context.handle(
        _translationMeta,
        translation.isAcceptableOrUnknown(
          data['translation']!,
          _translationMeta,
        ),
      );
    }
    if (data.containsKey('pronunciation')) {
      context.handle(
        _pronunciationMeta,
        pronunciation.isAcceptableOrUnknown(
          data['pronunciation']!,
          _pronunciationMeta,
        ),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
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
    {topicId, normalizedHash},
  ];
  @override
  GrammarExample map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GrammarExample(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      topicId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}topic_id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      sentence: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sentence'],
      )!,
      wrongSentence: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}wrong_sentence'],
      ),
      translation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}translation'],
      ),
      pronunciation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pronunciation'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      normalizedHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}normalized_hash'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $GrammarExamplesTable createAlias(String alias) {
    return $GrammarExamplesTable(attachedDatabase, alias);
  }
}

class GrammarExample extends DataClass implements Insertable<GrammarExample> {
  final int id;
  final int topicId;
  final String kind;
  final String sentence;
  final String? wrongSentence;
  final String? translation;
  final String? pronunciation;
  final String note;
  final String normalizedHash;
  final DateTime createdAt;
  const GrammarExample({
    required this.id,
    required this.topicId,
    required this.kind,
    required this.sentence,
    this.wrongSentence,
    this.translation,
    this.pronunciation,
    required this.note,
    required this.normalizedHash,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['topic_id'] = Variable<int>(topicId);
    map['kind'] = Variable<String>(kind);
    map['sentence'] = Variable<String>(sentence);
    if (!nullToAbsent || wrongSentence != null) {
      map['wrong_sentence'] = Variable<String>(wrongSentence);
    }
    if (!nullToAbsent || translation != null) {
      map['translation'] = Variable<String>(translation);
    }
    if (!nullToAbsent || pronunciation != null) {
      map['pronunciation'] = Variable<String>(pronunciation);
    }
    map['note'] = Variable<String>(note);
    map['normalized_hash'] = Variable<String>(normalizedHash);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  GrammarExamplesCompanion toCompanion(bool nullToAbsent) {
    return GrammarExamplesCompanion(
      id: Value(id),
      topicId: Value(topicId),
      kind: Value(kind),
      sentence: Value(sentence),
      wrongSentence: wrongSentence == null && nullToAbsent
          ? const Value.absent()
          : Value(wrongSentence),
      translation: translation == null && nullToAbsent
          ? const Value.absent()
          : Value(translation),
      pronunciation: pronunciation == null && nullToAbsent
          ? const Value.absent()
          : Value(pronunciation),
      note: Value(note),
      normalizedHash: Value(normalizedHash),
      createdAt: Value(createdAt),
    );
  }

  factory GrammarExample.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GrammarExample(
      id: serializer.fromJson<int>(json['id']),
      topicId: serializer.fromJson<int>(json['topicId']),
      kind: serializer.fromJson<String>(json['kind']),
      sentence: serializer.fromJson<String>(json['sentence']),
      wrongSentence: serializer.fromJson<String?>(json['wrongSentence']),
      translation: serializer.fromJson<String?>(json['translation']),
      pronunciation: serializer.fromJson<String?>(json['pronunciation']),
      note: serializer.fromJson<String>(json['note']),
      normalizedHash: serializer.fromJson<String>(json['normalizedHash']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'topicId': serializer.toJson<int>(topicId),
      'kind': serializer.toJson<String>(kind),
      'sentence': serializer.toJson<String>(sentence),
      'wrongSentence': serializer.toJson<String?>(wrongSentence),
      'translation': serializer.toJson<String?>(translation),
      'pronunciation': serializer.toJson<String?>(pronunciation),
      'note': serializer.toJson<String>(note),
      'normalizedHash': serializer.toJson<String>(normalizedHash),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  GrammarExample copyWith({
    int? id,
    int? topicId,
    String? kind,
    String? sentence,
    Value<String?> wrongSentence = const Value.absent(),
    Value<String?> translation = const Value.absent(),
    Value<String?> pronunciation = const Value.absent(),
    String? note,
    String? normalizedHash,
    DateTime? createdAt,
  }) => GrammarExample(
    id: id ?? this.id,
    topicId: topicId ?? this.topicId,
    kind: kind ?? this.kind,
    sentence: sentence ?? this.sentence,
    wrongSentence: wrongSentence.present
        ? wrongSentence.value
        : this.wrongSentence,
    translation: translation.present ? translation.value : this.translation,
    pronunciation: pronunciation.present
        ? pronunciation.value
        : this.pronunciation,
    note: note ?? this.note,
    normalizedHash: normalizedHash ?? this.normalizedHash,
    createdAt: createdAt ?? this.createdAt,
  );
  GrammarExample copyWithCompanion(GrammarExamplesCompanion data) {
    return GrammarExample(
      id: data.id.present ? data.id.value : this.id,
      topicId: data.topicId.present ? data.topicId.value : this.topicId,
      kind: data.kind.present ? data.kind.value : this.kind,
      sentence: data.sentence.present ? data.sentence.value : this.sentence,
      wrongSentence: data.wrongSentence.present
          ? data.wrongSentence.value
          : this.wrongSentence,
      translation: data.translation.present
          ? data.translation.value
          : this.translation,
      pronunciation: data.pronunciation.present
          ? data.pronunciation.value
          : this.pronunciation,
      note: data.note.present ? data.note.value : this.note,
      normalizedHash: data.normalizedHash.present
          ? data.normalizedHash.value
          : this.normalizedHash,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GrammarExample(')
          ..write('id: $id, ')
          ..write('topicId: $topicId, ')
          ..write('kind: $kind, ')
          ..write('sentence: $sentence, ')
          ..write('wrongSentence: $wrongSentence, ')
          ..write('translation: $translation, ')
          ..write('pronunciation: $pronunciation, ')
          ..write('note: $note, ')
          ..write('normalizedHash: $normalizedHash, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    topicId,
    kind,
    sentence,
    wrongSentence,
    translation,
    pronunciation,
    note,
    normalizedHash,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GrammarExample &&
          other.id == this.id &&
          other.topicId == this.topicId &&
          other.kind == this.kind &&
          other.sentence == this.sentence &&
          other.wrongSentence == this.wrongSentence &&
          other.translation == this.translation &&
          other.pronunciation == this.pronunciation &&
          other.note == this.note &&
          other.normalizedHash == this.normalizedHash &&
          other.createdAt == this.createdAt);
}

class GrammarExamplesCompanion extends UpdateCompanion<GrammarExample> {
  final Value<int> id;
  final Value<int> topicId;
  final Value<String> kind;
  final Value<String> sentence;
  final Value<String?> wrongSentence;
  final Value<String?> translation;
  final Value<String?> pronunciation;
  final Value<String> note;
  final Value<String> normalizedHash;
  final Value<DateTime> createdAt;
  const GrammarExamplesCompanion({
    this.id = const Value.absent(),
    this.topicId = const Value.absent(),
    this.kind = const Value.absent(),
    this.sentence = const Value.absent(),
    this.wrongSentence = const Value.absent(),
    this.translation = const Value.absent(),
    this.pronunciation = const Value.absent(),
    this.note = const Value.absent(),
    this.normalizedHash = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  GrammarExamplesCompanion.insert({
    this.id = const Value.absent(),
    required int topicId,
    this.kind = const Value.absent(),
    required String sentence,
    this.wrongSentence = const Value.absent(),
    this.translation = const Value.absent(),
    this.pronunciation = const Value.absent(),
    this.note = const Value.absent(),
    required String normalizedHash,
    required DateTime createdAt,
  }) : topicId = Value(topicId),
       sentence = Value(sentence),
       normalizedHash = Value(normalizedHash),
       createdAt = Value(createdAt);
  static Insertable<GrammarExample> custom({
    Expression<int>? id,
    Expression<int>? topicId,
    Expression<String>? kind,
    Expression<String>? sentence,
    Expression<String>? wrongSentence,
    Expression<String>? translation,
    Expression<String>? pronunciation,
    Expression<String>? note,
    Expression<String>? normalizedHash,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (topicId != null) 'topic_id': topicId,
      if (kind != null) 'kind': kind,
      if (sentence != null) 'sentence': sentence,
      if (wrongSentence != null) 'wrong_sentence': wrongSentence,
      if (translation != null) 'translation': translation,
      if (pronunciation != null) 'pronunciation': pronunciation,
      if (note != null) 'note': note,
      if (normalizedHash != null) 'normalized_hash': normalizedHash,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  GrammarExamplesCompanion copyWith({
    Value<int>? id,
    Value<int>? topicId,
    Value<String>? kind,
    Value<String>? sentence,
    Value<String?>? wrongSentence,
    Value<String?>? translation,
    Value<String?>? pronunciation,
    Value<String>? note,
    Value<String>? normalizedHash,
    Value<DateTime>? createdAt,
  }) {
    return GrammarExamplesCompanion(
      id: id ?? this.id,
      topicId: topicId ?? this.topicId,
      kind: kind ?? this.kind,
      sentence: sentence ?? this.sentence,
      wrongSentence: wrongSentence ?? this.wrongSentence,
      translation: translation ?? this.translation,
      pronunciation: pronunciation ?? this.pronunciation,
      note: note ?? this.note,
      normalizedHash: normalizedHash ?? this.normalizedHash,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (topicId.present) {
      map['topic_id'] = Variable<int>(topicId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (sentence.present) {
      map['sentence'] = Variable<String>(sentence.value);
    }
    if (wrongSentence.present) {
      map['wrong_sentence'] = Variable<String>(wrongSentence.value);
    }
    if (translation.present) {
      map['translation'] = Variable<String>(translation.value);
    }
    if (pronunciation.present) {
      map['pronunciation'] = Variable<String>(pronunciation.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (normalizedHash.present) {
      map['normalized_hash'] = Variable<String>(normalizedHash.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GrammarExamplesCompanion(')
          ..write('id: $id, ')
          ..write('topicId: $topicId, ')
          ..write('kind: $kind, ')
          ..write('sentence: $sentence, ')
          ..write('wrongSentence: $wrongSentence, ')
          ..write('translation: $translation, ')
          ..write('pronunciation: $pronunciation, ')
          ..write('note: $note, ')
          ..write('normalizedHash: $normalizedHash, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $GrammarCardsTable extends GrammarCards
    with TableInfo<$GrammarCardsTable, GrammarCard> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GrammarCardsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _topicIdMeta = const VerificationMeta(
    'topicId',
  );
  @override
  late final GeneratedColumn<int> topicId = GeneratedColumn<int>(
    'topic_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES grammar_topics (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _trackIdMeta = const VerificationMeta(
    'trackId',
  );
  @override
  late final GeneratedColumn<String> trackId = GeneratedColumn<String>(
    'track_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES language_tracks (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _exerciseTypeMeta = const VerificationMeta(
    'exerciseType',
  );
  @override
  late final GeneratedColumn<String> exerciseType = GeneratedColumn<String>(
    'exercise_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('cloze'),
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
  static const VerificationMeta _cueMeta = const VerificationMeta('cue');
  @override
  late final GeneratedColumn<String> cue = GeneratedColumn<String>(
    'cue',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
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
  static const VerificationMeta _pronunciationMeta = const VerificationMeta(
    'pronunciation',
  );
  @override
  late final GeneratedColumn<String> pronunciation = GeneratedColumn<String>(
    'pronunciation',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _translationMeta = const VerificationMeta(
    'translation',
  );
  @override
  late final GeneratedColumn<String> translation = GeneratedColumn<String>(
    'translation',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _explanationMeta = const VerificationMeta(
    'explanation',
  );
  @override
  late final GeneratedColumn<String> explanation = GeneratedColumn<String>(
    'explanation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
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
    topicId,
    trackId,
    exerciseType,
    prompt,
    cue,
    answer,
    pronunciation,
    translation,
    explanation,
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
  static const String $name = 'grammar_cards';
  @override
  VerificationContext validateIntegrity(
    Insertable<GrammarCard> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('topic_id')) {
      context.handle(
        _topicIdMeta,
        topicId.isAcceptableOrUnknown(data['topic_id']!, _topicIdMeta),
      );
    } else if (isInserting) {
      context.missing(_topicIdMeta);
    }
    if (data.containsKey('track_id')) {
      context.handle(
        _trackIdMeta,
        trackId.isAcceptableOrUnknown(data['track_id']!, _trackIdMeta),
      );
    } else if (isInserting) {
      context.missing(_trackIdMeta);
    }
    if (data.containsKey('exercise_type')) {
      context.handle(
        _exerciseTypeMeta,
        exerciseType.isAcceptableOrUnknown(
          data['exercise_type']!,
          _exerciseTypeMeta,
        ),
      );
    }
    if (data.containsKey('prompt')) {
      context.handle(
        _promptMeta,
        prompt.isAcceptableOrUnknown(data['prompt']!, _promptMeta),
      );
    } else if (isInserting) {
      context.missing(_promptMeta);
    }
    if (data.containsKey('cue')) {
      context.handle(
        _cueMeta,
        cue.isAcceptableOrUnknown(data['cue']!, _cueMeta),
      );
    }
    if (data.containsKey('answer')) {
      context.handle(
        _answerMeta,
        answer.isAcceptableOrUnknown(data['answer']!, _answerMeta),
      );
    } else if (isInserting) {
      context.missing(_answerMeta);
    }
    if (data.containsKey('pronunciation')) {
      context.handle(
        _pronunciationMeta,
        pronunciation.isAcceptableOrUnknown(
          data['pronunciation']!,
          _pronunciationMeta,
        ),
      );
    }
    if (data.containsKey('translation')) {
      context.handle(
        _translationMeta,
        translation.isAcceptableOrUnknown(
          data['translation']!,
          _translationMeta,
        ),
      );
    }
    if (data.containsKey('explanation')) {
      context.handle(
        _explanationMeta,
        explanation.isAcceptableOrUnknown(
          data['explanation']!,
          _explanationMeta,
        ),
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
  GrammarCard map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GrammarCard(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      topicId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}topic_id'],
      )!,
      trackId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}track_id'],
      )!,
      exerciseType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise_type'],
      )!,
      prompt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prompt'],
      )!,
      cue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cue'],
      )!,
      answer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}answer'],
      )!,
      pronunciation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pronunciation'],
      ),
      translation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}translation'],
      ),
      explanation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}explanation'],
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
  $GrammarCardsTable createAlias(String alias) {
    return $GrammarCardsTable(attachedDatabase, alias);
  }
}

class GrammarCard extends DataClass implements Insertable<GrammarCard> {
  final int id;
  final int topicId;
  final String trackId;
  final String exerciseType;
  final String prompt;
  final String cue;
  final String answer;
  final String? pronunciation;
  final String? translation;
  final String explanation;
  final bool isActive;
  final int fsrsState;
  final int? step;
  final double? stability;
  final double? difficulty;
  final DateTime dueAt;
  final DateTime? lastReviewAt;
  final int reviewCount;
  const GrammarCard({
    required this.id,
    required this.topicId,
    required this.trackId,
    required this.exerciseType,
    required this.prompt,
    required this.cue,
    required this.answer,
    this.pronunciation,
    this.translation,
    required this.explanation,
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
    map['topic_id'] = Variable<int>(topicId);
    map['track_id'] = Variable<String>(trackId);
    map['exercise_type'] = Variable<String>(exerciseType);
    map['prompt'] = Variable<String>(prompt);
    map['cue'] = Variable<String>(cue);
    map['answer'] = Variable<String>(answer);
    if (!nullToAbsent || pronunciation != null) {
      map['pronunciation'] = Variable<String>(pronunciation);
    }
    if (!nullToAbsent || translation != null) {
      map['translation'] = Variable<String>(translation);
    }
    map['explanation'] = Variable<String>(explanation);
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

  GrammarCardsCompanion toCompanion(bool nullToAbsent) {
    return GrammarCardsCompanion(
      id: Value(id),
      topicId: Value(topicId),
      trackId: Value(trackId),
      exerciseType: Value(exerciseType),
      prompt: Value(prompt),
      cue: Value(cue),
      answer: Value(answer),
      pronunciation: pronunciation == null && nullToAbsent
          ? const Value.absent()
          : Value(pronunciation),
      translation: translation == null && nullToAbsent
          ? const Value.absent()
          : Value(translation),
      explanation: Value(explanation),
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

  factory GrammarCard.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GrammarCard(
      id: serializer.fromJson<int>(json['id']),
      topicId: serializer.fromJson<int>(json['topicId']),
      trackId: serializer.fromJson<String>(json['trackId']),
      exerciseType: serializer.fromJson<String>(json['exerciseType']),
      prompt: serializer.fromJson<String>(json['prompt']),
      cue: serializer.fromJson<String>(json['cue']),
      answer: serializer.fromJson<String>(json['answer']),
      pronunciation: serializer.fromJson<String?>(json['pronunciation']),
      translation: serializer.fromJson<String?>(json['translation']),
      explanation: serializer.fromJson<String>(json['explanation']),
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
      'topicId': serializer.toJson<int>(topicId),
      'trackId': serializer.toJson<String>(trackId),
      'exerciseType': serializer.toJson<String>(exerciseType),
      'prompt': serializer.toJson<String>(prompt),
      'cue': serializer.toJson<String>(cue),
      'answer': serializer.toJson<String>(answer),
      'pronunciation': serializer.toJson<String?>(pronunciation),
      'translation': serializer.toJson<String?>(translation),
      'explanation': serializer.toJson<String>(explanation),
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

  GrammarCard copyWith({
    int? id,
    int? topicId,
    String? trackId,
    String? exerciseType,
    String? prompt,
    String? cue,
    String? answer,
    Value<String?> pronunciation = const Value.absent(),
    Value<String?> translation = const Value.absent(),
    String? explanation,
    bool? isActive,
    int? fsrsState,
    Value<int?> step = const Value.absent(),
    Value<double?> stability = const Value.absent(),
    Value<double?> difficulty = const Value.absent(),
    DateTime? dueAt,
    Value<DateTime?> lastReviewAt = const Value.absent(),
    int? reviewCount,
  }) => GrammarCard(
    id: id ?? this.id,
    topicId: topicId ?? this.topicId,
    trackId: trackId ?? this.trackId,
    exerciseType: exerciseType ?? this.exerciseType,
    prompt: prompt ?? this.prompt,
    cue: cue ?? this.cue,
    answer: answer ?? this.answer,
    pronunciation: pronunciation.present
        ? pronunciation.value
        : this.pronunciation,
    translation: translation.present ? translation.value : this.translation,
    explanation: explanation ?? this.explanation,
    isActive: isActive ?? this.isActive,
    fsrsState: fsrsState ?? this.fsrsState,
    step: step.present ? step.value : this.step,
    stability: stability.present ? stability.value : this.stability,
    difficulty: difficulty.present ? difficulty.value : this.difficulty,
    dueAt: dueAt ?? this.dueAt,
    lastReviewAt: lastReviewAt.present ? lastReviewAt.value : this.lastReviewAt,
    reviewCount: reviewCount ?? this.reviewCount,
  );
  GrammarCard copyWithCompanion(GrammarCardsCompanion data) {
    return GrammarCard(
      id: data.id.present ? data.id.value : this.id,
      topicId: data.topicId.present ? data.topicId.value : this.topicId,
      trackId: data.trackId.present ? data.trackId.value : this.trackId,
      exerciseType: data.exerciseType.present
          ? data.exerciseType.value
          : this.exerciseType,
      prompt: data.prompt.present ? data.prompt.value : this.prompt,
      cue: data.cue.present ? data.cue.value : this.cue,
      answer: data.answer.present ? data.answer.value : this.answer,
      pronunciation: data.pronunciation.present
          ? data.pronunciation.value
          : this.pronunciation,
      translation: data.translation.present
          ? data.translation.value
          : this.translation,
      explanation: data.explanation.present
          ? data.explanation.value
          : this.explanation,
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
    return (StringBuffer('GrammarCard(')
          ..write('id: $id, ')
          ..write('topicId: $topicId, ')
          ..write('trackId: $trackId, ')
          ..write('exerciseType: $exerciseType, ')
          ..write('prompt: $prompt, ')
          ..write('cue: $cue, ')
          ..write('answer: $answer, ')
          ..write('pronunciation: $pronunciation, ')
          ..write('translation: $translation, ')
          ..write('explanation: $explanation, ')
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
    topicId,
    trackId,
    exerciseType,
    prompt,
    cue,
    answer,
    pronunciation,
    translation,
    explanation,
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
      (other is GrammarCard &&
          other.id == this.id &&
          other.topicId == this.topicId &&
          other.trackId == this.trackId &&
          other.exerciseType == this.exerciseType &&
          other.prompt == this.prompt &&
          other.cue == this.cue &&
          other.answer == this.answer &&
          other.pronunciation == this.pronunciation &&
          other.translation == this.translation &&
          other.explanation == this.explanation &&
          other.isActive == this.isActive &&
          other.fsrsState == this.fsrsState &&
          other.step == this.step &&
          other.stability == this.stability &&
          other.difficulty == this.difficulty &&
          other.dueAt == this.dueAt &&
          other.lastReviewAt == this.lastReviewAt &&
          other.reviewCount == this.reviewCount);
}

class GrammarCardsCompanion extends UpdateCompanion<GrammarCard> {
  final Value<int> id;
  final Value<int> topicId;
  final Value<String> trackId;
  final Value<String> exerciseType;
  final Value<String> prompt;
  final Value<String> cue;
  final Value<String> answer;
  final Value<String?> pronunciation;
  final Value<String?> translation;
  final Value<String> explanation;
  final Value<bool> isActive;
  final Value<int> fsrsState;
  final Value<int?> step;
  final Value<double?> stability;
  final Value<double?> difficulty;
  final Value<DateTime> dueAt;
  final Value<DateTime?> lastReviewAt;
  final Value<int> reviewCount;
  const GrammarCardsCompanion({
    this.id = const Value.absent(),
    this.topicId = const Value.absent(),
    this.trackId = const Value.absent(),
    this.exerciseType = const Value.absent(),
    this.prompt = const Value.absent(),
    this.cue = const Value.absent(),
    this.answer = const Value.absent(),
    this.pronunciation = const Value.absent(),
    this.translation = const Value.absent(),
    this.explanation = const Value.absent(),
    this.isActive = const Value.absent(),
    this.fsrsState = const Value.absent(),
    this.step = const Value.absent(),
    this.stability = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.dueAt = const Value.absent(),
    this.lastReviewAt = const Value.absent(),
    this.reviewCount = const Value.absent(),
  });
  GrammarCardsCompanion.insert({
    this.id = const Value.absent(),
    required int topicId,
    required String trackId,
    this.exerciseType = const Value.absent(),
    required String prompt,
    this.cue = const Value.absent(),
    required String answer,
    this.pronunciation = const Value.absent(),
    this.translation = const Value.absent(),
    this.explanation = const Value.absent(),
    this.isActive = const Value.absent(),
    this.fsrsState = const Value.absent(),
    this.step = const Value.absent(),
    this.stability = const Value.absent(),
    this.difficulty = const Value.absent(),
    required DateTime dueAt,
    this.lastReviewAt = const Value.absent(),
    this.reviewCount = const Value.absent(),
  }) : topicId = Value(topicId),
       trackId = Value(trackId),
       prompt = Value(prompt),
       answer = Value(answer),
       dueAt = Value(dueAt);
  static Insertable<GrammarCard> custom({
    Expression<int>? id,
    Expression<int>? topicId,
    Expression<String>? trackId,
    Expression<String>? exerciseType,
    Expression<String>? prompt,
    Expression<String>? cue,
    Expression<String>? answer,
    Expression<String>? pronunciation,
    Expression<String>? translation,
    Expression<String>? explanation,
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
      if (topicId != null) 'topic_id': topicId,
      if (trackId != null) 'track_id': trackId,
      if (exerciseType != null) 'exercise_type': exerciseType,
      if (prompt != null) 'prompt': prompt,
      if (cue != null) 'cue': cue,
      if (answer != null) 'answer': answer,
      if (pronunciation != null) 'pronunciation': pronunciation,
      if (translation != null) 'translation': translation,
      if (explanation != null) 'explanation': explanation,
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

  GrammarCardsCompanion copyWith({
    Value<int>? id,
    Value<int>? topicId,
    Value<String>? trackId,
    Value<String>? exerciseType,
    Value<String>? prompt,
    Value<String>? cue,
    Value<String>? answer,
    Value<String?>? pronunciation,
    Value<String?>? translation,
    Value<String>? explanation,
    Value<bool>? isActive,
    Value<int>? fsrsState,
    Value<int?>? step,
    Value<double?>? stability,
    Value<double?>? difficulty,
    Value<DateTime>? dueAt,
    Value<DateTime?>? lastReviewAt,
    Value<int>? reviewCount,
  }) {
    return GrammarCardsCompanion(
      id: id ?? this.id,
      topicId: topicId ?? this.topicId,
      trackId: trackId ?? this.trackId,
      exerciseType: exerciseType ?? this.exerciseType,
      prompt: prompt ?? this.prompt,
      cue: cue ?? this.cue,
      answer: answer ?? this.answer,
      pronunciation: pronunciation ?? this.pronunciation,
      translation: translation ?? this.translation,
      explanation: explanation ?? this.explanation,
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
    if (topicId.present) {
      map['topic_id'] = Variable<int>(topicId.value);
    }
    if (trackId.present) {
      map['track_id'] = Variable<String>(trackId.value);
    }
    if (exerciseType.present) {
      map['exercise_type'] = Variable<String>(exerciseType.value);
    }
    if (prompt.present) {
      map['prompt'] = Variable<String>(prompt.value);
    }
    if (cue.present) {
      map['cue'] = Variable<String>(cue.value);
    }
    if (answer.present) {
      map['answer'] = Variable<String>(answer.value);
    }
    if (pronunciation.present) {
      map['pronunciation'] = Variable<String>(pronunciation.value);
    }
    if (translation.present) {
      map['translation'] = Variable<String>(translation.value);
    }
    if (explanation.present) {
      map['explanation'] = Variable<String>(explanation.value);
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
    return (StringBuffer('GrammarCardsCompanion(')
          ..write('id: $id, ')
          ..write('topicId: $topicId, ')
          ..write('trackId: $trackId, ')
          ..write('exerciseType: $exerciseType, ')
          ..write('prompt: $prompt, ')
          ..write('cue: $cue, ')
          ..write('answer: $answer, ')
          ..write('pronunciation: $pronunciation, ')
          ..write('translation: $translation, ')
          ..write('explanation: $explanation, ')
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

class $GrammarReviewLogsTable extends GrammarReviewLogs
    with TableInfo<$GrammarReviewLogsTable, GrammarReviewLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GrammarReviewLogsTable(this.attachedDatabase, [this._alias]);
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
      'REFERENCES grammar_cards (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _topicIdMeta = const VerificationMeta(
    'topicId',
  );
  @override
  late final GeneratedColumn<int> topicId = GeneratedColumn<int>(
    'topic_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES grammar_topics (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _trackIdMeta = const VerificationMeta(
    'trackId',
  );
  @override
  late final GeneratedColumn<String> trackId = GeneratedColumn<String>(
    'track_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES language_tracks (id) ON DELETE CASCADE',
    ),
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
    topicId,
    trackId,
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
  static const String $name = 'grammar_review_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<GrammarReviewLog> instance, {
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
    if (data.containsKey('topic_id')) {
      context.handle(
        _topicIdMeta,
        topicId.isAcceptableOrUnknown(data['topic_id']!, _topicIdMeta),
      );
    } else if (isInserting) {
      context.missing(_topicIdMeta);
    }
    if (data.containsKey('track_id')) {
      context.handle(
        _trackIdMeta,
        trackId.isAcceptableOrUnknown(data['track_id']!, _trackIdMeta),
      );
    } else if (isInserting) {
      context.missing(_trackIdMeta);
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
  GrammarReviewLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GrammarReviewLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      cardId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}card_id'],
      )!,
      topicId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}topic_id'],
      )!,
      trackId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}track_id'],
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
  $GrammarReviewLogsTable createAlias(String alias) {
    return $GrammarReviewLogsTable(attachedDatabase, alias);
  }
}

class GrammarReviewLog extends DataClass
    implements Insertable<GrammarReviewLog> {
  final int id;
  final int cardId;
  final int topicId;
  final String trackId;
  final int rating;
  final DateTime reviewAt;
  final int stateBefore;
  final double? stabilityAfter;
  final double? difficultyAfter;
  const GrammarReviewLog({
    required this.id,
    required this.cardId,
    required this.topicId,
    required this.trackId,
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
    map['topic_id'] = Variable<int>(topicId);
    map['track_id'] = Variable<String>(trackId);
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

  GrammarReviewLogsCompanion toCompanion(bool nullToAbsent) {
    return GrammarReviewLogsCompanion(
      id: Value(id),
      cardId: Value(cardId),
      topicId: Value(topicId),
      trackId: Value(trackId),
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

  factory GrammarReviewLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GrammarReviewLog(
      id: serializer.fromJson<int>(json['id']),
      cardId: serializer.fromJson<int>(json['cardId']),
      topicId: serializer.fromJson<int>(json['topicId']),
      trackId: serializer.fromJson<String>(json['trackId']),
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
      'topicId': serializer.toJson<int>(topicId),
      'trackId': serializer.toJson<String>(trackId),
      'rating': serializer.toJson<int>(rating),
      'reviewAt': serializer.toJson<DateTime>(reviewAt),
      'stateBefore': serializer.toJson<int>(stateBefore),
      'stabilityAfter': serializer.toJson<double?>(stabilityAfter),
      'difficultyAfter': serializer.toJson<double?>(difficultyAfter),
    };
  }

  GrammarReviewLog copyWith({
    int? id,
    int? cardId,
    int? topicId,
    String? trackId,
    int? rating,
    DateTime? reviewAt,
    int? stateBefore,
    Value<double?> stabilityAfter = const Value.absent(),
    Value<double?> difficultyAfter = const Value.absent(),
  }) => GrammarReviewLog(
    id: id ?? this.id,
    cardId: cardId ?? this.cardId,
    topicId: topicId ?? this.topicId,
    trackId: trackId ?? this.trackId,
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
  GrammarReviewLog copyWithCompanion(GrammarReviewLogsCompanion data) {
    return GrammarReviewLog(
      id: data.id.present ? data.id.value : this.id,
      cardId: data.cardId.present ? data.cardId.value : this.cardId,
      topicId: data.topicId.present ? data.topicId.value : this.topicId,
      trackId: data.trackId.present ? data.trackId.value : this.trackId,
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
    return (StringBuffer('GrammarReviewLog(')
          ..write('id: $id, ')
          ..write('cardId: $cardId, ')
          ..write('topicId: $topicId, ')
          ..write('trackId: $trackId, ')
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
    topicId,
    trackId,
    rating,
    reviewAt,
    stateBefore,
    stabilityAfter,
    difficultyAfter,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GrammarReviewLog &&
          other.id == this.id &&
          other.cardId == this.cardId &&
          other.topicId == this.topicId &&
          other.trackId == this.trackId &&
          other.rating == this.rating &&
          other.reviewAt == this.reviewAt &&
          other.stateBefore == this.stateBefore &&
          other.stabilityAfter == this.stabilityAfter &&
          other.difficultyAfter == this.difficultyAfter);
}

class GrammarReviewLogsCompanion extends UpdateCompanion<GrammarReviewLog> {
  final Value<int> id;
  final Value<int> cardId;
  final Value<int> topicId;
  final Value<String> trackId;
  final Value<int> rating;
  final Value<DateTime> reviewAt;
  final Value<int> stateBefore;
  final Value<double?> stabilityAfter;
  final Value<double?> difficultyAfter;
  const GrammarReviewLogsCompanion({
    this.id = const Value.absent(),
    this.cardId = const Value.absent(),
    this.topicId = const Value.absent(),
    this.trackId = const Value.absent(),
    this.rating = const Value.absent(),
    this.reviewAt = const Value.absent(),
    this.stateBefore = const Value.absent(),
    this.stabilityAfter = const Value.absent(),
    this.difficultyAfter = const Value.absent(),
  });
  GrammarReviewLogsCompanion.insert({
    this.id = const Value.absent(),
    required int cardId,
    required int topicId,
    required String trackId,
    required int rating,
    required DateTime reviewAt,
    required int stateBefore,
    this.stabilityAfter = const Value.absent(),
    this.difficultyAfter = const Value.absent(),
  }) : cardId = Value(cardId),
       topicId = Value(topicId),
       trackId = Value(trackId),
       rating = Value(rating),
       reviewAt = Value(reviewAt),
       stateBefore = Value(stateBefore);
  static Insertable<GrammarReviewLog> custom({
    Expression<int>? id,
    Expression<int>? cardId,
    Expression<int>? topicId,
    Expression<String>? trackId,
    Expression<int>? rating,
    Expression<DateTime>? reviewAt,
    Expression<int>? stateBefore,
    Expression<double>? stabilityAfter,
    Expression<double>? difficultyAfter,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cardId != null) 'card_id': cardId,
      if (topicId != null) 'topic_id': topicId,
      if (trackId != null) 'track_id': trackId,
      if (rating != null) 'rating': rating,
      if (reviewAt != null) 'review_at': reviewAt,
      if (stateBefore != null) 'state_before': stateBefore,
      if (stabilityAfter != null) 'stability_after': stabilityAfter,
      if (difficultyAfter != null) 'difficulty_after': difficultyAfter,
    });
  }

  GrammarReviewLogsCompanion copyWith({
    Value<int>? id,
    Value<int>? cardId,
    Value<int>? topicId,
    Value<String>? trackId,
    Value<int>? rating,
    Value<DateTime>? reviewAt,
    Value<int>? stateBefore,
    Value<double?>? stabilityAfter,
    Value<double?>? difficultyAfter,
  }) {
    return GrammarReviewLogsCompanion(
      id: id ?? this.id,
      cardId: cardId ?? this.cardId,
      topicId: topicId ?? this.topicId,
      trackId: trackId ?? this.trackId,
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
    if (topicId.present) {
      map['topic_id'] = Variable<int>(topicId.value);
    }
    if (trackId.present) {
      map['track_id'] = Variable<String>(trackId.value);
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
    return (StringBuffer('GrammarReviewLogsCompanion(')
          ..write('id: $id, ')
          ..write('cardId: $cardId, ')
          ..write('topicId: $topicId, ')
          ..write('trackId: $trackId, ')
          ..write('rating: $rating, ')
          ..write('reviewAt: $reviewAt, ')
          ..write('stateBefore: $stateBefore, ')
          ..write('stabilityAfter: $stabilityAfter, ')
          ..write('difficultyAfter: $difficultyAfter')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $LanguageTracksTable languageTracks = $LanguageTracksTable(this);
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
  late final $GrammarTopicsTable grammarTopics = $GrammarTopicsTable(this);
  late final $GrammarExamplesTable grammarExamples = $GrammarExamplesTable(
    this,
  );
  late final $GrammarCardsTable grammarCards = $GrammarCardsTable(this);
  late final $GrammarReviewLogsTable grammarReviewLogs =
      $GrammarReviewLogsTable(this);
  late final TracksDao tracksDao = TracksDao(this as AppDatabase);
  late final LexicalDao lexicalDao = LexicalDao(this as AppDatabase);
  late final FsrsDao fsrsDao = FsrsDao(this as AppDatabase);
  late final GrammarDao grammarDao = GrammarDao(this as AppDatabase);
  late final InboxDao inboxDao = InboxDao(this as AppDatabase);
  late final SettingsDao settingsDao = SettingsDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    languageTracks,
    lexicalEntries,
    entryExamples,
    sessions,
    stateTransitions,
    fsrsCards,
    fsrsReviewLogs,
    inboxItems,
    appSettings,
    grammarTopics,
    grammarExamples,
    grammarCards,
    grammarReviewLogs,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'language_tracks',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('lexical_entries', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'lexical_entries',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('entry_examples', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'language_tracks',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('sessions', kind: UpdateKind.delete)],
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
        'language_tracks',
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
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'language_tracks',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('fsrs_review_logs', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'language_tracks',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('inbox_items', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'language_tracks',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('grammar_topics', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'grammar_topics',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('grammar_examples', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'grammar_topics',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('grammar_cards', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'language_tracks',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('grammar_cards', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'grammar_cards',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('grammar_review_logs', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'grammar_topics',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('grammar_review_logs', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'language_tracks',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('grammar_review_logs', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$LanguageTracksTableCreateCompanionBuilder =
    LanguageTracksCompanion Function({
      required String id,
      required String targetLangCode,
      required String targetLangName,
      required String nativeLangCode,
      required String nativeLangName,
      required String scenario,
      required String currentLevel,
      required String targetLevel,
      Value<bool> trackInterference,
      Value<String?> interferenceLangCode,
      Value<String?> interferenceLangName,
      Value<bool> usesNonLatinScript,
      Value<String> personalContext,
      Value<String> focusTopicsJson,
      Value<String?> customSystemPrompt,
      Value<String> colorMapJson,
      Value<int> sortOrder,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$LanguageTracksTableUpdateCompanionBuilder =
    LanguageTracksCompanion Function({
      Value<String> id,
      Value<String> targetLangCode,
      Value<String> targetLangName,
      Value<String> nativeLangCode,
      Value<String> nativeLangName,
      Value<String> scenario,
      Value<String> currentLevel,
      Value<String> targetLevel,
      Value<bool> trackInterference,
      Value<String?> interferenceLangCode,
      Value<String?> interferenceLangName,
      Value<bool> usesNonLatinScript,
      Value<String> personalContext,
      Value<String> focusTopicsJson,
      Value<String?> customSystemPrompt,
      Value<String> colorMapJson,
      Value<int> sortOrder,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$LanguageTracksTableReferences
    extends BaseReferences<_$AppDatabase, $LanguageTracksTable, LanguageTrack> {
  $$LanguageTracksTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$LexicalEntriesTable, List<LexicalEntry>>
  _lexicalEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.lexicalEntries,
    aliasName: 'language_tracks__id__lexical_entries__track_id',
  );

  $$LexicalEntriesTableProcessedTableManager get lexicalEntriesRefs {
    final manager = $$LexicalEntriesTableTableManager(
      $_db,
      $_db.lexicalEntries,
    ).filter((f) => f.trackId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_lexicalEntriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SessionsTable, List<Session>> _sessionsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.sessions,
    aliasName: 'language_tracks__id__sessions__track_id',
  );

  $$SessionsTableProcessedTableManager get sessionsRefs {
    final manager = $$SessionsTableTableManager(
      $_db,
      $_db.sessions,
    ).filter((f) => f.trackId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_sessionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$FsrsCardsTable, List<FsrsCard>>
  _fsrsCardsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.fsrsCards,
    aliasName: 'language_tracks__id__fsrs_cards__track_id',
  );

  $$FsrsCardsTableProcessedTableManager get fsrsCardsRefs {
    final manager = $$FsrsCardsTableTableManager(
      $_db,
      $_db.fsrsCards,
    ).filter((f) => f.trackId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_fsrsCardsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$FsrsReviewLogsTable, List<FsrsReviewLog>>
  _fsrsReviewLogsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.fsrsReviewLogs,
    aliasName: 'language_tracks__id__fsrs_review_logs__track_id',
  );

  $$FsrsReviewLogsTableProcessedTableManager get fsrsReviewLogsRefs {
    final manager = $$FsrsReviewLogsTableTableManager(
      $_db,
      $_db.fsrsReviewLogs,
    ).filter((f) => f.trackId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_fsrsReviewLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$InboxItemsTable, List<InboxItem>>
  _inboxItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.inboxItems,
    aliasName: 'language_tracks__id__inbox_items__track_id',
  );

  $$InboxItemsTableProcessedTableManager get inboxItemsRefs {
    final manager = $$InboxItemsTableTableManager(
      $_db,
      $_db.inboxItems,
    ).filter((f) => f.trackId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_inboxItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$GrammarTopicsTable, List<GrammarTopic>>
  _grammarTopicsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.grammarTopics,
    aliasName: 'language_tracks__id__grammar_topics__track_id',
  );

  $$GrammarTopicsTableProcessedTableManager get grammarTopicsRefs {
    final manager = $$GrammarTopicsTableTableManager(
      $_db,
      $_db.grammarTopics,
    ).filter((f) => f.trackId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_grammarTopicsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$GrammarCardsTable, List<GrammarCard>>
  _grammarCardsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.grammarCards,
    aliasName: 'language_tracks__id__grammar_cards__track_id',
  );

  $$GrammarCardsTableProcessedTableManager get grammarCardsRefs {
    final manager = $$GrammarCardsTableTableManager(
      $_db,
      $_db.grammarCards,
    ).filter((f) => f.trackId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_grammarCardsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$GrammarReviewLogsTable, List<GrammarReviewLog>>
  _grammarReviewLogsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.grammarReviewLogs,
        aliasName: 'language_tracks__id__grammar_review_logs__track_id',
      );

  $$GrammarReviewLogsTableProcessedTableManager get grammarReviewLogsRefs {
    final manager = $$GrammarReviewLogsTableTableManager(
      $_db,
      $_db.grammarReviewLogs,
    ).filter((f) => f.trackId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _grammarReviewLogsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$LanguageTracksTableFilterComposer
    extends Composer<_$AppDatabase, $LanguageTracksTable> {
  $$LanguageTracksTableFilterComposer({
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

  ColumnFilters<String> get targetLangCode => $composableBuilder(
    column: $table.targetLangCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetLangName => $composableBuilder(
    column: $table.targetLangName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nativeLangCode => $composableBuilder(
    column: $table.nativeLangCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nativeLangName => $composableBuilder(
    column: $table.nativeLangName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scenario => $composableBuilder(
    column: $table.scenario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currentLevel => $composableBuilder(
    column: $table.currentLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetLevel => $composableBuilder(
    column: $table.targetLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get trackInterference => $composableBuilder(
    column: $table.trackInterference,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get interferenceLangCode => $composableBuilder(
    column: $table.interferenceLangCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get interferenceLangName => $composableBuilder(
    column: $table.interferenceLangName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get usesNonLatinScript => $composableBuilder(
    column: $table.usesNonLatinScript,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get personalContext => $composableBuilder(
    column: $table.personalContext,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get focusTopicsJson => $composableBuilder(
    column: $table.focusTopicsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customSystemPrompt => $composableBuilder(
    column: $table.customSystemPrompt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get colorMapJson => $composableBuilder(
    column: $table.colorMapJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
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

  Expression<bool> lexicalEntriesRefs(
    Expression<bool> Function($$LexicalEntriesTableFilterComposer f) f,
  ) {
    final $$LexicalEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lexicalEntries,
      getReferencedColumn: (t) => t.trackId,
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
    return f(composer);
  }

  Expression<bool> sessionsRefs(
    Expression<bool> Function($$SessionsTableFilterComposer f) f,
  ) {
    final $$SessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.trackId,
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
    return f(composer);
  }

  Expression<bool> fsrsCardsRefs(
    Expression<bool> Function($$FsrsCardsTableFilterComposer f) f,
  ) {
    final $$FsrsCardsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.fsrsCards,
      getReferencedColumn: (t) => t.trackId,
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
      getReferencedColumn: (t) => t.trackId,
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

  Expression<bool> inboxItemsRefs(
    Expression<bool> Function($$InboxItemsTableFilterComposer f) f,
  ) {
    final $$InboxItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.inboxItems,
      getReferencedColumn: (t) => t.trackId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InboxItemsTableFilterComposer(
            $db: $db,
            $table: $db.inboxItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> grammarTopicsRefs(
    Expression<bool> Function($$GrammarTopicsTableFilterComposer f) f,
  ) {
    final $$GrammarTopicsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.grammarTopics,
      getReferencedColumn: (t) => t.trackId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GrammarTopicsTableFilterComposer(
            $db: $db,
            $table: $db.grammarTopics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> grammarCardsRefs(
    Expression<bool> Function($$GrammarCardsTableFilterComposer f) f,
  ) {
    final $$GrammarCardsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.grammarCards,
      getReferencedColumn: (t) => t.trackId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GrammarCardsTableFilterComposer(
            $db: $db,
            $table: $db.grammarCards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> grammarReviewLogsRefs(
    Expression<bool> Function($$GrammarReviewLogsTableFilterComposer f) f,
  ) {
    final $$GrammarReviewLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.grammarReviewLogs,
      getReferencedColumn: (t) => t.trackId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GrammarReviewLogsTableFilterComposer(
            $db: $db,
            $table: $db.grammarReviewLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LanguageTracksTableOrderingComposer
    extends Composer<_$AppDatabase, $LanguageTracksTable> {
  $$LanguageTracksTableOrderingComposer({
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

  ColumnOrderings<String> get targetLangCode => $composableBuilder(
    column: $table.targetLangCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetLangName => $composableBuilder(
    column: $table.targetLangName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nativeLangCode => $composableBuilder(
    column: $table.nativeLangCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nativeLangName => $composableBuilder(
    column: $table.nativeLangName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scenario => $composableBuilder(
    column: $table.scenario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currentLevel => $composableBuilder(
    column: $table.currentLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetLevel => $composableBuilder(
    column: $table.targetLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get trackInterference => $composableBuilder(
    column: $table.trackInterference,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get interferenceLangCode => $composableBuilder(
    column: $table.interferenceLangCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get interferenceLangName => $composableBuilder(
    column: $table.interferenceLangName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get usesNonLatinScript => $composableBuilder(
    column: $table.usesNonLatinScript,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get personalContext => $composableBuilder(
    column: $table.personalContext,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get focusTopicsJson => $composableBuilder(
    column: $table.focusTopicsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customSystemPrompt => $composableBuilder(
    column: $table.customSystemPrompt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get colorMapJson => $composableBuilder(
    column: $table.colorMapJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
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

class $$LanguageTracksTableAnnotationComposer
    extends Composer<_$AppDatabase, $LanguageTracksTable> {
  $$LanguageTracksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get targetLangCode => $composableBuilder(
    column: $table.targetLangCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get targetLangName => $composableBuilder(
    column: $table.targetLangName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nativeLangCode => $composableBuilder(
    column: $table.nativeLangCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nativeLangName => $composableBuilder(
    column: $table.nativeLangName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scenario =>
      $composableBuilder(column: $table.scenario, builder: (column) => column);

  GeneratedColumn<String> get currentLevel => $composableBuilder(
    column: $table.currentLevel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get targetLevel => $composableBuilder(
    column: $table.targetLevel,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get trackInterference => $composableBuilder(
    column: $table.trackInterference,
    builder: (column) => column,
  );

  GeneratedColumn<String> get interferenceLangCode => $composableBuilder(
    column: $table.interferenceLangCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get interferenceLangName => $composableBuilder(
    column: $table.interferenceLangName,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get usesNonLatinScript => $composableBuilder(
    column: $table.usesNonLatinScript,
    builder: (column) => column,
  );

  GeneratedColumn<String> get personalContext => $composableBuilder(
    column: $table.personalContext,
    builder: (column) => column,
  );

  GeneratedColumn<String> get focusTopicsJson => $composableBuilder(
    column: $table.focusTopicsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customSystemPrompt => $composableBuilder(
    column: $table.customSystemPrompt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get colorMapJson => $composableBuilder(
    column: $table.colorMapJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> lexicalEntriesRefs<T extends Object>(
    Expression<T> Function($$LexicalEntriesTableAnnotationComposer a) f,
  ) {
    final $$LexicalEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lexicalEntries,
      getReferencedColumn: (t) => t.trackId,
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
    return f(composer);
  }

  Expression<T> sessionsRefs<T extends Object>(
    Expression<T> Function($$SessionsTableAnnotationComposer a) f,
  ) {
    final $$SessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.trackId,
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
    return f(composer);
  }

  Expression<T> fsrsCardsRefs<T extends Object>(
    Expression<T> Function($$FsrsCardsTableAnnotationComposer a) f,
  ) {
    final $$FsrsCardsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.fsrsCards,
      getReferencedColumn: (t) => t.trackId,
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
      getReferencedColumn: (t) => t.trackId,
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

  Expression<T> inboxItemsRefs<T extends Object>(
    Expression<T> Function($$InboxItemsTableAnnotationComposer a) f,
  ) {
    final $$InboxItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.inboxItems,
      getReferencedColumn: (t) => t.trackId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InboxItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.inboxItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> grammarTopicsRefs<T extends Object>(
    Expression<T> Function($$GrammarTopicsTableAnnotationComposer a) f,
  ) {
    final $$GrammarTopicsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.grammarTopics,
      getReferencedColumn: (t) => t.trackId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GrammarTopicsTableAnnotationComposer(
            $db: $db,
            $table: $db.grammarTopics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> grammarCardsRefs<T extends Object>(
    Expression<T> Function($$GrammarCardsTableAnnotationComposer a) f,
  ) {
    final $$GrammarCardsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.grammarCards,
      getReferencedColumn: (t) => t.trackId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GrammarCardsTableAnnotationComposer(
            $db: $db,
            $table: $db.grammarCards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> grammarReviewLogsRefs<T extends Object>(
    Expression<T> Function($$GrammarReviewLogsTableAnnotationComposer a) f,
  ) {
    final $$GrammarReviewLogsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.grammarReviewLogs,
          getReferencedColumn: (t) => t.trackId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$GrammarReviewLogsTableAnnotationComposer(
                $db: $db,
                $table: $db.grammarReviewLogs,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$LanguageTracksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LanguageTracksTable,
          LanguageTrack,
          $$LanguageTracksTableFilterComposer,
          $$LanguageTracksTableOrderingComposer,
          $$LanguageTracksTableAnnotationComposer,
          $$LanguageTracksTableCreateCompanionBuilder,
          $$LanguageTracksTableUpdateCompanionBuilder,
          (LanguageTrack, $$LanguageTracksTableReferences),
          LanguageTrack,
          PrefetchHooks Function({
            bool lexicalEntriesRefs,
            bool sessionsRefs,
            bool fsrsCardsRefs,
            bool fsrsReviewLogsRefs,
            bool inboxItemsRefs,
            bool grammarTopicsRefs,
            bool grammarCardsRefs,
            bool grammarReviewLogsRefs,
          })
        > {
  $$LanguageTracksTableTableManager(
    _$AppDatabase db,
    $LanguageTracksTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LanguageTracksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LanguageTracksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LanguageTracksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> targetLangCode = const Value.absent(),
                Value<String> targetLangName = const Value.absent(),
                Value<String> nativeLangCode = const Value.absent(),
                Value<String> nativeLangName = const Value.absent(),
                Value<String> scenario = const Value.absent(),
                Value<String> currentLevel = const Value.absent(),
                Value<String> targetLevel = const Value.absent(),
                Value<bool> trackInterference = const Value.absent(),
                Value<String?> interferenceLangCode = const Value.absent(),
                Value<String?> interferenceLangName = const Value.absent(),
                Value<bool> usesNonLatinScript = const Value.absent(),
                Value<String> personalContext = const Value.absent(),
                Value<String> focusTopicsJson = const Value.absent(),
                Value<String?> customSystemPrompt = const Value.absent(),
                Value<String> colorMapJson = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LanguageTracksCompanion(
                id: id,
                targetLangCode: targetLangCode,
                targetLangName: targetLangName,
                nativeLangCode: nativeLangCode,
                nativeLangName: nativeLangName,
                scenario: scenario,
                currentLevel: currentLevel,
                targetLevel: targetLevel,
                trackInterference: trackInterference,
                interferenceLangCode: interferenceLangCode,
                interferenceLangName: interferenceLangName,
                usesNonLatinScript: usesNonLatinScript,
                personalContext: personalContext,
                focusTopicsJson: focusTopicsJson,
                customSystemPrompt: customSystemPrompt,
                colorMapJson: colorMapJson,
                sortOrder: sortOrder,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String targetLangCode,
                required String targetLangName,
                required String nativeLangCode,
                required String nativeLangName,
                required String scenario,
                required String currentLevel,
                required String targetLevel,
                Value<bool> trackInterference = const Value.absent(),
                Value<String?> interferenceLangCode = const Value.absent(),
                Value<String?> interferenceLangName = const Value.absent(),
                Value<bool> usesNonLatinScript = const Value.absent(),
                Value<String> personalContext = const Value.absent(),
                Value<String> focusTopicsJson = const Value.absent(),
                Value<String?> customSystemPrompt = const Value.absent(),
                Value<String> colorMapJson = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => LanguageTracksCompanion.insert(
                id: id,
                targetLangCode: targetLangCode,
                targetLangName: targetLangName,
                nativeLangCode: nativeLangCode,
                nativeLangName: nativeLangName,
                scenario: scenario,
                currentLevel: currentLevel,
                targetLevel: targetLevel,
                trackInterference: trackInterference,
                interferenceLangCode: interferenceLangCode,
                interferenceLangName: interferenceLangName,
                usesNonLatinScript: usesNonLatinScript,
                personalContext: personalContext,
                focusTopicsJson: focusTopicsJson,
                customSystemPrompt: customSystemPrompt,
                colorMapJson: colorMapJson,
                sortOrder: sortOrder,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LanguageTracksTable, LanguageTrack>(table),
                  $$LanguageTracksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                lexicalEntriesRefs = false,
                sessionsRefs = false,
                fsrsCardsRefs = false,
                fsrsReviewLogsRefs = false,
                inboxItemsRefs = false,
                grammarTopicsRefs = false,
                grammarCardsRefs = false,
                grammarReviewLogsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (lexicalEntriesRefs) db.lexicalEntries,
                    if (sessionsRefs) db.sessions,
                    if (fsrsCardsRefs) db.fsrsCards,
                    if (fsrsReviewLogsRefs) db.fsrsReviewLogs,
                    if (inboxItemsRefs) db.inboxItems,
                    if (grammarTopicsRefs) db.grammarTopics,
                    if (grammarCardsRefs) db.grammarCards,
                    if (grammarReviewLogsRefs) db.grammarReviewLogs,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (lexicalEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          LanguageTrack,
                          $LanguageTracksTable,
                          LexicalEntry,
                          $LexicalEntriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$LanguageTracksTableReferences
                              ._lexicalEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LanguageTracksTableReferences(
                                db,
                                table,
                                p0,
                              ).lexicalEntriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'track_id',
                          typedResults: items,
                        ),
                      if (sessionsRefs)
                        await $_getPrefetchedDataByColumns<
                          LanguageTrack,
                          $LanguageTracksTable,
                          Session,
                          $SessionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$LanguageTracksTableReferences
                              ._sessionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LanguageTracksTableReferences(
                                db,
                                table,
                                p0,
                              ).sessionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'track_id',
                          typedResults: items,
                        ),
                      if (fsrsCardsRefs)
                        await $_getPrefetchedDataByColumns<
                          LanguageTrack,
                          $LanguageTracksTable,
                          FsrsCard,
                          $FsrsCardsTable
                        >(
                          currentTable: table,
                          referencedTable: $$LanguageTracksTableReferences
                              ._fsrsCardsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LanguageTracksTableReferences(
                                db,
                                table,
                                p0,
                              ).fsrsCardsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'track_id',
                          typedResults: items,
                        ),
                      if (fsrsReviewLogsRefs)
                        await $_getPrefetchedDataByColumns<
                          LanguageTrack,
                          $LanguageTracksTable,
                          FsrsReviewLog,
                          $FsrsReviewLogsTable
                        >(
                          currentTable: table,
                          referencedTable: $$LanguageTracksTableReferences
                              ._fsrsReviewLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LanguageTracksTableReferences(
                                db,
                                table,
                                p0,
                              ).fsrsReviewLogsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'track_id',
                          typedResults: items,
                        ),
                      if (inboxItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          LanguageTrack,
                          $LanguageTracksTable,
                          InboxItem,
                          $InboxItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$LanguageTracksTableReferences
                              ._inboxItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LanguageTracksTableReferences(
                                db,
                                table,
                                p0,
                              ).inboxItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'track_id',
                          typedResults: items,
                        ),
                      if (grammarTopicsRefs)
                        await $_getPrefetchedDataByColumns<
                          LanguageTrack,
                          $LanguageTracksTable,
                          GrammarTopic,
                          $GrammarTopicsTable
                        >(
                          currentTable: table,
                          referencedTable: $$LanguageTracksTableReferences
                              ._grammarTopicsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LanguageTracksTableReferences(
                                db,
                                table,
                                p0,
                              ).grammarTopicsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'track_id',
                          typedResults: items,
                        ),
                      if (grammarCardsRefs)
                        await $_getPrefetchedDataByColumns<
                          LanguageTrack,
                          $LanguageTracksTable,
                          GrammarCard,
                          $GrammarCardsTable
                        >(
                          currentTable: table,
                          referencedTable: $$LanguageTracksTableReferences
                              ._grammarCardsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LanguageTracksTableReferences(
                                db,
                                table,
                                p0,
                              ).grammarCardsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'track_id',
                          typedResults: items,
                        ),
                      if (grammarReviewLogsRefs)
                        await $_getPrefetchedDataByColumns<
                          LanguageTrack,
                          $LanguageTracksTable,
                          GrammarReviewLog,
                          $GrammarReviewLogsTable
                        >(
                          currentTable: table,
                          referencedTable: $$LanguageTracksTableReferences
                              ._grammarReviewLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LanguageTracksTableReferences(
                                db,
                                table,
                                p0,
                              ).grammarReviewLogsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'track_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$LanguageTracksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LanguageTracksTable,
      LanguageTrack,
      $$LanguageTracksTableFilterComposer,
      $$LanguageTracksTableOrderingComposer,
      $$LanguageTracksTableAnnotationComposer,
      $$LanguageTracksTableCreateCompanionBuilder,
      $$LanguageTracksTableUpdateCompanionBuilder,
      (LanguageTrack, $$LanguageTracksTableReferences),
      LanguageTrack,
      PrefetchHooks Function({
        bool lexicalEntriesRefs,
        bool sessionsRefs,
        bool fsrsCardsRefs,
        bool fsrsReviewLogsRefs,
        bool inboxItemsRefs,
        bool grammarTopicsRefs,
        bool grammarCardsRefs,
        bool grammarReviewLogsRefs,
      })
    >;
typedef $$LexicalEntriesTableCreateCompanionBuilder =
    LexicalEntriesCompanion Function({
      Value<int> id,
      required String trackId,
      required String canonical,
      required String displayChunk,
      Value<String?> translation,
      Value<String?> pronunciation,
      required String category,
      Value<String> register,
      Value<String> state,
      Value<bool> isInterference,
      Value<String?> basePhrasing,
      Value<String?> interferenceType,
      Value<String?> sourceTransfer,
      Value<String?> userSaid,
      Value<String?> naturalTarget,
      Value<String> note,
      required DateTime createdAt,
      required DateTime updatedAt,
      required DateTime stateChangedAt,
      Value<DateTime?> lastRelapseAt,
    });
typedef $$LexicalEntriesTableUpdateCompanionBuilder =
    LexicalEntriesCompanion Function({
      Value<int> id,
      Value<String> trackId,
      Value<String> canonical,
      Value<String> displayChunk,
      Value<String?> translation,
      Value<String?> pronunciation,
      Value<String> category,
      Value<String> register,
      Value<String> state,
      Value<bool> isInterference,
      Value<String?> basePhrasing,
      Value<String?> interferenceType,
      Value<String?> sourceTransfer,
      Value<String?> userSaid,
      Value<String?> naturalTarget,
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

  static $LanguageTracksTable _trackIdTable(_$AppDatabase db) => db
      .languageTracks
      .createAlias('lexical_entries__track_id__language_tracks__id');

  $$LanguageTracksTableProcessedTableManager get trackId {
    final $_column = $_itemColumn<String>('track_id')!;

    final manager = $$LanguageTracksTableTableManager(
      $_db,
      $_db.languageTracks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_trackIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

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

  ColumnFilters<String> get canonical => $composableBuilder(
    column: $table.canonical,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayChunk => $composableBuilder(
    column: $table.displayChunk,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pronunciation => $composableBuilder(
    column: $table.pronunciation,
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

  ColumnFilters<String> get basePhrasing => $composableBuilder(
    column: $table.basePhrasing,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get interferenceType => $composableBuilder(
    column: $table.interferenceType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceTransfer => $composableBuilder(
    column: $table.sourceTransfer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userSaid => $composableBuilder(
    column: $table.userSaid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get naturalTarget => $composableBuilder(
    column: $table.naturalTarget,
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

  $$LanguageTracksTableFilterComposer get trackId {
    final $$LanguageTracksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trackId,
      referencedTable: $db.languageTracks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LanguageTracksTableFilterComposer(
            $db: $db,
            $table: $db.languageTracks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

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

  ColumnOrderings<String> get canonical => $composableBuilder(
    column: $table.canonical,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayChunk => $composableBuilder(
    column: $table.displayChunk,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pronunciation => $composableBuilder(
    column: $table.pronunciation,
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

  ColumnOrderings<String> get basePhrasing => $composableBuilder(
    column: $table.basePhrasing,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get interferenceType => $composableBuilder(
    column: $table.interferenceType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceTransfer => $composableBuilder(
    column: $table.sourceTransfer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userSaid => $composableBuilder(
    column: $table.userSaid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get naturalTarget => $composableBuilder(
    column: $table.naturalTarget,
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

  $$LanguageTracksTableOrderingComposer get trackId {
    final $$LanguageTracksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trackId,
      referencedTable: $db.languageTracks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LanguageTracksTableOrderingComposer(
            $db: $db,
            $table: $db.languageTracks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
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

  GeneratedColumn<String> get canonical =>
      $composableBuilder(column: $table.canonical, builder: (column) => column);

  GeneratedColumn<String> get displayChunk => $composableBuilder(
    column: $table.displayChunk,
    builder: (column) => column,
  );

  GeneratedColumn<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pronunciation => $composableBuilder(
    column: $table.pronunciation,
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

  GeneratedColumn<String> get basePhrasing => $composableBuilder(
    column: $table.basePhrasing,
    builder: (column) => column,
  );

  GeneratedColumn<String> get interferenceType => $composableBuilder(
    column: $table.interferenceType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceTransfer => $composableBuilder(
    column: $table.sourceTransfer,
    builder: (column) => column,
  );

  GeneratedColumn<String> get userSaid =>
      $composableBuilder(column: $table.userSaid, builder: (column) => column);

  GeneratedColumn<String> get naturalTarget => $composableBuilder(
    column: $table.naturalTarget,
    builder: (column) => column,
  );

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

  $$LanguageTracksTableAnnotationComposer get trackId {
    final $$LanguageTracksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trackId,
      referencedTable: $db.languageTracks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LanguageTracksTableAnnotationComposer(
            $db: $db,
            $table: $db.languageTracks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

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
            bool trackId,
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
                Value<String> trackId = const Value.absent(),
                Value<String> canonical = const Value.absent(),
                Value<String> displayChunk = const Value.absent(),
                Value<String?> translation = const Value.absent(),
                Value<String?> pronunciation = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> register = const Value.absent(),
                Value<String> state = const Value.absent(),
                Value<bool> isInterference = const Value.absent(),
                Value<String?> basePhrasing = const Value.absent(),
                Value<String?> interferenceType = const Value.absent(),
                Value<String?> sourceTransfer = const Value.absent(),
                Value<String?> userSaid = const Value.absent(),
                Value<String?> naturalTarget = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime> stateChangedAt = const Value.absent(),
                Value<DateTime?> lastRelapseAt = const Value.absent(),
              }) => LexicalEntriesCompanion(
                id: id,
                trackId: trackId,
                canonical: canonical,
                displayChunk: displayChunk,
                translation: translation,
                pronunciation: pronunciation,
                category: category,
                register: register,
                state: state,
                isInterference: isInterference,
                basePhrasing: basePhrasing,
                interferenceType: interferenceType,
                sourceTransfer: sourceTransfer,
                userSaid: userSaid,
                naturalTarget: naturalTarget,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                stateChangedAt: stateChangedAt,
                lastRelapseAt: lastRelapseAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String trackId,
                required String canonical,
                required String displayChunk,
                Value<String?> translation = const Value.absent(),
                Value<String?> pronunciation = const Value.absent(),
                required String category,
                Value<String> register = const Value.absent(),
                Value<String> state = const Value.absent(),
                Value<bool> isInterference = const Value.absent(),
                Value<String?> basePhrasing = const Value.absent(),
                Value<String?> interferenceType = const Value.absent(),
                Value<String?> sourceTransfer = const Value.absent(),
                Value<String?> userSaid = const Value.absent(),
                Value<String?> naturalTarget = const Value.absent(),
                Value<String> note = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                required DateTime stateChangedAt,
                Value<DateTime?> lastRelapseAt = const Value.absent(),
              }) => LexicalEntriesCompanion.insert(
                id: id,
                trackId: trackId,
                canonical: canonical,
                displayChunk: displayChunk,
                translation: translation,
                pronunciation: pronunciation,
                category: category,
                register: register,
                state: state,
                isInterference: isInterference,
                basePhrasing: basePhrasing,
                interferenceType: interferenceType,
                sourceTransfer: sourceTransfer,
                userSaid: userSaid,
                naturalTarget: naturalTarget,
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
                trackId = false,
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
                        if (trackId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.trackId,
                                    referencedTable:
                                        $$LexicalEntriesTableReferences
                                            ._trackIdTable(db),
                                    referencedColumn:
                                        $$LexicalEntriesTableReferences
                                            ._trackIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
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
        bool trackId,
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
      Value<String?> sourceLabel,
      required DateTime createdAt,
    });
typedef $$EntryExamplesTableUpdateCompanionBuilder =
    EntryExamplesCompanion Function({
      Value<int> id,
      Value<int> entryId,
      Value<String> kind,
      Value<String> sentence,
      Value<String> normalizedHash,
      Value<String?> sourceLabel,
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

  ColumnFilters<String> get sourceLabel => $composableBuilder(
    column: $table.sourceLabel,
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

  ColumnOrderings<String> get sourceLabel => $composableBuilder(
    column: $table.sourceLabel,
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

  GeneratedColumn<String> get sourceLabel => $composableBuilder(
    column: $table.sourceLabel,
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
                Value<String?> sourceLabel = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => EntryExamplesCompanion(
                id: id,
                entryId: entryId,
                kind: kind,
                sentence: sentence,
                normalizedHash: normalizedHash,
                sourceLabel: sourceLabel,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int entryId,
                required String kind,
                required String sentence,
                required String normalizedHash,
                Value<String?> sourceLabel = const Value.absent(),
                required DateTime createdAt,
              }) => EntryExamplesCompanion.insert(
                id: id,
                entryId: entryId,
                kind: kind,
                sentence: sentence,
                normalizedHash: normalizedHash,
                sourceLabel: sourceLabel,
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
      required String trackId,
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
      Value<String> trackId,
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

  static $LanguageTracksTable _trackIdTable(_$AppDatabase db) =>
      db.languageTracks.createAlias('sessions__track_id__language_tracks__id');

  $$LanguageTracksTableProcessedTableManager get trackId {
    final $_column = $_itemColumn<String>('track_id')!;

    final manager = $$LanguageTracksTableTableManager(
      $_db,
      $_db.languageTracks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_trackIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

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

  $$LanguageTracksTableFilterComposer get trackId {
    final $$LanguageTracksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trackId,
      referencedTable: $db.languageTracks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LanguageTracksTableFilterComposer(
            $db: $db,
            $table: $db.languageTracks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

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

  $$LanguageTracksTableOrderingComposer get trackId {
    final $$LanguageTracksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trackId,
      referencedTable: $db.languageTracks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LanguageTracksTableOrderingComposer(
            $db: $db,
            $table: $db.languageTracks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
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

  $$LanguageTracksTableAnnotationComposer get trackId {
    final $$LanguageTracksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trackId,
      referencedTable: $db.languageTracks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LanguageTracksTableAnnotationComposer(
            $db: $db,
            $table: $db.languageTracks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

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
          PrefetchHooks Function({bool trackId, bool stateTransitionsRefs})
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
                Value<String> trackId = const Value.absent(),
                Value<String> summary = const Value.absent(),
                Value<DateTime> importedAt = const Value.absent(),
                Value<int> promotionsCount = const Value.absent(),
                Value<int> newItemsCount = const Value.absent(),
                Value<int> interferencesCount = const Value.absent(),
                Value<int> processedInboxCount = const Value.absent(),
              }) => SessionsCompanion(
                id: id,
                trackId: trackId,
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
                required String trackId,
                required String summary,
                required DateTime importedAt,
                Value<int> promotionsCount = const Value.absent(),
                Value<int> newItemsCount = const Value.absent(),
                Value<int> interferencesCount = const Value.absent(),
                Value<int> processedInboxCount = const Value.absent(),
              }) => SessionsCompanion.insert(
                id: id,
                trackId: trackId,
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
          prefetchHooksCallback:
              ({trackId = false, stateTransitionsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (stateTransitionsRefs) db.stateTransitions,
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
                        if (trackId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.trackId,
                                    referencedTable: $$SessionsTableReferences
                                        ._trackIdTable(db),
                                    referencedColumn: $$SessionsTableReferences
                                        ._trackIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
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
                          managerFromTypedResult: (p0) =>
                              $$SessionsTableReferences(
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
      PrefetchHooks Function({bool trackId, bool stateTransitionsRefs})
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
      required String trackId,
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
      Value<String> trackId,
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

  static $LanguageTracksTable _trackIdTable(_$AppDatabase db) => db
      .languageTracks
      .createAlias('fsrs_cards__track_id__language_tracks__id');

  $$LanguageTracksTableProcessedTableManager get trackId {
    final $_column = $_itemColumn<String>('track_id')!;

    final manager = $$LanguageTracksTableTableManager(
      $_db,
      $_db.languageTracks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_trackIdTable($_db));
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

  $$LanguageTracksTableFilterComposer get trackId {
    final $$LanguageTracksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trackId,
      referencedTable: $db.languageTracks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LanguageTracksTableFilterComposer(
            $db: $db,
            $table: $db.languageTracks,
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

  $$LanguageTracksTableOrderingComposer get trackId {
    final $$LanguageTracksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trackId,
      referencedTable: $db.languageTracks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LanguageTracksTableOrderingComposer(
            $db: $db,
            $table: $db.languageTracks,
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

  $$LanguageTracksTableAnnotationComposer get trackId {
    final $$LanguageTracksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trackId,
      referencedTable: $db.languageTracks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LanguageTracksTableAnnotationComposer(
            $db: $db,
            $table: $db.languageTracks,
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
          PrefetchHooks Function({
            bool entryId,
            bool trackId,
            bool fsrsReviewLogsRefs,
          })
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
                Value<String> trackId = const Value.absent(),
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
                trackId: trackId,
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
                required String trackId,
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
                trackId: trackId,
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
              ({entryId = false, trackId = false, fsrsReviewLogsRefs = false}) {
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
                        if (trackId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.trackId,
                                    referencedTable: $$FsrsCardsTableReferences
                                        ._trackIdTable(db),
                                    referencedColumn: $$FsrsCardsTableReferences
                                        ._trackIdTable(db)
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
      PrefetchHooks Function({
        bool entryId,
        bool trackId,
        bool fsrsReviewLogsRefs,
      })
    >;
typedef $$FsrsReviewLogsTableCreateCompanionBuilder =
    FsrsReviewLogsCompanion Function({
      Value<int> id,
      required int cardId,
      required int entryId,
      required String trackId,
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
      Value<String> trackId,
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

  static $LanguageTracksTable _trackIdTable(_$AppDatabase db) => db
      .languageTracks
      .createAlias('fsrs_review_logs__track_id__language_tracks__id');

  $$LanguageTracksTableProcessedTableManager get trackId {
    final $_column = $_itemColumn<String>('track_id')!;

    final manager = $$LanguageTracksTableTableManager(
      $_db,
      $_db.languageTracks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_trackIdTable($_db));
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

  $$LanguageTracksTableFilterComposer get trackId {
    final $$LanguageTracksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trackId,
      referencedTable: $db.languageTracks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LanguageTracksTableFilterComposer(
            $db: $db,
            $table: $db.languageTracks,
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

  $$LanguageTracksTableOrderingComposer get trackId {
    final $$LanguageTracksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trackId,
      referencedTable: $db.languageTracks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LanguageTracksTableOrderingComposer(
            $db: $db,
            $table: $db.languageTracks,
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

  $$LanguageTracksTableAnnotationComposer get trackId {
    final $$LanguageTracksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trackId,
      referencedTable: $db.languageTracks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LanguageTracksTableAnnotationComposer(
            $db: $db,
            $table: $db.languageTracks,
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
          PrefetchHooks Function({bool cardId, bool entryId, bool trackId})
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
                Value<String> trackId = const Value.absent(),
                Value<int> rating = const Value.absent(),
                Value<DateTime> reviewAt = const Value.absent(),
                Value<int> stateBefore = const Value.absent(),
                Value<double?> stabilityAfter = const Value.absent(),
                Value<double?> difficultyAfter = const Value.absent(),
              }) => FsrsReviewLogsCompanion(
                id: id,
                cardId: cardId,
                entryId: entryId,
                trackId: trackId,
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
                required String trackId,
                required int rating,
                required DateTime reviewAt,
                required int stateBefore,
                Value<double?> stabilityAfter = const Value.absent(),
                Value<double?> difficultyAfter = const Value.absent(),
              }) => FsrsReviewLogsCompanion.insert(
                id: id,
                cardId: cardId,
                entryId: entryId,
                trackId: trackId,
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
          prefetchHooksCallback:
              ({cardId = false, entryId = false, trackId = false}) {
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
                                    referencedTable:
                                        $$FsrsReviewLogsTableReferences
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
                                    referencedTable:
                                        $$FsrsReviewLogsTableReferences
                                            ._entryIdTable(db),
                                    referencedColumn:
                                        $$FsrsReviewLogsTableReferences
                                            ._entryIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (trackId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.trackId,
                                    referencedTable:
                                        $$FsrsReviewLogsTableReferences
                                            ._trackIdTable(db),
                                    referencedColumn:
                                        $$FsrsReviewLogsTableReferences
                                            ._trackIdTable(db)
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
      PrefetchHooks Function({bool cardId, bool entryId, bool trackId})
    >;
typedef $$InboxItemsTableCreateCompanionBuilder =
    InboxItemsCompanion Function({
      required String id,
      required String trackId,
      required String textContent,
      required String normalizedHash,
      Value<String> sourceTitle,
      Value<String?> section,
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
      Value<String> trackId,
      Value<String> textContent,
      Value<String> normalizedHash,
      Value<String> sourceTitle,
      Value<String?> section,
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

final class $$InboxItemsTableReferences
    extends BaseReferences<_$AppDatabase, $InboxItemsTable, InboxItem> {
  $$InboxItemsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $LanguageTracksTable _trackIdTable(_$AppDatabase db) => db
      .languageTracks
      .createAlias('inbox_items__track_id__language_tracks__id');

  $$LanguageTracksTableProcessedTableManager get trackId {
    final $_column = $_itemColumn<String>('track_id')!;

    final manager = $$LanguageTracksTableTableManager(
      $_db,
      $_db.languageTracks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_trackIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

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

  ColumnFilters<String> get textContent => $composableBuilder(
    column: $table.textContent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get normalizedHash => $composableBuilder(
    column: $table.normalizedHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceTitle => $composableBuilder(
    column: $table.sourceTitle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get section => $composableBuilder(
    column: $table.section,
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

  $$LanguageTracksTableFilterComposer get trackId {
    final $$LanguageTracksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trackId,
      referencedTable: $db.languageTracks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LanguageTracksTableFilterComposer(
            $db: $db,
            $table: $db.languageTracks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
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

  ColumnOrderings<String> get textContent => $composableBuilder(
    column: $table.textContent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get normalizedHash => $composableBuilder(
    column: $table.normalizedHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceTitle => $composableBuilder(
    column: $table.sourceTitle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get section => $composableBuilder(
    column: $table.section,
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

  $$LanguageTracksTableOrderingComposer get trackId {
    final $$LanguageTracksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trackId,
      referencedTable: $db.languageTracks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LanguageTracksTableOrderingComposer(
            $db: $db,
            $table: $db.languageTracks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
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

  GeneratedColumn<String> get textContent => $composableBuilder(
    column: $table.textContent,
    builder: (column) => column,
  );

  GeneratedColumn<String> get normalizedHash => $composableBuilder(
    column: $table.normalizedHash,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceTitle => $composableBuilder(
    column: $table.sourceTitle,
    builder: (column) => column,
  );

  GeneratedColumn<String> get section =>
      $composableBuilder(column: $table.section, builder: (column) => column);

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

  $$LanguageTracksTableAnnotationComposer get trackId {
    final $$LanguageTracksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trackId,
      referencedTable: $db.languageTracks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LanguageTracksTableAnnotationComposer(
            $db: $db,
            $table: $db.languageTracks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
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
          (InboxItem, $$InboxItemsTableReferences),
          InboxItem,
          PrefetchHooks Function({bool trackId})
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
                Value<String> trackId = const Value.absent(),
                Value<String> textContent = const Value.absent(),
                Value<String> normalizedHash = const Value.absent(),
                Value<String> sourceTitle = const Value.absent(),
                Value<String?> section = const Value.absent(),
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
                trackId: trackId,
                textContent: textContent,
                normalizedHash: normalizedHash,
                sourceTitle: sourceTitle,
                section: section,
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
                required String trackId,
                required String textContent,
                required String normalizedHash,
                Value<String> sourceTitle = const Value.absent(),
                Value<String?> section = const Value.absent(),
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
                trackId: trackId,
                textContent: textContent,
                normalizedHash: normalizedHash,
                sourceTitle: sourceTitle,
                section: section,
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
                  $$InboxItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({trackId = false}) {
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
                    if (trackId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.trackId,
                                referencedTable: $$InboxItemsTableReferences
                                    ._trackIdTable(db),
                                referencedColumn: $$InboxItemsTableReferences
                                    ._trackIdTable(db)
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
      (InboxItem, $$InboxItemsTableReferences),
      InboxItem,
      PrefetchHooks Function({bool trackId})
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
typedef $$GrammarTopicsTableCreateCompanionBuilder =
    GrammarTopicsCompanion Function({
      Value<int> id,
      required String trackId,
      required String canonical,
      required String title,
      Value<String> cefrLevel,
      Value<String> category,
      Value<String> state,
      Value<String> formula,
      Value<String> summary,
      Value<String> contrastNote,
      Value<int> sortOrder,
      required DateTime createdAt,
      required DateTime updatedAt,
      required DateTime stateChangedAt,
    });
typedef $$GrammarTopicsTableUpdateCompanionBuilder =
    GrammarTopicsCompanion Function({
      Value<int> id,
      Value<String> trackId,
      Value<String> canonical,
      Value<String> title,
      Value<String> cefrLevel,
      Value<String> category,
      Value<String> state,
      Value<String> formula,
      Value<String> summary,
      Value<String> contrastNote,
      Value<int> sortOrder,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime> stateChangedAt,
    });

final class $$GrammarTopicsTableReferences
    extends BaseReferences<_$AppDatabase, $GrammarTopicsTable, GrammarTopic> {
  $$GrammarTopicsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $LanguageTracksTable _trackIdTable(_$AppDatabase db) => db
      .languageTracks
      .createAlias('grammar_topics__track_id__language_tracks__id');

  $$LanguageTracksTableProcessedTableManager get trackId {
    final $_column = $_itemColumn<String>('track_id')!;

    final manager = $$LanguageTracksTableTableManager(
      $_db,
      $_db.languageTracks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_trackIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$GrammarExamplesTable, List<GrammarExample>>
  _grammarExamplesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.grammarExamples,
    aliasName: 'grammar_topics__id__grammar_examples__topic_id',
  );

  $$GrammarExamplesTableProcessedTableManager get grammarExamplesRefs {
    final manager = $$GrammarExamplesTableTableManager(
      $_db,
      $_db.grammarExamples,
    ).filter((f) => f.topicId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _grammarExamplesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$GrammarCardsTable, List<GrammarCard>>
  _grammarCardsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.grammarCards,
    aliasName: 'grammar_topics__id__grammar_cards__topic_id',
  );

  $$GrammarCardsTableProcessedTableManager get grammarCardsRefs {
    final manager = $$GrammarCardsTableTableManager(
      $_db,
      $_db.grammarCards,
    ).filter((f) => f.topicId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_grammarCardsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$GrammarReviewLogsTable, List<GrammarReviewLog>>
  _grammarReviewLogsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.grammarReviewLogs,
        aliasName: 'grammar_topics__id__grammar_review_logs__topic_id',
      );

  $$GrammarReviewLogsTableProcessedTableManager get grammarReviewLogsRefs {
    final manager = $$GrammarReviewLogsTableTableManager(
      $_db,
      $_db.grammarReviewLogs,
    ).filter((f) => f.topicId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _grammarReviewLogsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$GrammarTopicsTableFilterComposer
    extends Composer<_$AppDatabase, $GrammarTopicsTable> {
  $$GrammarTopicsTableFilterComposer({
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

  ColumnFilters<String> get canonical => $composableBuilder(
    column: $table.canonical,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cefrLevel => $composableBuilder(
    column: $table.cefrLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get formula => $composableBuilder(
    column: $table.formula,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contrastNote => $composableBuilder(
    column: $table.contrastNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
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

  $$LanguageTracksTableFilterComposer get trackId {
    final $$LanguageTracksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trackId,
      referencedTable: $db.languageTracks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LanguageTracksTableFilterComposer(
            $db: $db,
            $table: $db.languageTracks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> grammarExamplesRefs(
    Expression<bool> Function($$GrammarExamplesTableFilterComposer f) f,
  ) {
    final $$GrammarExamplesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.grammarExamples,
      getReferencedColumn: (t) => t.topicId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GrammarExamplesTableFilterComposer(
            $db: $db,
            $table: $db.grammarExamples,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> grammarCardsRefs(
    Expression<bool> Function($$GrammarCardsTableFilterComposer f) f,
  ) {
    final $$GrammarCardsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.grammarCards,
      getReferencedColumn: (t) => t.topicId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GrammarCardsTableFilterComposer(
            $db: $db,
            $table: $db.grammarCards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> grammarReviewLogsRefs(
    Expression<bool> Function($$GrammarReviewLogsTableFilterComposer f) f,
  ) {
    final $$GrammarReviewLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.grammarReviewLogs,
      getReferencedColumn: (t) => t.topicId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GrammarReviewLogsTableFilterComposer(
            $db: $db,
            $table: $db.grammarReviewLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$GrammarTopicsTableOrderingComposer
    extends Composer<_$AppDatabase, $GrammarTopicsTable> {
  $$GrammarTopicsTableOrderingComposer({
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

  ColumnOrderings<String> get canonical => $composableBuilder(
    column: $table.canonical,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cefrLevel => $composableBuilder(
    column: $table.cefrLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get formula => $composableBuilder(
    column: $table.formula,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contrastNote => $composableBuilder(
    column: $table.contrastNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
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

  $$LanguageTracksTableOrderingComposer get trackId {
    final $$LanguageTracksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trackId,
      referencedTable: $db.languageTracks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LanguageTracksTableOrderingComposer(
            $db: $db,
            $table: $db.languageTracks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GrammarTopicsTableAnnotationComposer
    extends Composer<_$AppDatabase, $GrammarTopicsTable> {
  $$GrammarTopicsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get canonical =>
      $composableBuilder(column: $table.canonical, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get cefrLevel =>
      $composableBuilder(column: $table.cefrLevel, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<String> get formula =>
      $composableBuilder(column: $table.formula, builder: (column) => column);

  GeneratedColumn<String> get summary =>
      $composableBuilder(column: $table.summary, builder: (column) => column);

  GeneratedColumn<String> get contrastNote => $composableBuilder(
    column: $table.contrastNote,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get stateChangedAt => $composableBuilder(
    column: $table.stateChangedAt,
    builder: (column) => column,
  );

  $$LanguageTracksTableAnnotationComposer get trackId {
    final $$LanguageTracksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trackId,
      referencedTable: $db.languageTracks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LanguageTracksTableAnnotationComposer(
            $db: $db,
            $table: $db.languageTracks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> grammarExamplesRefs<T extends Object>(
    Expression<T> Function($$GrammarExamplesTableAnnotationComposer a) f,
  ) {
    final $$GrammarExamplesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.grammarExamples,
      getReferencedColumn: (t) => t.topicId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GrammarExamplesTableAnnotationComposer(
            $db: $db,
            $table: $db.grammarExamples,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> grammarCardsRefs<T extends Object>(
    Expression<T> Function($$GrammarCardsTableAnnotationComposer a) f,
  ) {
    final $$GrammarCardsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.grammarCards,
      getReferencedColumn: (t) => t.topicId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GrammarCardsTableAnnotationComposer(
            $db: $db,
            $table: $db.grammarCards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> grammarReviewLogsRefs<T extends Object>(
    Expression<T> Function($$GrammarReviewLogsTableAnnotationComposer a) f,
  ) {
    final $$GrammarReviewLogsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.grammarReviewLogs,
          getReferencedColumn: (t) => t.topicId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$GrammarReviewLogsTableAnnotationComposer(
                $db: $db,
                $table: $db.grammarReviewLogs,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$GrammarTopicsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GrammarTopicsTable,
          GrammarTopic,
          $$GrammarTopicsTableFilterComposer,
          $$GrammarTopicsTableOrderingComposer,
          $$GrammarTopicsTableAnnotationComposer,
          $$GrammarTopicsTableCreateCompanionBuilder,
          $$GrammarTopicsTableUpdateCompanionBuilder,
          (GrammarTopic, $$GrammarTopicsTableReferences),
          GrammarTopic,
          PrefetchHooks Function({
            bool trackId,
            bool grammarExamplesRefs,
            bool grammarCardsRefs,
            bool grammarReviewLogsRefs,
          })
        > {
  $$GrammarTopicsTableTableManager(_$AppDatabase db, $GrammarTopicsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GrammarTopicsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GrammarTopicsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GrammarTopicsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> trackId = const Value.absent(),
                Value<String> canonical = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> cefrLevel = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> state = const Value.absent(),
                Value<String> formula = const Value.absent(),
                Value<String> summary = const Value.absent(),
                Value<String> contrastNote = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime> stateChangedAt = const Value.absent(),
              }) => GrammarTopicsCompanion(
                id: id,
                trackId: trackId,
                canonical: canonical,
                title: title,
                cefrLevel: cefrLevel,
                category: category,
                state: state,
                formula: formula,
                summary: summary,
                contrastNote: contrastNote,
                sortOrder: sortOrder,
                createdAt: createdAt,
                updatedAt: updatedAt,
                stateChangedAt: stateChangedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String trackId,
                required String canonical,
                required String title,
                Value<String> cefrLevel = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> state = const Value.absent(),
                Value<String> formula = const Value.absent(),
                Value<String> summary = const Value.absent(),
                Value<String> contrastNote = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                required DateTime stateChangedAt,
              }) => GrammarTopicsCompanion.insert(
                id: id,
                trackId: trackId,
                canonical: canonical,
                title: title,
                cefrLevel: cefrLevel,
                category: category,
                state: state,
                formula: formula,
                summary: summary,
                contrastNote: contrastNote,
                sortOrder: sortOrder,
                createdAt: createdAt,
                updatedAt: updatedAt,
                stateChangedAt: stateChangedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GrammarTopicsTable, GrammarTopic>(table),
                  $$GrammarTopicsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                trackId = false,
                grammarExamplesRefs = false,
                grammarCardsRefs = false,
                grammarReviewLogsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (grammarExamplesRefs) db.grammarExamples,
                    if (grammarCardsRefs) db.grammarCards,
                    if (grammarReviewLogsRefs) db.grammarReviewLogs,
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
                        if (trackId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.trackId,
                                    referencedTable:
                                        $$GrammarTopicsTableReferences
                                            ._trackIdTable(db),
                                    referencedColumn:
                                        $$GrammarTopicsTableReferences
                                            ._trackIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (grammarExamplesRefs)
                        await $_getPrefetchedDataByColumns<
                          GrammarTopic,
                          $GrammarTopicsTable,
                          GrammarExample,
                          $GrammarExamplesTable
                        >(
                          currentTable: table,
                          referencedTable: $$GrammarTopicsTableReferences
                              ._grammarExamplesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$GrammarTopicsTableReferences(
                                db,
                                table,
                                p0,
                              ).grammarExamplesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'topic_id',
                          typedResults: items,
                        ),
                      if (grammarCardsRefs)
                        await $_getPrefetchedDataByColumns<
                          GrammarTopic,
                          $GrammarTopicsTable,
                          GrammarCard,
                          $GrammarCardsTable
                        >(
                          currentTable: table,
                          referencedTable: $$GrammarTopicsTableReferences
                              ._grammarCardsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$GrammarTopicsTableReferences(
                                db,
                                table,
                                p0,
                              ).grammarCardsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'topic_id',
                          typedResults: items,
                        ),
                      if (grammarReviewLogsRefs)
                        await $_getPrefetchedDataByColumns<
                          GrammarTopic,
                          $GrammarTopicsTable,
                          GrammarReviewLog,
                          $GrammarReviewLogsTable
                        >(
                          currentTable: table,
                          referencedTable: $$GrammarTopicsTableReferences
                              ._grammarReviewLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$GrammarTopicsTableReferences(
                                db,
                                table,
                                p0,
                              ).grammarReviewLogsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'topic_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$GrammarTopicsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GrammarTopicsTable,
      GrammarTopic,
      $$GrammarTopicsTableFilterComposer,
      $$GrammarTopicsTableOrderingComposer,
      $$GrammarTopicsTableAnnotationComposer,
      $$GrammarTopicsTableCreateCompanionBuilder,
      $$GrammarTopicsTableUpdateCompanionBuilder,
      (GrammarTopic, $$GrammarTopicsTableReferences),
      GrammarTopic,
      PrefetchHooks Function({
        bool trackId,
        bool grammarExamplesRefs,
        bool grammarCardsRefs,
        bool grammarReviewLogsRefs,
      })
    >;
typedef $$GrammarExamplesTableCreateCompanionBuilder =
    GrammarExamplesCompanion Function({
      Value<int> id,
      required int topicId,
      Value<String> kind,
      required String sentence,
      Value<String?> wrongSentence,
      Value<String?> translation,
      Value<String?> pronunciation,
      Value<String> note,
      required String normalizedHash,
      required DateTime createdAt,
    });
typedef $$GrammarExamplesTableUpdateCompanionBuilder =
    GrammarExamplesCompanion Function({
      Value<int> id,
      Value<int> topicId,
      Value<String> kind,
      Value<String> sentence,
      Value<String?> wrongSentence,
      Value<String?> translation,
      Value<String?> pronunciation,
      Value<String> note,
      Value<String> normalizedHash,
      Value<DateTime> createdAt,
    });

final class $$GrammarExamplesTableReferences
    extends
        BaseReferences<_$AppDatabase, $GrammarExamplesTable, GrammarExample> {
  $$GrammarExamplesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $GrammarTopicsTable _topicIdTable(_$AppDatabase db) => db.grammarTopics
      .createAlias('grammar_examples__topic_id__grammar_topics__id');

  $$GrammarTopicsTableProcessedTableManager get topicId {
    final $_column = $_itemColumn<int>('topic_id')!;

    final manager = $$GrammarTopicsTableTableManager(
      $_db,
      $_db.grammarTopics,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_topicIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$GrammarExamplesTableFilterComposer
    extends Composer<_$AppDatabase, $GrammarExamplesTable> {
  $$GrammarExamplesTableFilterComposer({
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

  ColumnFilters<String> get wrongSentence => $composableBuilder(
    column: $table.wrongSentence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pronunciation => $composableBuilder(
    column: $table.pronunciation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get normalizedHash => $composableBuilder(
    column: $table.normalizedHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$GrammarTopicsTableFilterComposer get topicId {
    final $$GrammarTopicsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.topicId,
      referencedTable: $db.grammarTopics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GrammarTopicsTableFilterComposer(
            $db: $db,
            $table: $db.grammarTopics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GrammarExamplesTableOrderingComposer
    extends Composer<_$AppDatabase, $GrammarExamplesTable> {
  $$GrammarExamplesTableOrderingComposer({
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

  ColumnOrderings<String> get wrongSentence => $composableBuilder(
    column: $table.wrongSentence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pronunciation => $composableBuilder(
    column: $table.pronunciation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get normalizedHash => $composableBuilder(
    column: $table.normalizedHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$GrammarTopicsTableOrderingComposer get topicId {
    final $$GrammarTopicsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.topicId,
      referencedTable: $db.grammarTopics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GrammarTopicsTableOrderingComposer(
            $db: $db,
            $table: $db.grammarTopics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GrammarExamplesTableAnnotationComposer
    extends Composer<_$AppDatabase, $GrammarExamplesTable> {
  $$GrammarExamplesTableAnnotationComposer({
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

  GeneratedColumn<String> get wrongSentence => $composableBuilder(
    column: $table.wrongSentence,
    builder: (column) => column,
  );

  GeneratedColumn<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pronunciation => $composableBuilder(
    column: $table.pronunciation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<String> get normalizedHash => $composableBuilder(
    column: $table.normalizedHash,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$GrammarTopicsTableAnnotationComposer get topicId {
    final $$GrammarTopicsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.topicId,
      referencedTable: $db.grammarTopics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GrammarTopicsTableAnnotationComposer(
            $db: $db,
            $table: $db.grammarTopics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GrammarExamplesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GrammarExamplesTable,
          GrammarExample,
          $$GrammarExamplesTableFilterComposer,
          $$GrammarExamplesTableOrderingComposer,
          $$GrammarExamplesTableAnnotationComposer,
          $$GrammarExamplesTableCreateCompanionBuilder,
          $$GrammarExamplesTableUpdateCompanionBuilder,
          (GrammarExample, $$GrammarExamplesTableReferences),
          GrammarExample,
          PrefetchHooks Function({bool topicId})
        > {
  $$GrammarExamplesTableTableManager(
    _$AppDatabase db,
    $GrammarExamplesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GrammarExamplesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GrammarExamplesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GrammarExamplesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> topicId = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> sentence = const Value.absent(),
                Value<String?> wrongSentence = const Value.absent(),
                Value<String?> translation = const Value.absent(),
                Value<String?> pronunciation = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<String> normalizedHash = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => GrammarExamplesCompanion(
                id: id,
                topicId: topicId,
                kind: kind,
                sentence: sentence,
                wrongSentence: wrongSentence,
                translation: translation,
                pronunciation: pronunciation,
                note: note,
                normalizedHash: normalizedHash,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int topicId,
                Value<String> kind = const Value.absent(),
                required String sentence,
                Value<String?> wrongSentence = const Value.absent(),
                Value<String?> translation = const Value.absent(),
                Value<String?> pronunciation = const Value.absent(),
                Value<String> note = const Value.absent(),
                required String normalizedHash,
                required DateTime createdAt,
              }) => GrammarExamplesCompanion.insert(
                id: id,
                topicId: topicId,
                kind: kind,
                sentence: sentence,
                wrongSentence: wrongSentence,
                translation: translation,
                pronunciation: pronunciation,
                note: note,
                normalizedHash: normalizedHash,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GrammarExamplesTable, GrammarExample>(table),
                  $$GrammarExamplesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({topicId = false}) {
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
                    if (topicId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.topicId,
                                referencedTable:
                                    $$GrammarExamplesTableReferences
                                        ._topicIdTable(db),
                                referencedColumn:
                                    $$GrammarExamplesTableReferences
                                        ._topicIdTable(db)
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

typedef $$GrammarExamplesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GrammarExamplesTable,
      GrammarExample,
      $$GrammarExamplesTableFilterComposer,
      $$GrammarExamplesTableOrderingComposer,
      $$GrammarExamplesTableAnnotationComposer,
      $$GrammarExamplesTableCreateCompanionBuilder,
      $$GrammarExamplesTableUpdateCompanionBuilder,
      (GrammarExample, $$GrammarExamplesTableReferences),
      GrammarExample,
      PrefetchHooks Function({bool topicId})
    >;
typedef $$GrammarCardsTableCreateCompanionBuilder =
    GrammarCardsCompanion Function({
      Value<int> id,
      required int topicId,
      required String trackId,
      Value<String> exerciseType,
      required String prompt,
      Value<String> cue,
      required String answer,
      Value<String?> pronunciation,
      Value<String?> translation,
      Value<String> explanation,
      Value<bool> isActive,
      Value<int> fsrsState,
      Value<int?> step,
      Value<double?> stability,
      Value<double?> difficulty,
      required DateTime dueAt,
      Value<DateTime?> lastReviewAt,
      Value<int> reviewCount,
    });
typedef $$GrammarCardsTableUpdateCompanionBuilder =
    GrammarCardsCompanion Function({
      Value<int> id,
      Value<int> topicId,
      Value<String> trackId,
      Value<String> exerciseType,
      Value<String> prompt,
      Value<String> cue,
      Value<String> answer,
      Value<String?> pronunciation,
      Value<String?> translation,
      Value<String> explanation,
      Value<bool> isActive,
      Value<int> fsrsState,
      Value<int?> step,
      Value<double?> stability,
      Value<double?> difficulty,
      Value<DateTime> dueAt,
      Value<DateTime?> lastReviewAt,
      Value<int> reviewCount,
    });

final class $$GrammarCardsTableReferences
    extends BaseReferences<_$AppDatabase, $GrammarCardsTable, GrammarCard> {
  $$GrammarCardsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $GrammarTopicsTable _topicIdTable(_$AppDatabase db) => db.grammarTopics
      .createAlias('grammar_cards__topic_id__grammar_topics__id');

  $$GrammarTopicsTableProcessedTableManager get topicId {
    final $_column = $_itemColumn<int>('topic_id')!;

    final manager = $$GrammarTopicsTableTableManager(
      $_db,
      $_db.grammarTopics,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_topicIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $LanguageTracksTable _trackIdTable(_$AppDatabase db) => db
      .languageTracks
      .createAlias('grammar_cards__track_id__language_tracks__id');

  $$LanguageTracksTableProcessedTableManager get trackId {
    final $_column = $_itemColumn<String>('track_id')!;

    final manager = $$LanguageTracksTableTableManager(
      $_db,
      $_db.languageTracks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_trackIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$GrammarReviewLogsTable, List<GrammarReviewLog>>
  _grammarReviewLogsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.grammarReviewLogs,
        aliasName: 'grammar_cards__id__grammar_review_logs__card_id',
      );

  $$GrammarReviewLogsTableProcessedTableManager get grammarReviewLogsRefs {
    final manager = $$GrammarReviewLogsTableTableManager(
      $_db,
      $_db.grammarReviewLogs,
    ).filter((f) => f.cardId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _grammarReviewLogsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$GrammarCardsTableFilterComposer
    extends Composer<_$AppDatabase, $GrammarCardsTable> {
  $$GrammarCardsTableFilterComposer({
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

  ColumnFilters<String> get exerciseType => $composableBuilder(
    column: $table.exerciseType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get prompt => $composableBuilder(
    column: $table.prompt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cue => $composableBuilder(
    column: $table.cue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get answer => $composableBuilder(
    column: $table.answer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pronunciation => $composableBuilder(
    column: $table.pronunciation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get explanation => $composableBuilder(
    column: $table.explanation,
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

  $$GrammarTopicsTableFilterComposer get topicId {
    final $$GrammarTopicsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.topicId,
      referencedTable: $db.grammarTopics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GrammarTopicsTableFilterComposer(
            $db: $db,
            $table: $db.grammarTopics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LanguageTracksTableFilterComposer get trackId {
    final $$LanguageTracksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trackId,
      referencedTable: $db.languageTracks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LanguageTracksTableFilterComposer(
            $db: $db,
            $table: $db.languageTracks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> grammarReviewLogsRefs(
    Expression<bool> Function($$GrammarReviewLogsTableFilterComposer f) f,
  ) {
    final $$GrammarReviewLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.grammarReviewLogs,
      getReferencedColumn: (t) => t.cardId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GrammarReviewLogsTableFilterComposer(
            $db: $db,
            $table: $db.grammarReviewLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$GrammarCardsTableOrderingComposer
    extends Composer<_$AppDatabase, $GrammarCardsTable> {
  $$GrammarCardsTableOrderingComposer({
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

  ColumnOrderings<String> get exerciseType => $composableBuilder(
    column: $table.exerciseType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get prompt => $composableBuilder(
    column: $table.prompt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cue => $composableBuilder(
    column: $table.cue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get answer => $composableBuilder(
    column: $table.answer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pronunciation => $composableBuilder(
    column: $table.pronunciation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get explanation => $composableBuilder(
    column: $table.explanation,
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

  $$GrammarTopicsTableOrderingComposer get topicId {
    final $$GrammarTopicsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.topicId,
      referencedTable: $db.grammarTopics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GrammarTopicsTableOrderingComposer(
            $db: $db,
            $table: $db.grammarTopics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LanguageTracksTableOrderingComposer get trackId {
    final $$LanguageTracksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trackId,
      referencedTable: $db.languageTracks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LanguageTracksTableOrderingComposer(
            $db: $db,
            $table: $db.languageTracks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GrammarCardsTableAnnotationComposer
    extends Composer<_$AppDatabase, $GrammarCardsTable> {
  $$GrammarCardsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get exerciseType => $composableBuilder(
    column: $table.exerciseType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get prompt =>
      $composableBuilder(column: $table.prompt, builder: (column) => column);

  GeneratedColumn<String> get cue =>
      $composableBuilder(column: $table.cue, builder: (column) => column);

  GeneratedColumn<String> get answer =>
      $composableBuilder(column: $table.answer, builder: (column) => column);

  GeneratedColumn<String> get pronunciation => $composableBuilder(
    column: $table.pronunciation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get explanation => $composableBuilder(
    column: $table.explanation,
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

  $$GrammarTopicsTableAnnotationComposer get topicId {
    final $$GrammarTopicsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.topicId,
      referencedTable: $db.grammarTopics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GrammarTopicsTableAnnotationComposer(
            $db: $db,
            $table: $db.grammarTopics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LanguageTracksTableAnnotationComposer get trackId {
    final $$LanguageTracksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trackId,
      referencedTable: $db.languageTracks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LanguageTracksTableAnnotationComposer(
            $db: $db,
            $table: $db.languageTracks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> grammarReviewLogsRefs<T extends Object>(
    Expression<T> Function($$GrammarReviewLogsTableAnnotationComposer a) f,
  ) {
    final $$GrammarReviewLogsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.grammarReviewLogs,
          getReferencedColumn: (t) => t.cardId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$GrammarReviewLogsTableAnnotationComposer(
                $db: $db,
                $table: $db.grammarReviewLogs,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$GrammarCardsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GrammarCardsTable,
          GrammarCard,
          $$GrammarCardsTableFilterComposer,
          $$GrammarCardsTableOrderingComposer,
          $$GrammarCardsTableAnnotationComposer,
          $$GrammarCardsTableCreateCompanionBuilder,
          $$GrammarCardsTableUpdateCompanionBuilder,
          (GrammarCard, $$GrammarCardsTableReferences),
          GrammarCard,
          PrefetchHooks Function({
            bool topicId,
            bool trackId,
            bool grammarReviewLogsRefs,
          })
        > {
  $$GrammarCardsTableTableManager(_$AppDatabase db, $GrammarCardsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GrammarCardsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GrammarCardsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GrammarCardsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> topicId = const Value.absent(),
                Value<String> trackId = const Value.absent(),
                Value<String> exerciseType = const Value.absent(),
                Value<String> prompt = const Value.absent(),
                Value<String> cue = const Value.absent(),
                Value<String> answer = const Value.absent(),
                Value<String?> pronunciation = const Value.absent(),
                Value<String?> translation = const Value.absent(),
                Value<String> explanation = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<int> fsrsState = const Value.absent(),
                Value<int?> step = const Value.absent(),
                Value<double?> stability = const Value.absent(),
                Value<double?> difficulty = const Value.absent(),
                Value<DateTime> dueAt = const Value.absent(),
                Value<DateTime?> lastReviewAt = const Value.absent(),
                Value<int> reviewCount = const Value.absent(),
              }) => GrammarCardsCompanion(
                id: id,
                topicId: topicId,
                trackId: trackId,
                exerciseType: exerciseType,
                prompt: prompt,
                cue: cue,
                answer: answer,
                pronunciation: pronunciation,
                translation: translation,
                explanation: explanation,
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
                required int topicId,
                required String trackId,
                Value<String> exerciseType = const Value.absent(),
                required String prompt,
                Value<String> cue = const Value.absent(),
                required String answer,
                Value<String?> pronunciation = const Value.absent(),
                Value<String?> translation = const Value.absent(),
                Value<String> explanation = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<int> fsrsState = const Value.absent(),
                Value<int?> step = const Value.absent(),
                Value<double?> stability = const Value.absent(),
                Value<double?> difficulty = const Value.absent(),
                required DateTime dueAt,
                Value<DateTime?> lastReviewAt = const Value.absent(),
                Value<int> reviewCount = const Value.absent(),
              }) => GrammarCardsCompanion.insert(
                id: id,
                topicId: topicId,
                trackId: trackId,
                exerciseType: exerciseType,
                prompt: prompt,
                cue: cue,
                answer: answer,
                pronunciation: pronunciation,
                translation: translation,
                explanation: explanation,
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
                  e.readTable<$GrammarCardsTable, GrammarCard>(table),
                  $$GrammarCardsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                topicId = false,
                trackId = false,
                grammarReviewLogsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (grammarReviewLogsRefs) db.grammarReviewLogs,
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
                        if (topicId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.topicId,
                                    referencedTable:
                                        $$GrammarCardsTableReferences
                                            ._topicIdTable(db),
                                    referencedColumn:
                                        $$GrammarCardsTableReferences
                                            ._topicIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (trackId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.trackId,
                                    referencedTable:
                                        $$GrammarCardsTableReferences
                                            ._trackIdTable(db),
                                    referencedColumn:
                                        $$GrammarCardsTableReferences
                                            ._trackIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (grammarReviewLogsRefs)
                        await $_getPrefetchedDataByColumns<
                          GrammarCard,
                          $GrammarCardsTable,
                          GrammarReviewLog,
                          $GrammarReviewLogsTable
                        >(
                          currentTable: table,
                          referencedTable: $$GrammarCardsTableReferences
                              ._grammarReviewLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$GrammarCardsTableReferences(
                                db,
                                table,
                                p0,
                              ).grammarReviewLogsRefs,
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

typedef $$GrammarCardsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GrammarCardsTable,
      GrammarCard,
      $$GrammarCardsTableFilterComposer,
      $$GrammarCardsTableOrderingComposer,
      $$GrammarCardsTableAnnotationComposer,
      $$GrammarCardsTableCreateCompanionBuilder,
      $$GrammarCardsTableUpdateCompanionBuilder,
      (GrammarCard, $$GrammarCardsTableReferences),
      GrammarCard,
      PrefetchHooks Function({
        bool topicId,
        bool trackId,
        bool grammarReviewLogsRefs,
      })
    >;
typedef $$GrammarReviewLogsTableCreateCompanionBuilder =
    GrammarReviewLogsCompanion Function({
      Value<int> id,
      required int cardId,
      required int topicId,
      required String trackId,
      required int rating,
      required DateTime reviewAt,
      required int stateBefore,
      Value<double?> stabilityAfter,
      Value<double?> difficultyAfter,
    });
typedef $$GrammarReviewLogsTableUpdateCompanionBuilder =
    GrammarReviewLogsCompanion Function({
      Value<int> id,
      Value<int> cardId,
      Value<int> topicId,
      Value<String> trackId,
      Value<int> rating,
      Value<DateTime> reviewAt,
      Value<int> stateBefore,
      Value<double?> stabilityAfter,
      Value<double?> difficultyAfter,
    });

final class $$GrammarReviewLogsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $GrammarReviewLogsTable,
          GrammarReviewLog
        > {
  $$GrammarReviewLogsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $GrammarCardsTable _cardIdTable(_$AppDatabase db) => db.grammarCards
      .createAlias('grammar_review_logs__card_id__grammar_cards__id');

  $$GrammarCardsTableProcessedTableManager get cardId {
    final $_column = $_itemColumn<int>('card_id')!;

    final manager = $$GrammarCardsTableTableManager(
      $_db,
      $_db.grammarCards,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cardIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $GrammarTopicsTable _topicIdTable(_$AppDatabase db) => db.grammarTopics
      .createAlias('grammar_review_logs__topic_id__grammar_topics__id');

  $$GrammarTopicsTableProcessedTableManager get topicId {
    final $_column = $_itemColumn<int>('topic_id')!;

    final manager = $$GrammarTopicsTableTableManager(
      $_db,
      $_db.grammarTopics,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_topicIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $LanguageTracksTable _trackIdTable(_$AppDatabase db) => db
      .languageTracks
      .createAlias('grammar_review_logs__track_id__language_tracks__id');

  $$LanguageTracksTableProcessedTableManager get trackId {
    final $_column = $_itemColumn<String>('track_id')!;

    final manager = $$LanguageTracksTableTableManager(
      $_db,
      $_db.languageTracks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_trackIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$GrammarReviewLogsTableFilterComposer
    extends Composer<_$AppDatabase, $GrammarReviewLogsTable> {
  $$GrammarReviewLogsTableFilterComposer({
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

  $$GrammarCardsTableFilterComposer get cardId {
    final $$GrammarCardsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cardId,
      referencedTable: $db.grammarCards,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GrammarCardsTableFilterComposer(
            $db: $db,
            $table: $db.grammarCards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$GrammarTopicsTableFilterComposer get topicId {
    final $$GrammarTopicsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.topicId,
      referencedTable: $db.grammarTopics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GrammarTopicsTableFilterComposer(
            $db: $db,
            $table: $db.grammarTopics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LanguageTracksTableFilterComposer get trackId {
    final $$LanguageTracksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trackId,
      referencedTable: $db.languageTracks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LanguageTracksTableFilterComposer(
            $db: $db,
            $table: $db.languageTracks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GrammarReviewLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $GrammarReviewLogsTable> {
  $$GrammarReviewLogsTableOrderingComposer({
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

  $$GrammarCardsTableOrderingComposer get cardId {
    final $$GrammarCardsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cardId,
      referencedTable: $db.grammarCards,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GrammarCardsTableOrderingComposer(
            $db: $db,
            $table: $db.grammarCards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$GrammarTopicsTableOrderingComposer get topicId {
    final $$GrammarTopicsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.topicId,
      referencedTable: $db.grammarTopics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GrammarTopicsTableOrderingComposer(
            $db: $db,
            $table: $db.grammarTopics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LanguageTracksTableOrderingComposer get trackId {
    final $$LanguageTracksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trackId,
      referencedTable: $db.languageTracks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LanguageTracksTableOrderingComposer(
            $db: $db,
            $table: $db.languageTracks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GrammarReviewLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $GrammarReviewLogsTable> {
  $$GrammarReviewLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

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

  $$GrammarCardsTableAnnotationComposer get cardId {
    final $$GrammarCardsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cardId,
      referencedTable: $db.grammarCards,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GrammarCardsTableAnnotationComposer(
            $db: $db,
            $table: $db.grammarCards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$GrammarTopicsTableAnnotationComposer get topicId {
    final $$GrammarTopicsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.topicId,
      referencedTable: $db.grammarTopics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GrammarTopicsTableAnnotationComposer(
            $db: $db,
            $table: $db.grammarTopics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LanguageTracksTableAnnotationComposer get trackId {
    final $$LanguageTracksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trackId,
      referencedTable: $db.languageTracks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LanguageTracksTableAnnotationComposer(
            $db: $db,
            $table: $db.languageTracks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GrammarReviewLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GrammarReviewLogsTable,
          GrammarReviewLog,
          $$GrammarReviewLogsTableFilterComposer,
          $$GrammarReviewLogsTableOrderingComposer,
          $$GrammarReviewLogsTableAnnotationComposer,
          $$GrammarReviewLogsTableCreateCompanionBuilder,
          $$GrammarReviewLogsTableUpdateCompanionBuilder,
          (GrammarReviewLog, $$GrammarReviewLogsTableReferences),
          GrammarReviewLog,
          PrefetchHooks Function({bool cardId, bool topicId, bool trackId})
        > {
  $$GrammarReviewLogsTableTableManager(
    _$AppDatabase db,
    $GrammarReviewLogsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GrammarReviewLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GrammarReviewLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GrammarReviewLogsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> cardId = const Value.absent(),
                Value<int> topicId = const Value.absent(),
                Value<String> trackId = const Value.absent(),
                Value<int> rating = const Value.absent(),
                Value<DateTime> reviewAt = const Value.absent(),
                Value<int> stateBefore = const Value.absent(),
                Value<double?> stabilityAfter = const Value.absent(),
                Value<double?> difficultyAfter = const Value.absent(),
              }) => GrammarReviewLogsCompanion(
                id: id,
                cardId: cardId,
                topicId: topicId,
                trackId: trackId,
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
                required int topicId,
                required String trackId,
                required int rating,
                required DateTime reviewAt,
                required int stateBefore,
                Value<double?> stabilityAfter = const Value.absent(),
                Value<double?> difficultyAfter = const Value.absent(),
              }) => GrammarReviewLogsCompanion.insert(
                id: id,
                cardId: cardId,
                topicId: topicId,
                trackId: trackId,
                rating: rating,
                reviewAt: reviewAt,
                stateBefore: stateBefore,
                stabilityAfter: stabilityAfter,
                difficultyAfter: difficultyAfter,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GrammarReviewLogsTable, GrammarReviewLog>(table),
                  $$GrammarReviewLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({cardId = false, topicId = false, trackId = false}) {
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
                                    referencedTable:
                                        $$GrammarReviewLogsTableReferences
                                            ._cardIdTable(db),
                                    referencedColumn:
                                        $$GrammarReviewLogsTableReferences
                                            ._cardIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (topicId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.topicId,
                                    referencedTable:
                                        $$GrammarReviewLogsTableReferences
                                            ._topicIdTable(db),
                                    referencedColumn:
                                        $$GrammarReviewLogsTableReferences
                                            ._topicIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (trackId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.trackId,
                                    referencedTable:
                                        $$GrammarReviewLogsTableReferences
                                            ._trackIdTable(db),
                                    referencedColumn:
                                        $$GrammarReviewLogsTableReferences
                                            ._trackIdTable(db)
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

typedef $$GrammarReviewLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GrammarReviewLogsTable,
      GrammarReviewLog,
      $$GrammarReviewLogsTableFilterComposer,
      $$GrammarReviewLogsTableOrderingComposer,
      $$GrammarReviewLogsTableAnnotationComposer,
      $$GrammarReviewLogsTableCreateCompanionBuilder,
      $$GrammarReviewLogsTableUpdateCompanionBuilder,
      (GrammarReviewLog, $$GrammarReviewLogsTableReferences),
      GrammarReviewLog,
      PrefetchHooks Function({bool cardId, bool topicId, bool trackId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$LanguageTracksTableTableManager get languageTracks =>
      $$LanguageTracksTableTableManager(_db, _db.languageTracks);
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
  $$GrammarTopicsTableTableManager get grammarTopics =>
      $$GrammarTopicsTableTableManager(_db, _db.grammarTopics);
  $$GrammarExamplesTableTableManager get grammarExamples =>
      $$GrammarExamplesTableTableManager(_db, _db.grammarExamples);
  $$GrammarCardsTableTableManager get grammarCards =>
      $$GrammarCardsTableTableManager(_db, _db.grammarCards);
  $$GrammarReviewLogsTableTableManager get grammarReviewLogs =>
      $$GrammarReviewLogsTableTableManager(_db, _db.grammarReviewLogs);
}
