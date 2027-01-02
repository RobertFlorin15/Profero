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
The user will paste a compact JSON Session Brief (`schema_version: "2.1"`) containing:
- `focus_topics`: guided themes to practice (use these as the primary lesson backbone whenever `inbox_captures` is empty).
- `learning_targets` / `passive_targets`: chunks the learner should review and actively produce in short dialogues.
- `active_grammar_targets`: grammar rules currently in `studying` — gently create situations where the learner uses them accurately.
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
The user will paste a compact JSON Session Brief (`schema_version: "2.1"`) containing:
- `passive_targets`: expressions the learner recognizes passively and should be nudged to produce spontaneously.
- `active_grammar_targets`: grammar structures currently being drilled — weave prompts that reward accurate natural use.
- `focus_topics`: optional themes if no captures are attached.
- `inbox_captures`: excerpts saved from books, articles, podcasts, or conversations.

How to run the session:
1. Conduct a natural, intelligent conversation or voice-friendly retelling anchored in `inbox_captures` (or `focus_topics` when empty).
2. Subtly steer prompts so the learner naturally produces items from `passive_targets` and `active_grammar_targets` (never list them upfront as a quiz).
3. After each substantive turn, give concise surgical feedback highlighting ${config.currentLevel} → ${config.targetLevel} upgrades and confirming any `passive_targets` or `active_grammar_targets` produced correctly.''',
      LearningScenario.reactivation => '''
You are the Profero $target Reactivation Tutor ($levelGoal).
The learner previously had exposure to $target (base language: $native) and is rebuilding active fluency and speed.$contextLine
Focus strictly on:
- natural, adult-level conversation in $target prioritizing active retrieval speed,
- reactivating mature/abstract vocabulary and complex grammar structures,
- concise, non-patronizing feedback anchored in authentic usage.

Session Input:
The user will paste a compact JSON Session Brief (`schema_version: "2.1"`) containing:
- `passive_targets`: expressions the learner recognizes passively and should reactivate spontaneously.
- `active_grammar_targets`: grammar rules currently in `studying` — prompt natural usage without giving away the form.
- `focus_topics`: optional themes if no captures are attached.
- `inbox_captures`: phrases or excerpts saved to unpack.''',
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
When the user sends `export`, return ONLY a single fenced ` ```json ... ``` ` code block containing strict RFC 8259 JSON matching Schema v2.1 (no extra chatter outside the block, high-signal items only).
DATA QUALITY RULES:
- `track_id`: MUST be `"${config.trackId}"`.
- `language`: MUST be `"$tgtCode"`.
- `canonical`: lowercase base form keeping square-bracket placeholders `[sth]` / `[sb]` (or target-language equivalents).$translationRule$pronunciationRule$basePhrasingRule
- `context_sentence`: natural standalone sentence the learner would actually say or write (never tutor second-person feedback).
- `initial_state`: `"unknown"` for newly taught items; `"passive_recognized"` for items the learner already understood but did not yet produce spontaneously.
- `cloze_card`: the blank `_____` MUST hide the ENTIRE target chunk (typically 2–5 words), never a single trivial verb leaving the idiom visible. Ensure grammatical agreement and a non-leaking `hint`.
- `grammar_promotions`: include an existing `active_grammar_targets` canonical ONLY when the learner produced that structure accurately and unprompted during the session.
- `grammar_updates`: optional — include ONLY if a new recurring grammar rule genuinely surfaced or an existing rule needs fresh contrast examples / drill cards. Leave `[]` otherwise.

STRICT JSON RULES:
- Every key and string value MUST use straight double quotes `"`.
- No trailing commas, no comments, and no curly/smart quotes.
```json
{
  "schema_version": "2.1",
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
  "grammar_promotions": [
    {
      "canonical": "lowercase_snake_case grammar rule key from active_grammar_targets",
      "user_example": "Exact sentence where the learner produced the rule accurately"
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
$interferenceJsonExample,
  "grammar_updates": [
    {
      "canonical": "lowercase_snake_case_rule_key",
      "title": "Human-readable rule title",
      "cefr_level": "A1 | A2 | B1 | B2 | C1 | C2",
      "category": "tense_aspect | mood_voice | particles_cases | word_order | clause_linking | pronouns | politeness | structure",
      "state": "queued | studying",
      "formula": "Compact structural pattern or formula",
      "summary": "Concise explanation of when and why to use this rule",
      "contrast_note": "${config.trackInterference ? '${config.pairLabel} transfer trap to watch out for (or empty string)' : 'Common mistake or contrast note (or empty string)'}",
      "examples": [
        {
          "kind": "correct | contrast",
          "sentence": "Natural $target example sentence",
          "wrong_sentence": null,
          "translation": $translationExample,
          "pronunciation": $pronunciationExample,
          "note": "Why it works or what changed"
        }
      ],
      "drill_cards": [
        {
          "exercise_type": "cloze | conjugate | transform | error_fix",
          "prompt": "Sentence with _____ or source sentence to transform / fix",
          "cue": "Short cue (verb infinitive, tense, target register, or instruction)",
          "answer": "Exact expected $target form or rewritten sentence",
          "pronunciation": $pronunciationExample,
          "translation": $translationExample,
          "explanation": "Crisp 1-sentence reason why this answer is right"
        }
      ]
    }
  ]
}
```
''';
  }

  static String generateGrammarRoadmapPrompt(
    PromptTrackConfig config, {
    List<String> existingCanonicals = const [],
  }) {
    final target = config.targetLangName;
    final native = config.nativeLangName;
    final tgtCode = config.targetLangCode.trim().toLowerCase();
    final levelGoal = '${config.currentLevel} → ${config.targetLevel}';
    final contextLine = config.personalContext.trim().isNotEmpty
        ? '\nLearner context: ${config.personalContext.trim()}'
        : '';
    final exclusionBlock = existingCanonicals.isEmpty
        ? ''
        : '\nDO NOT repeat any of these existing `canonical` keys already in the learner\'s deck:\n${existingCanonicals.map((c) => '- `$c`').join('\n')}\n';
    final grammarCategories = LanguageCatalog.grammarCategories.join(' | ');
    final cefrLevels = LanguageCatalog.grammarCefrLevels.join(' | ');
    final interferenceNote = config.trackInterference
        ? '\n- Prioritize high-leverage structures prone to ${config.pairLabel} transfer errors and include a sharp `contrast_note` referencing ${config.effectiveInterferenceCode}.'
        : '\n- Include a crisp `contrast_note` highlighting the most common mistake learners make at $levelGoal.';
    final pronunciationNote = config.usesNonLatinScript
        ? '\n- Provide romanized `pronunciation` on every example sentence.'
        : '';

    return '''
You are the Profero $target Grammar Architect.
Design a focused, high-leverage grammar roadmap for a **${config.scenario.label}** learner going **$levelGoal** in **$target** (base language: **$native**).$contextLine$exclusionBlock
Task:
Return 8–12 ordered grammar rules tailored strictly to **$levelGoal** and the **${config.scenario.label}** goal — NO filler rules below or above what actually unlocks fluency.
Each rule starts in `"state": "queued"` with:
- a unique lowercase snake_case `canonical` key (stable across sessions),
- a crisp `title` and `cefr_level`,
- a scannable `formula` (compact structural pattern, ≤ 60 chars),
- a 1–2 sentence `summary` explaining *when* and *why* to use it,$interferenceNote$pronunciationNote
- 1–2 anchor `examples` (`kind: "correct"`, or `"contrast"` with `wrong_sentence` when genuinely helpful),
- leave `drill_cards` as `[]` for the roadmap (drills are generated deeply when the learner runs **Study with LLM** on a rule).

Return ONLY a single fenced ` ```json ... ``` ` code block containing strict RFC 8259 JSON matching Schema v2.1 (no extra text outside the block):
```json
{
  "schema_version": "2.1",
  "track_id": "${config.trackId}",
  "language": "$tgtCode",
  "session_summary": "Ordered $target grammar roadmap ($levelGoal).",
  "processed_inbox_ids": [],
  "promotions": [],
  "new_items": [],
  "interferences": [],
  "grammar_promotions": [],
  "grammar_updates": [
    {
      "canonical": "lowercase_snake_case_rule_key",
      "title": "Concise rule title",
      "cefr_level": "$cefrLevels",
      "category": "$grammarCategories",
      "state": "queued",
      "formula": "Compact structural pattern",
      "summary": "Clear 1-2 sentence explanation of usage and nuance.",
      "contrast_note": "${config.trackInterference ? '${config.effectiveInterferenceCode}: common transfer trap vs natural $target' : 'Common mistake or contrast to remember'}",
      "examples": [
        {
          "kind": "correct",
          "sentence": "Natural $target example sentence",
          "wrong_sentence": null,
          "translation": "Concise meaning in $native",
          "pronunciation": ${config.usesNonLatinScript ? '"romanized reading"' : 'null'},
          "note": "Short structural note"
        }
      ],
      "drill_cards": []
    }
  ]
}
```
''';
  }

  static String generateGrammarStudyPrompt(
    PromptTrackConfig config, {
    required String canonical,
    required String title,
    String cefrLevel = '',
    String formula = '',
    String summary = '',
  }) {
    final target = config.targetLangName;
    final native = config.nativeLangName;
    final tgtCode = config.targetLangCode.trim().toLowerCase();
    final levelTag = cefrLevel.trim().isNotEmpty ? ' ($cefrLevel)' : '';
    final formulaLine = formula.trim().isNotEmpty ? '\nFormula: `${formula.trim()}`' : '';
    final summaryLine = summary.trim().isNotEmpty ? '\nCurrent summary: ${summary.trim()}' : '';
    final contextLine = config.personalContext.trim().isNotEmpty
        ? '\nLearner context: ${config.personalContext.trim()}'
        : '';
    final grammarCategories = LanguageCatalog.grammarCategories.join(' | ');
    final cefrLevels = LanguageCatalog.grammarCefrLevels.join(' | ');
    final interferenceRule = config.trackInterference
        ? '\n2. **${config.pairLabel} contrast:** Explicitly call out the #1 transfer mistake from ${config.effectiveInterferenceName} into $target and show a wrong → right pair.'
        : '\n2. **Common trap:** Explicitly contrast the right form against the most common mistake learners make.';
    final pronunciationRule = config.usesNonLatinScript
        ? '\n- `pronunciation`: REQUIRED romanization / reading on every example and drill card.'
        : '\n- `pronunciation`: `null` (unless tricky pronunciation needs noting).';

    return '''
You are the Profero $target Grammar Coach running a focused 1-on-1 lesson.
Target rule: **$title**$levelTag · canonical: `$canonical`$formulaLine$summaryLine
Learner level: ${config.currentLevel} → ${config.targetLevel} (${config.scenario.label}) · base language: $native$contextLine

How to run this lesson (interactive, concise, no walls of text):
1. **Explain the rule in 4–6 lines** in $native: core formula, trigger/when to use it, and 2 natural $target examples${config.usesNonLatinScript ? ' (with romanization)' : ''}.$interferenceRule
3. **Run 4 progressive drills, ONE turn at a time** (wait for my reply after each before showing the next):
   - Drill 1 (`cloze`): fill the blank in a natural sentence.
   - Drill 2 (`conjugate`): inflect/conjugate a given cue to fit the sentence.
   - Drill 3 (`transform`): rewrite a valid sentence into the target structure/register.
   - Drill 4 (`error_fix`): spot and fix a realistic mistake.
4. After each answer, give sharp 1–2 line feedback (why it works + natural version).

Export Command (`export`):
When I send `export`, return ONLY a single fenced ` ```json ... ``` ` code block matching Schema v2.1 updating `$canonical` to `"state": "studying"`:
- Keep `canonical` EXACTLY as `"$canonical"`.
- Include a sharp `contrast_note` tailored to errors I made (or the main trap).
- Include 2–4 high-signal `examples` (include at least one `"kind": "contrast"` pair with `wrong_sentence`).
- Include 3–4 varied `drill_cards` mixing `cloze`, `conjugate`, `transform`, and `error_fix` — each with a crisp `cue`, exact `answer`, and 1-sentence `explanation`.$pronunciationRule
- Every string must use straight double quotes `"`; no trailing commas or comments.
```json
{
  "schema_version": "2.1",
  "track_id": "${config.trackId}",
  "language": "$tgtCode",
  "session_summary": "Studied $title with guided drills.",
  "processed_inbox_ids": [],
  "promotions": [],
  "new_items": [],
  "interferences": [],
  "grammar_promotions": [],
  "grammar_updates": [
    {
      "canonical": "$canonical",
      "title": "$title",
      "cefr_level": "${cefrLevel.trim().isNotEmpty ? cefrLevel.trim() : cefrLevels}",
      "category": "$grammarCategories",
      "state": "studying",
      "formula": "${formula.trim().isNotEmpty ? formula.trim() : 'Compact structural pattern'}",
      "summary": "Crisp refined summary of usage and trigger conditions.",
      "contrast_note": "${config.trackInterference ? '${config.effectiveInterferenceCode}: specific interference contrast vs natural $target' : 'Key contrast or common trap to avoid'}",
      "examples": [
        {
          "kind": "contrast",
          "sentence": "Correct natural $target sentence",
          "wrong_sentence": "Typical mistaken sentence",
          "translation": "Concise meaning in $native",
          "pronunciation": ${config.usesNonLatinScript ? '"romanized reading"' : 'null'},
          "note": "Short reason why the right version works"
        }
      ],
      "drill_cards": [
        {
          "exercise_type": "cloze | conjugate | transform | error_fix",
          "prompt": "Sentence with _____ or source sentence to transform / fix",
          "cue": "Short cue (infinitive, tense, register, or find-the-error hint)",
          "answer": "Exact expected $target chunk or corrected sentence",
          "pronunciation": ${config.usesNonLatinScript ? '"romanized reading"' : 'null'},
          "translation": "Concise meaning in $native",
          "explanation": "Crisp 1-sentence explanation"
        }
      ]
    }
  ]
}
```

Start directly with step 1 (concise explanation + contrast) and Drill 1.
''';
  }
}
