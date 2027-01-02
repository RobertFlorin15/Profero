import 'package:profero/core/constants/language_catalog.dart';
import 'package:profero/core/constants/prompt_template_engine.dart';
import 'package:profero/data/db/app_database.dart';

extension LanguageTrackX on LanguageTrack {
  LearningScenario get learningScenario => LearningScenario.fromDb(scenario);

  String get effectiveInterferenceCode =>
      (interferenceLangCode?.trim().isNotEmpty ?? false)
          ? interferenceLangCode!.trim().toUpperCase()
          : nativeLangCode.trim().toUpperCase();

  String get effectiveInterferenceName =>
      (interferenceLangName?.trim().isNotEmpty ?? false)
          ? interferenceLangName!.trim()
          : nativeLangName.trim();

  String get interferencePairLabel =>
      '$effectiveInterferenceCode → ${targetLangCode.trim().toUpperCase()}';

  List<String> get focusTopics => LanguageCatalog.decodeStringList(
        focusTopicsJson,
        LanguageCatalog.defaultFocusTopics(learningScenario),
      );

  Map<String, String> get colorMap => LanguageCatalog.decodeColorMap(
        colorMapJson,
        LanguageCatalog.defaultColorMap(
          learningScenario,
          interferencePairLabel: interferencePairLabel,
        ),
      );

  List<String> get intentOptions {
    final mapped = colorMap.values
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toSet()
        .toList();
    if (mapped.isNotEmpty) return mapped;
    return LanguageCatalog.defaultIntents(
      learningScenario,
      interferencePairLabel: interferencePairLabel,
    );
  }

  List<String> get categoryOptions =>
      LanguageCatalog.defaultCategories(learningScenario);

  String get levelRangeLabel => '$currentLevel → $targetLevel';

  String get shortRangeLabel => switch (learningScenario) {
        LearningScenario.reactivation => 'Refresh',
        LearningScenario.beginner || LearningScenario.levelUp =>
          '$currentLevel→$targetLevel',
      };

  String get shortBadgeLabel =>
      '${targetLangCode.trim().toUpperCase()} · $shortRangeLabel';

  String get screenTitle => switch (learningScenario) {
        LearningScenario.reactivation => '$targetLangName · Reactivation',
        LearningScenario.beginner || LearningScenario.levelUp =>
          '$targetLangName · $levelRangeLabel',
      };

  PromptTrackConfig toPromptConfig() => PromptTrackConfig(
        trackId: id,
        targetLangCode: targetLangCode,
        targetLangName: targetLangName,
        nativeLangCode: nativeLangCode,
        nativeLangName: nativeLangName,
        scenario: learningScenario,
        currentLevel: currentLevel,
        targetLevel: targetLevel,
        trackInterference: trackInterference,
        interferenceLangCode: interferenceLangCode,
        interferenceLangName: interferenceLangName,
        usesNonLatinScript: usesNonLatinScript,
        personalContext: personalContext,
      );

  String get generatedSystemPrompt =>
      PromptTemplateEngine.generate(toPromptConfig());

  bool get hasCustomPrompt =>
      customSystemPrompt != null && customSystemPrompt!.trim().isNotEmpty;

  String get effectiveSystemPrompt =>
      hasCustomPrompt ? customSystemPrompt! : generatedSystemPrompt;
}
