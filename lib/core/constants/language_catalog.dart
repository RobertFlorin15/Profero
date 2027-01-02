import 'dart:convert';

enum LearningScenario {
  beginner,
  levelUp,
  reactivation;

  String get dbValue => switch (this) {
        LearningScenario.beginner => 'beginner',
        LearningScenario.levelUp => 'level_up',
        LearningScenario.reactivation => 'reactivation',
      };

  static LearningScenario fromDb(String? raw) => switch ((raw ?? '').trim().toLowerCase()) {
        'beginner' || 'starter' || 'a0' => LearningScenario.beginner,
        'reactivation' || 'reactivate' || 'refresh' => LearningScenario.reactivation,
        _ => LearningScenario.levelUp,
      };

  String get label => switch (this) {
        LearningScenario.beginner => 'Beginner',
        LearningScenario.levelUp => 'Level Up',
        LearningScenario.reactivation => 'Reactivate',
      };

  String get shortTag => switch (this) {
        LearningScenario.beginner => 'Beginner',
        LearningScenario.levelUp => 'Level Up',
        LearningScenario.reactivation => 'Refresh',
      };

  String get description => switch (this) {
        LearningScenario.beginner => 'Core chunks, translations & guided topics',
        LearningScenario.levelUp => 'Register precision & phrasing upgrades',
        LearningScenario.reactivation => 'Retrieval speed & L1 interference radar',
      };

  String get heroMetricLabel => switch (this) {
        LearningScenario.reactivation => 'REACTIVATED · 30 DAYS',
        LearningScenario.beginner || LearningScenario.levelUp => 'ACTIVATED · 30 DAYS',
      };

  String get heatmapLabel => switch (this) {
        LearningScenario.beginner => 'BUILDING',
        LearningScenario.levelUp => 'CONSISTENT',
        LearningScenario.reactivation => 'REACTIVATING',
      };

  (String from, String to) get defaultLevels => switch (this) {
        LearningScenario.beginner => ('A0', 'A2'),
        LearningScenario.levelUp => ('B2', 'C1'),
        LearningScenario.reactivation => ('Rusty', 'Fluent'),
      };

  List<(String from, String to)> get levelRangePresets => switch (this) {
        LearningScenario.beginner => const [
            ('A0', 'A1'),
            ('A0', 'A2'),
            ('A1', 'A2'),
          ],
        LearningScenario.levelUp => const [
            ('A2', 'B1'),
            ('B1', 'B2'),
            ('B2', 'C1'),
            ('C1', 'C2'),
          ],
        LearningScenario.reactivation => const [
            ('Rusty', 'Fluent'),
            ('Passive', 'Active'),
            ('B1', 'C1'),
            ('B2', 'C1'),
          ],
      };

  bool get defaultTrackInterference => this == LearningScenario.reactivation;
}

enum GrammarState {
  queued,
  studying,
  applied;

  String get dbValue => name;

  static GrammarState fromDb(String? raw) =>
      switch ((raw ?? '').trim().toLowerCase()) {
        'studying' || 'active' || 'learning' => GrammarState.studying,
        'applied' || 'mastered' => GrammarState.applied,
        _ => GrammarState.queued,
      };

  String get shortLabel => switch (this) {
        GrammarState.queued => 'QUEUED',
        GrammarState.studying => 'STUDYING',
        GrammarState.applied => 'APPLIED',
      };

  String get displayLabel => switch (this) {
        GrammarState.queued => 'Queued',
        GrammarState.studying => 'Studying',
        GrammarState.applied => 'Applied',
      };
}

enum GrammarExerciseType {
  cloze,
  conjugate,
  transform,
  errorFix;

  String get dbValue => switch (this) {
        GrammarExerciseType.cloze => 'cloze',
        GrammarExerciseType.conjugate => 'conjugate',
        GrammarExerciseType.transform => 'transform',
        GrammarExerciseType.errorFix => 'error_fix',
      };

  static GrammarExerciseType fromDb(String? raw) =>
      switch ((raw ?? '').trim().toLowerCase()) {
        'conjugate' || 'conjugation' || 'inflect' => GrammarExerciseType.conjugate,
        'transform' || 'rewrite' || 'transformation' => GrammarExerciseType.transform,
        'error_fix' || 'errorfix' || 'correction' || 'fix' => GrammarExerciseType.errorFix,
        _ => GrammarExerciseType.cloze,
      };

  String get badgeLabel => switch (this) {
        GrammarExerciseType.cloze => 'CLOZE',
        GrammarExerciseType.conjugate => 'CONJUGATE',
        GrammarExerciseType.transform => 'TRANSFORM',
        GrammarExerciseType.errorFix => 'ERROR FIX',
      };
}

enum PreferredLlm {
  gemini,
  chatgpt,
  claude;

  String get dbValue => name;

  String get displayName => switch (this) {
        PreferredLlm.gemini => 'Gemini',
        PreferredLlm.chatgpt => 'ChatGPT',
        PreferredLlm.claude => 'Claude',
      };

  String get openButtonLabel => 'Open $displayName';

  static PreferredLlm fromDb(String? raw) => switch ((raw ?? '').trim().toLowerCase()) {
        'chatgpt' || 'openai' => PreferredLlm.chatgpt,
        'claude' || 'anthropic' => PreferredLlm.claude,
        _ => PreferredLlm.gemini,
      };

  PreferredLlm get next => switch (this) {
        PreferredLlm.gemini => PreferredLlm.chatgpt,
        PreferredLlm.chatgpt => PreferredLlm.claude,
        PreferredLlm.claude => PreferredLlm.gemini,
      };
}

class LanguageOption {
  const LanguageOption({
    required this.code,
    required this.name,
    required this.nativeName,
    this.nonLatinScript = false,
  });

  final String code;
  final String name;
  final String nativeName;
  final bool nonLatinScript;
}

abstract final class LanguageCatalog {
  static const List<LanguageOption> languages = [
    LanguageOption(code: 'en', name: 'English', nativeName: 'English'),
    LanguageOption(code: 'es', name: 'Spanish', nativeName: 'Español'),
    LanguageOption(code: 'it', name: 'Italian', nativeName: 'Italiano'),
    LanguageOption(code: 'de', name: 'German', nativeName: 'Deutsch'),
    LanguageOption(code: 'fr', name: 'French', nativeName: 'Français'),
    LanguageOption(code: 'ja', name: 'Japanese', nativeName: '日本語', nonLatinScript: true),
    LanguageOption(code: 'ko', name: 'Korean', nativeName: '한국어', nonLatinScript: true),
    LanguageOption(code: 'pt', name: 'Portuguese', nativeName: 'Português'),
    LanguageOption(code: 'ro', name: 'Romanian', nativeName: 'Română'),
    LanguageOption(code: 'nl', name: 'Dutch', nativeName: 'Nederlands'),
    LanguageOption(code: 'zh', name: 'Chinese', nativeName: '中文', nonLatinScript: true),
    LanguageOption(code: 'ar', name: 'Arabic', nativeName: 'العربية', nonLatinScript: true),
    LanguageOption(code: 'ru', name: 'Russian', nativeName: 'Русский', nonLatinScript: true),
    LanguageOption(code: 'el', name: 'Greek', nativeName: 'Ελληνικά', nonLatinScript: true),
    LanguageOption(code: 'pl', name: 'Polish', nativeName: 'Polski'),
    LanguageOption(code: 'sv', name: 'Swedish', nativeName: 'Svenska'),
    LanguageOption(code: 'tr', name: 'Turkish', nativeName: 'Türkçe'),
    LanguageOption(code: 'uk', name: 'Ukrainian', nativeName: 'Українська', nonLatinScript: true),
    LanguageOption(code: 'hi', name: 'Hindi', nativeName: 'हिन्दी', nonLatinScript: true),
    LanguageOption(code: 'he', name: 'Hebrew', nativeName: 'עברית', nonLatinScript: true),
    LanguageOption(code: 'th', name: 'Thai', nativeName: 'ไทย', nonLatinScript: true),
    LanguageOption(code: 'vi', name: 'Vietnamese', nativeName: 'Tiếng Việt'),
    LanguageOption(code: 'cs', name: 'Czech', nativeName: 'Čeština'),
    LanguageOption(code: 'hu', name: 'Hungarian', nativeName: 'Magyar'),
    LanguageOption(code: 'no', name: 'Norwegian', nativeName: 'Norsk'),
    LanguageOption(code: 'fi', name: 'Finnish', nativeName: 'Suomi'),
  ];

  static const List<String> quickPickCodes = [
    'en',
    'es',
    'it',
    'de',
    'ja',
    'fr',
    'ko',
  ];

  static LanguageOption? byCode(String code) {
    final norm = code.trim().toLowerCase();
    for (final opt in languages) {
      if (opt.code == norm) return opt;
    }
    return null;
  }

  static LanguageOption? matchByNameOrCode(String raw) {
    final norm = raw.trim().toLowerCase();
    if (norm.isEmpty) return null;
    for (final opt in languages) {
      if (opt.code == norm ||
          opt.name.toLowerCase() == norm ||
          opt.nativeName.toLowerCase() == norm) {
        return opt;
      }
    }
    return null;
  }

  static const List<String> supportedColors = [
    'yellow',
    'blue',
    'red',
    'green',
    'violet',
  ];

  static const List<String> allCategories = [
    'survival_phrase',
    'core_vocab',
    'grammar_pattern',
    'collocation',
    'register_upgrade',
    'idiom',
    'discourse_marker',
    'pronoun_particle',
    'syntax',
  ];

  static const List<String> registers = [
    'neutral',
    'casual',
    'polite',
    'formal',
    'academic',
    'colloquial',
    'concise',
    'literary',
  ];

  static const List<String> interferenceTypes = [
    'false_friend',
    'preposition',
    'calque',
    'syntax',
    'auxiliary',
    'gender_case',
    'word_order',
  ];

  static const List<String> grammarCategories = [
    'tense_aspect',
    'mood_voice',
    'particles_cases',
    'word_order',
    'clause_linking',
    'pronouns',
    'politeness',
    'structure',
  ];

  static const List<String> grammarCefrLevels = [
    'A1',
    'A2',
    'B1',
    'B2',
    'C1',
    'C2',
  ];

  static List<String> defaultFocusTopics(LearningScenario scenario) => switch (scenario) {
        LearningScenario.beginner => const [
            'Ordering food & cafes',
            'Core sentence patterns',
            'Numbers & time',
            'Travel & directions',
          ],
        LearningScenario.levelUp => const [
            'Natural collocations & idioms',
            'Register & tone precision',
            'Nuanced opinions & storytelling',
          ],
        LearningScenario.reactivation => const [
            'Spontaneous retrieval speed',
            'Adult & abstract vocabulary',
            'Complex grammar structures',
          ],
      };

  static List<String> defaultCategories(LearningScenario scenario) => switch (scenario) {
        LearningScenario.beginner => const [
            'survival_phrase',
            'core_vocab',
            'grammar_pattern',
            'collocation',
            'syntax',
          ],
        LearningScenario.levelUp => const [
            'collocation',
            'register_upgrade',
            'idiom',
            'discourse_marker',
            'syntax',
            'grammar_pattern',
          ],
        LearningScenario.reactivation => const [
            'core_vocab',
            'grammar_pattern',
            'pronoun_particle',
            'collocation',
            'idiom',
            'discourse_marker',
            'syntax',
          ],
      };

  static Map<String, String> defaultColorMap(
    LearningScenario scenario, {
    String? interferencePairLabel,
  }) {
    final pair = (interferencePairLabel ?? '').trim().isNotEmpty
        ? '$interferencePairLabel Watch'
        : 'L1 Transfer Watch';
    return switch (scenario) {
      LearningScenario.beginner => const {
          'yellow': 'Core Phrase',
          'blue': 'Grammar Pattern',
          'red': 'Confusing / Ask Tutor',
          'green': 'Daily Vocab',
          'violet': 'Politeness / Tone',
        },
      LearningScenario.levelUp => const {
          'yellow': 'Target Collocation',
          'blue': 'Register Study',
          'red': 'Natural Phrasing',
          'green': 'Idiom / Nuance',
          'violet': 'Discourse Marker',
        },
      LearningScenario.reactivation => {
          'yellow': 'Core Vocab',
          'blue': 'Grammar Structure',
          'red': pair,
          'green': 'Pronouns / Particles',
          'violet': 'Natural Phrasing',
        },
    };
  }

  static List<String> defaultIntents(
    LearningScenario scenario, {
    String? interferencePairLabel,
  }) =>
      defaultColorMap(
        scenario,
        interferencePairLabel: interferencePairLabel,
      ).values.toList();

  static String encodeColorMap(Map<String, String> map) => jsonEncode(map);

  static Map<String, String> decodeColorMap(
    String? raw,
    Map<String, String> fallback,
  ) {
    if (raw == null || raw.trim().isEmpty) {
      return Map<String, String>.from(fallback);
    }
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map) {
        return {
          for (final entry in decoded.entries)
            entry.key.toString().toLowerCase(): entry.value.toString(),
        };
      }
    } catch (_) {}
    return Map<String, String>.from(fallback);
  }

  static String encodeStringList(List<String> items) => jsonEncode(items);

  static List<String> decodeStringList(String? raw, List<String> fallback) {
    if (raw == null || raw.trim().isEmpty) {
      return List<String>.from(fallback);
    }
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded
            .map((e) => e.toString().trim())
            .where((e) => e.isNotEmpty)
            .toList();
      }
    } catch (_) {}
    return List<String>.from(fallback);
  }
}
