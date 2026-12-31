import 'dart:convert';
import 'package:profero/core/utils/canonical_normalizer.dart';
import 'package:profero/domain/models/delta_models.dart';

/// Tolerant parser for LLM -> App JSON Schema v1.0 payloads.
/// Extracts JSON between the first '{' and last '}', ignoring chatter and markdown fences.
class DeltaParser {
  static bool looksLikeDeltaPayload(String raw) {
    final first = raw.indexOf('{');
    final last = raw.lastIndexOf('}');
    if (first == -1 || last <= first) return false;
    final slice = raw.substring(first, last + 1);
    return slice.contains('"schema_version"') &&
        (slice.contains('"new_items"') ||
            slice.contains('"promotions"') ||
            slice.contains('"interferences"') ||
            slice.contains('"session_summary"'));
  }

  static DeltaParseResult parse(String raw, {String fallbackLanguage = 'en'}) {
    final firstBrace = raw.indexOf('{');
    final lastBrace = raw.lastIndexOf('}');
    if (firstBrace == -1 || lastBrace == -1 || lastBrace <= firstBrace) {
      return const DeltaParseResult.err(
        'No JSON object found between { and }.',
      );
    }

    final jsonSlice = raw.substring(firstBrace, lastBrace + 1);
    Object? decoded;
    try {
      decoded = jsonDecode(jsonSlice);
    } on FormatException catch (e) {
      return DeltaParseResult.err('JSON syntax error: ${e.message}');
    }

    if (decoded is! Map) {
      return const DeltaParseResult.err('Parsed JSON payload must be an object.');
    }

    final map = Map<String, dynamic>.from(decoded);
    final schemaVersion = (map['schema_version'] ?? '1.0').toString();
    final rawLang = (map['language'] ?? fallbackLanguage).toString().trim().toLowerCase();
    final language = rawLang == 'it' ? 'it' : 'en';
    final summary = (map['session_summary'] ?? 'Session delta imported.').toString().trim();

    final processedInboxIds = <String>[];
    final rawInboxIds = map['processed_inbox_ids'];
    if (rawInboxIds is List) {
      for (final id in rawInboxIds) {
        final s = id?.toString().trim() ?? '';
        if (s.isNotEmpty) processedInboxIds.add(s);
      }
    }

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
        final displayChunk = (n['display_chunk'] ?? canonicalRaw).toString().trim();
        final contextSentence = (n['context_sentence'] ?? '').toString().trim();
        final note = (n['note'] ?? '').toString().trim();
        final rawB2 = n['b2_original']?.toString().trim();
        final b2Original = (rawB2 == null || rawB2.isEmpty) ? null : rawB2;
        final initialState = normalizeStateAlias(n['initial_state']?.toString());

        final cloze = _parseCloze(
          n['cloze_card'],
          fallbackSentence: contextSentence,
          fallbackAnswer: displayChunk,
          fallbackHint: note,
        );

        newItems.add(
          NewItemDraft(
            canonical: canonical,
            displayChunk: displayChunk.isEmpty ? canonical : displayChunk,
            category: _normalizeCategory(n['category']?.toString(), language),
            register: _normalizeRegister(n['register']?.toString()),
            initialState: initialState == 'unknown' ? 'unknown' : 'passive_recognized',
            b2Original: language == 'it' ? null : b2Original,
            contextSentence: contextSentence,
            note: note,
            cloze: cloze,
          ),
        );
      }
    }

    final interferences = <InterferenceDraft>[];
    final rawInterferences = map['interferences'];
    if (rawInterferences is List) {
      for (final item in rawInterferences) {
        if (item is! Map) continue;
        final inf = Map<String, dynamic>.from(item);
        final canonicalRaw = (inf['canonical'] ?? inf['natural_it'] ?? '').toString().trim();
        if (canonicalRaw.isEmpty) continue;
        final canonical = normalizeCanonical(canonicalRaw);
        final naturalIt = (inf['natural_it'] ?? canonicalRaw).toString().trim();
        final roSource = (inf['ro_source'] ?? 'RO transfer').toString().trim();
        final userSaid = (inf['user_said'] ?? '').toString().trim();
        final note = (inf['note'] ?? '').toString().trim();
        final type = _normalizeInterferenceType(inf['type']?.toString());

        final cloze = _parseCloze(
          inf['cloze_card'],
          fallbackSentence: naturalIt,
          fallbackAnswer: naturalIt,
          fallbackHint: roSource,
        );

        interferences.add(
          InterferenceDraft(
            canonical: canonical,
            type: type,
            roSource: roSource,
            userSaid: userSaid,
            naturalIt: naturalIt,
            note: note,
            cloze: cloze,
          ),
        );
      }
    }

    if (promotions.isEmpty &&
        newItems.isEmpty &&
        interferences.isEmpty &&
        processedInboxIds.isEmpty) {
      return const DeltaParseResult.err(
        'JSON parsed, but contained no promotions, new items, interferences, or inbox IDs.',
      );
    }

    return DeltaParseResult.ok(
      SessionDelta(
        schemaVersion: schemaVersion,
        language: language,
        sessionSummary: summary,
        processedInboxIds: processedInboxIds,
        promotions: promotions,
        newItems: newItems,
        interferences: interferences,
      ),
    );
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

  static String _normalizeCategory(String? raw, String language) {
    final cleaned = (raw ?? '')
        .trim()
        .toLowerCase()
        .split('·')
        .first
        .trim()
        .replaceAll(' ', '_');
    const known = {
      'collocation',
      'register_upgrade',
      'idiom',
      'discourse_marker',
      'syntax',
      'vocab_adult',
      'grammar_structure',
      'pronoun_particle',
    };
    if (known.contains(cleaned)) return cleaned;
    return language == 'it' ? 'vocab_adult' : 'collocation';
  }

  static String _normalizeRegister(String? raw) {
    final cleaned = (raw ?? '').trim().toLowerCase();
    const known = {
      'neutral',
      'formal',
      'academic',
      'colloquial',
      'concise',
      'literary',
    };
    return known.contains(cleaned) ? cleaned : 'neutral';
  }

  static String _normalizeInterferenceType(String? raw) {
    final cleaned = (raw ?? '').trim().toLowerCase().replaceAll(' ', '_');
    const known = {
      'falso_amico',
      'calque',
      'preposition',
      'syntax',
      'auxiliary',
    };
    return known.contains(cleaned) ? cleaned : 'preposition';
  }
}
