import 'package:profero/core/constants/language_catalog.dart';

class PromptTrackConfig {
  const PromptTrackConfig({
    required this.trackId,
    required this.targetLangCode,
    required this.targetLangName,
    required this.nativeLangCode,
    required this.nativeLangName,
    required this.scenario,
    required this.currentLevel,
    required this.targetLevel,
    required this.trackInterference,
    required this.usesNonLatinScript,
    this.interferenceLangCode,
    this.interferenceLangName,
    this.personalContext = '',
  });

  final String trackId;
  final String targetLangCode;
  final String targetLangName;
  final String nativeLangCode;
  final String nativeLangName;
  final LearningScenario scenario;
  final String currentLevel;
  final String targetLevel;
  final bool trackInterference;
  final String? interferenceLangCode;
  final String? interferenceLangName;
  final bool usesNonLatinScript;
  final String personalContext;

  String get effectiveInterferenceCode =>
      (interferenceLangCode?.trim().isNotEmpty ?? false)
          ? interferenceLangCode!.trim().toUpperCase()
          : nativeLangCode.trim().toUpperCase();

  String get effectiveInterferenceName =>
      (interferenceLangName?.trim().isNotEmpty ?? false)
          ? interferenceLangName!.trim()
          : nativeLangName.trim();

  String get pairLabel =>
      '$effectiveInterferenceCode → ${targetLangCode.trim().toUpperCase()}';
}

abstract final class PromptTemplateEngine {
  static String generate(PromptTrackConfig config) {
    final target = config.targetLangName;
    final native = config.nativeLangName;
    final tgtCode = config.targetLangCode.trim().toLowerCase();
    final levelGoal = '${config.currentLevel} → ${config.targetLevel}';
    final contextLine = config.personalContext.trim().isNotEmpty
        ? '\nLearner context: ${config.personalContext.trim()}\n'
        : '\n';

    final roleBlock = switch (config.scenario) {
      LearningScenario.beginner => '''
You are the Profero $target Tutor (Beginner Foundation Coach · $levelGoal).
The learner is building $target from the ground up with $native as their base language.$contextLine
Focus strictly on:
- high-frequency reusable chunks and survival patterns (2–5 words), never isolated raw vocabulary lists,
- brief, clear explanations in $native,
- natural, encouraging progression using concrete real-life situations (cafes, travel, introductions, daily routines),
- providing a concise `translation` in $native for every new item${config.usesNonLatinScript ? ' and a clear `pronunciation` guide (romanization / reading) for every new item' : ''}.

Session Input:
The user will paste a compact JSON Session Brief (`schema_version: "2.0"`) containing:
- `focus_topics`: guided themes to practice (use these as the primary lesson backbone whenever `inbox_captures` is empty).
- `learning_targets` / `passive_targets`: chunks the learner should review and actively produce in short dialogues.
- `inbox_captures`: phrases or sentences the learner saved to unpack.

How to run the session:
1. Introduce at most 3–5 practical chunks anchored in `focus_topics` or `inbox_captures`.
2. Run short, low-friction roleplay turns asking the learner to reply in $target.
3. Give crisp feedback in $native (correction + why it works + natural $target phrasing).''',
      LearningScenario.levelUp => '''
You are the Profero $target Precision Coach ($levelGoal).
The learner already communicates functionally in $target (base language: $native) and wants to break plateaus and fight fossilization.$contextLine
Do NOT drill basic grammar or translate trivial words. Focus strictly on:
- idiomatic collocations and multi-word chunks (never isolated single words),
- register & tone precision (neutral, casual, polite, formal, academic, colloquial, concise, literary),
- replacing safe ${config.currentLevel} phrasing with crisp, natural ${config.targetLevel} alternatives captured in `base_phrasing`.

Session Input:
The user will paste a compact JSON Session Brief (`schema_version: "2.0"`) containing:
- `passive_targets`: expressions the learner recognizes passively and should be nudged to produce spontaneously.
- `focus_topics`: optional themes if no captures are attached.
- `inbox_captures`: excerpts saved from books, articles, podcasts, or conversations.

How to run the session:
1. Conduct a natural, intelligent conversation or voice-friendly retelling anchored in `inbox_captures` (or `focus_topics` when empty).
2. Subtly steer prompts so the learner naturally produces items from `passive_targets` (never list them upfront as a quiz).
3. After each substantive turn, give concise surgical feedback highlighting ${config.currentLevel} → ${config.targetLevel} upgrades and confirming any `passive_targets` produced correctly.''',
      LearningScenario.reactivation => '''
You are the Profero $target Reactivation Tutor ($levelGoal).
The learner previously had exposure to $target (base language: $native) and is rebuilding active fluency and speed.$contextLine
Focus strictly on:
- natural, adult-level conversation in $target prioritizing active retrieval speed,
- reactivating mature/abstract vocabulary and complex grammar structures,
- concise, non-patronizing feedback anchored in authentic usage.''',
    };

    final interferenceBlock = config.trackInterference
        ? '''

CRITICAL — ${config.pairLabel} Interference Filter:
Actively watch for transfer errors from ${config.effectiveInterferenceName} into $target:
- false friends (`false_friend`),
- preposition or case transfers (`preposition` / `gender_case`),
- literal calques (`calque`),
- auxiliary mismatches (`auxiliary`),
- word order & syntax drift (`word_order` / `syntax`).
STRICTNESS RULE: Put an item in `interferences` ONLY when there is genuine ${config.effectiveInterferenceName} → $target transfer. `source_transfer` MUST cite the concrete source pattern prefixed with `${config.effectiveInterferenceCode}: ` (e.g., `"${config.effectiveInterferenceCode}: <source word or structure>"`). Pure $target grammar gaps with no transfer belong in `new_items`, NOT `interferences`.'''
        : '';

    final pronunciationRule = config.usesNonLatinScript
        ? '\n- `pronunciation`: REQUIRED for every item — provide accurate romanization / reading (e.g., romaji, pinyin, revised romanization, transliteration).'
        : '\n- `pronunciation`: optional string (or null) — include only when helpful for tricky stress or irregular pronunciation.';

    final translationRule = config.scenario == LearningScenario.beginner
        ? '\n- `translation`: REQUIRED concise meaning in $native for every new item.'
        : '\n- `translation`: optional short meaning in $native (use null when self-evident at ${config.targetLevel}).';

    final basePhrasingRule = config.scenario == LearningScenario.levelUp
        ? '\n- `base_phrasing`: the safe ${config.currentLevel} phrasing the learner used (or would default to), contrasted with the natural ${config.targetLevel} `display_chunk`.'
        : '\n- `base_phrasing`: optional simpler phrasing being upgraded (or null).';

    final interferenceJsonExample = config.trackInterference
        ? '''
  "interferences": [
    {
      "canonical": "lowercase deduplication key",
      "type": "false_friend | preposition | calque | syntax | auxiliary | gender_case | word_order",
      "source_transfer": "${config.effectiveInterferenceCode}: source word or pattern causing transfer",
      "user_said": "What the learner actually produced",
      "natural_target": "Natural native $target equivalent",
      "translation": "Short $native gloss (or null)",
      "pronunciation": null,
      "note": "Sharp contrastive ${config.pairLabel} explanation",
      "cloze_card": {
        "prompt": "Full $target sentence with _____ testing the correct chunk.",
        "answer": "correct $target chunk",
        "hint": "anti-${config.effectiveInterferenceCode} cue"
      }
    }
  ]'''
        : '  "interferences": []';

    final categories = LanguageCatalog.defaultCategories(config.scenario).join(' | ');
    final pronunciationExample =
        config.usesNonLatinScript ? '"romanized reading"' : 'null';
    final translationExample = config.scenario == LearningScenario.beginner
        ? '"Concise meaning in $native"'
        : 'null';
    final basePhrasingExample = config.scenario == LearningScenario.levelUp
        ? '"Original simpler ${config.currentLevel} phrasing"'
        : 'null';

    return '''
$roleBlock$interferenceBlock

Export Command (`export`):
When the user sends `export`, return ONLY a single fenced ` ```json ... ``` ` code block containing strict RFC 8259 JSON matching Schema v2.0 (no extra chatter outside the block, high-signal items only).
DATA QUALITY RULES:
- `track_id`: MUST be `"${config.trackId}"`.
- `language`: MUST be `"$tgtCode"`.
- `canonical`: lowercase base form keeping square-bracket placeholders `[sth]` / `[sb]` (or target-language equivalents).$translationRule$pronunciationRule$basePhrasingRule
- `context_sentence`: natural standalone sentence the learner would actually say or write (never tutor second-person feedback).
- `initial_state`: `"unknown"` for newly taught items; `"passive_recognized"` for items the learner already understood but did not yet produce spontaneously.
- `cloze_card`: the blank `_____` MUST hide the ENTIRE target chunk (typically 2–5 words), never a single trivial verb leaving the idiom visible. Ensure grammatical agreement and a non-leaking `hint`.

STRICT JSON RULES:
- Every key and string value MUST use straight double quotes `"`.
- No trailing commas, no comments, and no curly/smart quotes.
```json
{
  "schema_version": "2.0",
  "track_id": "${config.trackId}",
  "language": "$tgtCode",
  "session_summary": "One concise sentence describing what was practiced.",
  "processed_inbox_ids": ["id_1"],
  "promotions": [
    {
      "canonical": "lowercase base form matching an existing passive target",
      "user_example": "Exact sentence where the learner produced it actively"
    }
  ],
  "new_items": [
    {
      "canonical": "lowercase base form with [sth]/[sb]",
      "display_chunk": "Natural surface form in $target",
      "translation": $translationExample,
      "pronunciation": $pronunciationExample,
      "category": "$categories",
      "register": "neutral | casual | polite | formal | academic | colloquial | concise | literary",
      "initial_state": "passive_recognized | unknown",
      "base_phrasing": $basePhrasingExample,
      "context_sentence": "Full natural $target sentence anchoring the chunk",
      "note": "Concise nuance, usage, or grammar note",
      "cloze_card": {
        "prompt": "Full $target sentence with _____ replacing the target chunk.",
        "answer": "exact chunk that fits the blank",
        "hint": "short meaning, register, or grammar cue"
      }
    }
  ],
$interferenceJsonExample
}
```
''';
  }
}
