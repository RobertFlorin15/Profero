import 'package:flutter_test/flutter_test.dart';
import 'package:profero/core/constants/language_catalog.dart';
import 'package:profero/core/constants/prompt_template_engine.dart';

void main() {
  group('PromptTemplateEngine', () {
    test('generates beginner non-Latin prompt requiring translation and pronunciation', () {
      const config = PromptTrackConfig(
        trackId: 'ja-beginner',
        targetLangCode: 'ja',
        targetLangName: 'Japanese',
        nativeLangCode: 'ro',
        nativeLangName: 'Romanian',
        scenario: LearningScenario.beginner,
        currentLevel: 'A0',
        targetLevel: 'A2',
        trackInterference: false,
        usesNonLatinScript: true,
        personalContext: 'Preparing for a trip to Kyoto.',
      );

      final prompt = PromptTemplateEngine.generate(config);
      expect(prompt, contains('Japanese'));
      expect(prompt, contains('Romanian'));
      expect(prompt, contains('"schema_version": "2.0"'));
      expect(prompt, contains('"track_id": "ja-beginner"'));
      expect(prompt, contains('"language": "ja"'));
      expect(prompt, contains('REQUIRED concise meaning in Romanian'));
      expect(prompt, contains('REQUIRED for every item'));
      expect(prompt, contains('Preparing for a trip to Kyoto.'));
      expect(prompt, contains('"interferences": []'));
      expect(prompt, isNot(contains('Interference Filter')));
    });

    test('generates level_up prompt emphasizing base_phrasing and register precision', () {
      const config = PromptTrackConfig(
        trackId: 'en-level_up',
        targetLangCode: 'en',
        targetLangName: 'English',
        nativeLangCode: 'ro',
        nativeLangName: 'Romanian',
        scenario: LearningScenario.levelUp,
        currentLevel: 'B2',
        targetLevel: 'C1',
        trackInterference: false,
        usesNonLatinScript: false,
      );

      final prompt = PromptTemplateEngine.generate(config);
      expect(prompt, contains('Precision Coach (B2 → C1)'));
      expect(prompt, contains('base_phrasing'));
      expect(prompt, contains('B2 → C1 upgrades'));
      expect(prompt, contains('"track_id": "en-level_up"'));
      expect(prompt, contains('"language": "en"'));
      expect(prompt, contains('"interferences": []'));
    });

    test('generates reactivation prompt with dynamic L1->L2 interference rules', () {
      const itConfig = PromptTrackConfig(
        trackId: 'it-reactivation',
        targetLangCode: 'it',
        targetLangName: 'Italian',
        nativeLangCode: 'ro',
        nativeLangName: 'Romanian',
        scenario: LearningScenario.reactivation,
        currentLevel: 'Rusty',
        targetLevel: 'Fluent',
        trackInterference: true,
        usesNonLatinScript: false,
      );
      final itPrompt = PromptTemplateEngine.generate(itConfig);
      expect(itPrompt, contains('RO → IT Interference Filter'));
      expect(itPrompt, contains('RO: '));
      expect(itPrompt, contains('"source_transfer"'));
      expect(itPrompt, contains('"natural_target"'));

      const esConfig = PromptTrackConfig(
        trackId: 'es-reactivation',
        targetLangCode: 'es',
        targetLangName: 'Spanish',
        nativeLangCode: 'ro',
        nativeLangName: 'Romanian',
        scenario: LearningScenario.reactivation,
        currentLevel: 'B1',
        targetLevel: 'C1',
        trackInterference: true,
        interferenceLangCode: 'en',
        interferenceLangName: 'English',
        usesNonLatinScript: false,
      );
      final esPrompt = PromptTemplateEngine.generate(esConfig);
      expect(esPrompt, contains('EN → ES Interference Filter'));
      expect(esPrompt, contains('EN: '));
      expect(esPrompt, contains('English → Spanish'));
    });
  });
}
