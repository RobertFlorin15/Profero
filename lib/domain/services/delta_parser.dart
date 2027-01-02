import 'dart:convert';
import 'package:profero/core/constants/language_catalog.dart';
import 'package:profero/core/utils/canonical_normalizer.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/domain/models/delta_models.dart';

/// Tolerant, self-healing parser for LLM -> App JSON Schema v2.0 payloads
/// (with defensive normalization for common v1 aliases such as `b2_original`,
/// `ro_source`, `natural_it`, and `falso_amico`).
class DeltaParser {
  static final RegExp _headerKeyPattern = RegExp(
    r'schema_version|track_id|session_summary|processed_inbox_ids',
    caseSensitive: false,
  );
  static final RegExp _sectionKeyPattern = RegExp(
    r'new_items|promotions|interferences|grammar_promotions|grammar_updates',
    caseSensitive: false,
  );

  static bool looksLikeDeltaPayload(String raw) {
    final cleaned = _stripInvisibleAndFences(raw);
    return _headerKeyPattern.hasMatch(cleaned) &&
        _sectionKeyPattern.hasMatch(cleaned);
  }

  static DeltaParseResult parse(
    String raw, {
    List<LanguageTrack> tracks = const [],
    String? fallbackTrackId,
  }) {
    final candidate = _extractCandidateSlice(raw);
    if (candidate == null) {
      return const DeltaParseResult.err(
        'No JSON object found between { and }.',
      );
    }

    var wasAutoRepaired = false;
    Object? decoded;
    try {
      decoded = jsonDecode(candidate);
    } on FormatException catch (strictError) {
      final repaired = _repairMalformedJson(candidate);
      try {
        decoded = jsonDecode(repaired);
        wasAutoRepaired = true;
      } on FormatException {
        return DeltaParseResult.err('JSON syntax error: ${strictError.message}');
      }
    }

    if (decoded is! Map) {
      return const DeltaParseResult.err('Parsed JSON payload must be an object.');
    }

    final map = Map<String, dynamic>.from(decoded);
    final rawVersion = map['schema_version']?.toString().trim();
    final schemaVersion =
        (rawVersion == null || rawVersion.isEmpty) ? '2.0' : rawVersion;
    final summary =
        (map['session_summary'] ?? 'Session delta imported.').toString().trim();

    final processedInboxIds = <String>[];
    final rawInboxIds = map['processed_inbox_ids'];
    if (rawInboxIds is List) {
      for (final id in rawInboxIds) {
        final s = id?.toString().trim() ?? '';
        if (s.isNotEmpty) processedInboxIds.add(s);
      }
    }

    final rawInterferences = map['interferences'];
    final hasInterferences =
        rawInterferences is List && rawInterferences.isNotEmpty;

    final rawLang = (map['language'] ?? map['target_language'])?.toString().trim();
    final resolvedTrackId = _resolveTrackId(
      rawTrackId: map['track_id']?.toString().trim(),
      rawLanguage: rawLang,
      hasInterferences: hasInterferences,
      tracks: tracks,
      fallbackTrackId: fallbackTrackId,
    );

    final promotions = <PromotionDraft>[];
    final rawPromotions = map['promotions'];
    if (rawPromotions is List) {
      for (final item in rawPromotions) {
        if (item is! Map) continue;
        final p = Map<String, dynamic>.from(item);
        final canonical = normalizeCanonical((p['canonical'] ?? '').toString());
        if (canonical.isEmpty) continue;
        promotions.add(
          PromotionDraft(
            canonical: canonical,
            userExample: (p['user_example'] ?? '').toString().trim(),
          ),
        );
      }
    }

    final newItems = <NewItemDraft>[];
    final rawNewItems = map['new_items'];
    if (rawNewItems is List) {
      for (final item in rawNewItems) {
        if (item is! Map) continue;
        final n = Map<String, dynamic>.from(item);
        final canonicalRaw = (n['canonical'] ?? '').toString().trim();
        if (canonicalRaw.isEmpty) continue;
        final canonical = normalizeCanonical(canonicalRaw);
        final displayChunk =
            (n['display_chunk'] ?? canonicalRaw).toString().trim();
        final contextSentence =
            (n['context_sentence'] ?? '').toString().trim();
        final note = (n['note'] ?? '').toString().trim();
        final basePhrasing = _optionalString(n['base_phrasing'] ?? n['b2_original']);
        final translation = _optionalString(n['translation']);
        final pronunciation = _optionalString(n['pronunciation']);
        final initialState = normalizeStateAlias(n['initial_state']?.toString());

        final cloze = _parseCloze(
          n['cloze_card'],
          fallbackSentence: contextSentence,
          fallbackAnswer: displayChunk,
          fallbackHint: translation ?? note,
        );

        newItems.add(
          NewItemDraft(
            canonical: canonical,
            displayChunk: displayChunk.isEmpty ? canonical : displayChunk,
            translation: translation,
            pronunciation: pronunciation,
            category: _normalizeCategory(n['category']?.toString()),
            register: _normalizeRegister(n['register']?.toString()),
            initialState:
                initialState == 'unknown' ? 'unknown' : 'passive_recognized',
            basePhrasing: basePhrasing,
            contextSentence: contextSentence,
            note: note,
            cloze: cloze,
          ),
        );
      }
    }

    final interferences = <InterferenceDraft>[];
    if (rawInterferences is List) {
      for (final item in rawInterferences) {
        if (item is! Map) continue;
        final inf = Map<String, dynamic>.from(item);
        final canonicalRaw =
            (inf['canonical'] ?? inf['natural_target'] ?? inf['natural_it'] ?? '')
                .toString()
                .trim();
        if (canonicalRaw.isEmpty) continue;
        final canonical = normalizeCanonical(canonicalRaw);
        final naturalTarget =
            (inf['natural_target'] ?? inf['natural_it'] ?? canonicalRaw)
                .toString()
                .trim();
        final sourceTransfer =
            (inf['source_transfer'] ?? inf['ro_source'] ?? 'L1 transfer')
                .toString()
                .trim();
        final userSaid = (inf['user_said'] ?? '').toString().trim();
        final note = (inf['note'] ?? '').toString().trim();
        final translation = _optionalString(inf['translation']);
        final pronunciation = _optionalString(inf['pronunciation']);
        final type = _normalizeInterferenceType(inf['type']?.toString());

        final cloze = _parseCloze(
          inf['cloze_card'],
          fallbackSentence: naturalTarget,
          fallbackAnswer: naturalTarget,
          fallbackHint: sourceTransfer,
        );

        interferences.add(
          InterferenceDraft(
            canonical: canonical,
            type: type,
            sourceTransfer: sourceTransfer,
            userSaid: userSaid,
            naturalTarget: naturalTarget,
            translation: translation,
            pronunciation: pronunciation,
            note: note,
            cloze: cloze,
          ),
        );
      }
    }

    final grammarPromotions = <GrammarPromotionDraft>[];
    final rawGrammarPromotions = map['grammar_promotions'];
    if (rawGrammarPromotions is List) {
      for (final item in rawGrammarPromotions) {
        if (item is! Map) continue;
        final gp = Map<String, dynamic>.from(item);
        final canonical = normalizeCanonical((gp['canonical'] ?? '').toString());
        if (canonical.isEmpty) continue;
        grammarPromotions.add(
          GrammarPromotionDraft(
            canonical: canonical,
            userExample: (gp['user_example'] ?? '').toString().trim(),
          ),
        );
      }
    }

    final grammarUpdates = <GrammarTopicDraft>[];
    final rawGrammarUpdates = map['grammar_updates'];
    if (rawGrammarUpdates is List) {
      for (final item in rawGrammarUpdates) {
        if (item is! Map) continue;
        final g = Map<String, dynamic>.from(item);
        final canonicalRaw = (g['canonical'] ?? g['title'] ?? '').toString().trim();
        if (canonicalRaw.isEmpty) continue;
        final canonical = normalizeCanonical(
          canonicalRaw.replaceAll(RegExp(r'\s+'), '_'),
        );
        final title = (g['title'] ?? canonicalRaw).toString().trim();
        final cefr = (g['cefr_level'] ?? g['level'] ?? '').toString().trim().toUpperCase();
        final category = _normalizeGrammarCategory(g['category']?.toString());
        final state = GrammarState.fromDb(g['state']?.toString()).dbValue;
        final formula = (g['formula'] ?? '').toString().trim();
        final summary = (g['summary'] ?? '').toString().trim();
        final contrastNote = (g['contrast_note'] ?? '').toString().trim();

        final examples = <GrammarExampleDraft>[];
        final rawExamples = g['examples'];
        if (rawExamples is List) {
          for (final ex in rawExamples) {
            if (ex is! Map) continue;
            final em = Map<String, dynamic>.from(ex);
            final sentence = (em['sentence'] ?? '').toString().trim();
            if (sentence.isEmpty) continue;
            final rawKind = (em['kind'] ?? 'correct').toString().trim().toLowerCase();
            final kind = (rawKind == 'contrast' || rawKind == 'user_produced')
                ? rawKind
                : 'correct';
            examples.add(
              GrammarExampleDraft(
                kind: kind,
                sentence: sentence,
                wrongSentence: _optionalString(em['wrong_sentence']),
                translation: _optionalString(em['translation']),
                pronunciation: _optionalString(em['pronunciation']),
                note: (em['note'] ?? '').toString().trim(),
              ),
            );
          }
        }

        final drills = <GrammarDrillDraft>[];
        final rawDrills = g['drill_cards'];
        if (rawDrills is List) {
          for (final dr in rawDrills) {
            if (dr is! Map) continue;
            final dm = Map<String, dynamic>.from(dr);
            final prompt = (dm['prompt'] ?? '').toString().trim();
            final answer = (dm['answer'] ?? '').toString().trim();
            if (prompt.isEmpty || answer.isEmpty) continue;
            final exType = GrammarExerciseType.fromDb(
              dm['exercise_type']?.toString(),
            ).dbValue;
            drills.add(
              GrammarDrillDraft(
                exerciseType: exType,
                prompt: (exType == 'cloze' && !prompt.contains('_____'))
                    ? _blankOut(prompt, answer)
                    : prompt,
                cue: (dm['cue'] ?? dm['hint'] ?? '').toString().trim(),
                answer: answer,
                pronunciation: _optionalString(dm['pronunciation']),
                translation: _optionalString(dm['translation']),
                explanation: (dm['explanation'] ?? dm['note'] ?? '').toString().trim(),
              ),
            );
          }
        }

        grammarUpdates.add(
          GrammarTopicDraft(
            canonical: canonical,
            title: title.isEmpty ? canonical : title,
            cefrLevel: cefr,
            category: category,
            state: state,
            formula: formula,
            summary: summary,
            contrastNote: contrastNote,
            examples: examples,
            drillCards: drills,
          ),
        );
      }
    }

    if (promotions.isEmpty &&
        newItems.isEmpty &&
        interferences.isEmpty &&
        grammarPromotions.isEmpty &&
        grammarUpdates.isEmpty &&
        processedInboxIds.isEmpty) {
      return const DeltaParseResult.err(
        'JSON parsed, but contained no promotions, new items, interferences, grammar updates, or inbox IDs.',
      );
    }

    return DeltaParseResult.ok(
      SessionDelta(
        schemaVersion: schemaVersion,
        trackId: resolvedTrackId,
        languageHint: _optionalString(rawLang),
        sessionSummary: summary,
        processedInboxIds: processedInboxIds,
        promotions: promotions,
        newItems: newItems,
        interferences: interferences,
        grammarPromotions: grammarPromotions,
        grammarUpdates: grammarUpdates,
      ),
      wasAutoRepaired: wasAutoRepaired,
    );
  }

  static String _resolveTrackId({
    required String? rawTrackId,
    required String? rawLanguage,
    required bool hasInterferences,
    required List<LanguageTrack> tracks,
    required String? fallbackTrackId,
  }) {
    if (tracks.isEmpty) {
      return (rawTrackId?.isNotEmpty ?? false)
          ? rawTrackId!
          : (fallbackTrackId?.isNotEmpty ?? false)
              ? fallbackTrackId!
              : 'default';
    }

    // 1) Exact track_id match
    if (rawTrackId != null && rawTrackId.isNotEmpty) {
      final normId = rawTrackId.toLowerCase();
      for (final t in tracks) {
        if (t.id.toLowerCase() == normId) return t.id;
      }
    }

    // 2) Match by language code or name
    if (rawLanguage != null && rawLanguage.isNotEmpty) {
      final catalogMatch = LanguageCatalog.matchByNameOrCode(rawLanguage);
      final targetCode = (catalogMatch?.code ?? rawLanguage).toLowerCase();
      final langMatches = tracks
          .where((t) =>
              t.targetLangCode.toLowerCase() == targetCode ||
              t.targetLangName.toLowerCase() == rawLanguage.toLowerCase())
          .toList();
      if (langMatches.length == 1) return langMatches.first.id;
      if (langMatches.length > 1) {
        if (hasInterferences) {
          final infMatches =
              langMatches.where((t) => t.trackInterference).toList();
          if (infMatches.length == 1) return infMatches.first.id;
        }
        if (fallbackTrackId != null &&
            langMatches.any((t) => t.id == fallbackTrackId)) {
          return fallbackTrackId;
        }
        return langMatches.first.id;
      }
    }

    // 3) Single interference-enabled track fallback when interferences exist
    if (hasInterferences) {
      final infTracks = tracks.where((t) => t.trackInterference).toList();
      if (infTracks.length == 1) return infTracks.first.id;
    }

    // 4) Fallback active track or first available track
    if (fallbackTrackId != null &&
        tracks.any((t) => t.id == fallbackTrackId)) {
      return fallbackTrackId;
    }
    return tracks.first.id;
  }

  static String? _optionalString(Object? raw) {
    final s = raw?.toString().trim();
    if (s == null || s.isEmpty || s.toLowerCase() == 'null') return null;
    return s;
  }

  static String _stripInvisibleAndFences(String raw) {
    return raw
        .replaceAll(RegExp(r'[\uFEFF\u200B\u200C\u200D]'), '')
        .replaceAll(RegExp(r'```(?:json|JSON)?'), '')
        .replaceAll('```', '');
  }

  static String? _extractCandidateSlice(String raw) {
    final cleaned = _stripInvisibleAndFences(raw).trim();
    if (cleaned.isEmpty) return null;

    final firstBrace = cleaned.indexOf('{');
    final lastBrace = cleaned.lastIndexOf('}');
    final keyMatch = RegExp(
      r'"?(?:schema_version|track_id|language|session_summary|processed_inbox_ids|promotions|new_items|interferences|grammar_promotions|grammar_updates)"?\s*:',
    ).firstMatch(cleaned);

    if (keyMatch != null && (firstBrace == -1 || keyMatch.start < firstBrace)) {
      final tail = lastBrace > keyMatch.start
          ? cleaned.substring(keyMatch.start, lastBrace + 1)
          : '${cleaned.substring(keyMatch.start)}\n}';
      return '{\n$tail';
    }

    if (firstBrace == -1) return null;
    if (lastBrace > firstBrace) {
      return cleaned.substring(firstBrace, lastBrace + 1);
    }
    return '${cleaned.substring(firstBrace)}\n}';
  }

  static String _repairMalformedJson(String input) {
    var s = input.replaceAll(RegExp(r'[\u201C\u201D\u201E\u00AB\u00BB]'), '"');
    s = s.replaceAll(RegExp(r'^\s*//.*$', multiLine: true), '');

    s = s.replaceAllMapped(
      RegExp(r'([\{\,\n]\s*)([a-zA-Z_][a-zA-Z0-9_]*)"(\s*:)'),
      (m) => '${m[1]}"${m[2]}"${m[3]}',
    );
    s = s.replaceAllMapped(
      RegExp(r'([\{\,\n]\s*)([a-zA-Z_][a-zA-Z0-9_]*)(\s*:)'),
      (m) => '${m[1]}"${m[2]}"${m[3]}',
    );

    s = s.replaceAllMapped(
      RegExp(
        r'("(?:language|track_id|schema_version|base_phrasing|b2_original|translation|pronunciation|source_transfer|natural_target|note|register|category|initial_state|type|cefr_level|formula|summary|contrast_note|exercise_type|wrong_sentence)"\s*:\s*)(?=,|\r?\n\s*"|\})',
      ),
      (m) => '${m[1]}null',
    );

    s = s.replaceAllMapped(
      RegExp(
        r'([\{\,\n]\s*"[a-zA-Z_][a-zA-Z0-9_]*"\s*:\s*)([^"\[\{\s][^"\r\n,\}\]]*)"(\s*[,\}\]])',
      ),
      (m) => '${m[1]}"${m[2]}"${m[3]}',
    );

    s = s.replaceAllMapped(
      RegExp(
        r'("(?:schema_version|track_id|language|category|register|initial_state|type|cefr_level|exercise_type)"\s*:\s*"[^"\r\n,\}\]]+)(?=\s*(?:,|\r?\n|\}))',
      ),
      (m) => '${m[1]}"',
    );

    s = s.replaceAllMapped(
      RegExp(
        r'("language"\s*:\s*)([a-z]{2})\b',
        caseSensitive: false,
      ),
      (m) => '${m[1]}"${m[2]!.toLowerCase()}"',
    );

    s = s.replaceAllMapped(
      RegExp(
        r'("\s*|null|true|false|\d|\}|\])\r?\n(\s*"[a-zA-Z_][a-zA-Z0-9_]*"\s*:)'),
      (m) => '${m[1]},\n${m[2]}',
    );

    s = s.replaceAllMapped(RegExp(r',(\s*[\}\]])'), (m) => m[1]!);

    return _balanceClosingDelimiters(s);
  }

  static String _balanceClosingDelimiters(String input) {
    final stack = <String>[];
    var inString = false;
    var escaped = false;

    for (var i = 0; i < input.length; i++) {
      final ch = input[i];
      if (inString) {
        if (escaped) {
          escaped = false;
        } else if (ch == r'\') {
          escaped = true;
        } else if (ch == '"') {
          inString = false;
        }
        continue;
      }
      if (ch == '"') {
        inString = true;
      } else if (ch == '{') {
        stack.add('}');
      } else if (ch == '[') {
        stack.add(']');
      } else if ((ch == '}' || ch == ']') && stack.isNotEmpty) {
        if (stack.last == ch) stack.removeLast();
      }
    }

    if (stack.isEmpty) return input;
    final buf = StringBuffer(input);
    if (inString) buf.write('"');
    for (final closer in stack.reversed) {
      buf.write(closer);
    }
    return buf.toString();
  }

  static ClozeDraft _parseCloze(
    Object? raw, {
    required String fallbackSentence,
    required String fallbackAnswer,
    required String fallbackHint,
  }) {
    if (raw is Map) {
      final c = Map<String, dynamic>.from(raw);
      final prompt = (c['prompt'] ?? '').toString().trim();
      final answer = (c['answer'] ?? '').toString().trim();
      final hint = (c['hint'] ?? '').toString().trim();
      if (prompt.isNotEmpty && answer.isNotEmpty) {
        return ClozeDraft(
          prompt: prompt.contains('_____') ? prompt : _blankOut(prompt, answer),
          answer: answer,
          hint: hint.isNotEmpty ? hint : fallbackHint,
        );
      }
    }
    final cleanAnswer = fallbackAnswer.replaceAll(RegExp(r'\[.*?\]'), '').trim();
    final safeAnswer = cleanAnswer.isEmpty ? fallbackAnswer : cleanAnswer;
    final generatedPrompt = fallbackSentence.isEmpty
        ? 'Complete the expression: _____.'
        : _blankOut(fallbackSentence, safeAnswer);
    return ClozeDraft(
      prompt: generatedPrompt,
      answer: safeAnswer,
      hint: fallbackHint.length > 64
          ? '${fallbackHint.substring(0, 61)}...'
          : fallbackHint,
    );
  }

  static String _blankOut(String sentence, String answer) {
    final idx = sentence.toLowerCase().indexOf(answer.toLowerCase());
    if (idx >= 0) {
      return '${sentence.substring(0, idx)}_____${sentence.substring(idx + answer.length)}';
    }
    return '$sentence (_____)';
  }

  static String _normalizeCategory(String? raw) {
    final cleaned = (raw ?? '')
        .trim()
        .toLowerCase()
        .split('·')
        .first
        .trim()
        .replaceAll(' ', '_');
    if (cleaned == 'vocab_adult') return 'core_vocab';
    if (cleaned == 'grammar_structure') return 'grammar_pattern';
    if (LanguageCatalog.allCategories.contains(cleaned)) return cleaned;
    return 'collocation';
  }

  static String _normalizeRegister(String? raw) {
    final cleaned = (raw ?? '').trim().toLowerCase();
    return LanguageCatalog.registers.contains(cleaned) ? cleaned : 'neutral';
  }

  static String _normalizeInterferenceType(String? raw) {
    final cleaned = (raw ?? '').trim().toLowerCase().replaceAll(' ', '_');
    if (cleaned == 'falso_amico') return 'false_friend';
    if (LanguageCatalog.interferenceTypes.contains(cleaned)) return cleaned;
    return 'preposition';
  }

  static String _normalizeGrammarCategory(String? raw) {
    final cleaned = (raw ?? '').trim().toLowerCase().replaceAll(' ', '_');
    if (LanguageCatalog.grammarCategories.contains(cleaned)) return cleaned;
    return 'structure';
  }
}
