import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profero/core/constants/language_catalog.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/domain/services/delta_parser.dart';

void main() {
  group('DeltaParser v2.0', () {
    late AppDatabase db;
    late List<LanguageTrack> tracks;

    setUp(() async {
      db = AppDatabase(NativeDatabase.memory());
      await db.tracksDao.createTrack(
        idOverride: 'en-level_up',
        targetLangCode: 'en',
        targetLangName: 'English',
        nativeLangCode: 'ro',
        nativeLangName: 'Romanian',
        scenario: LearningScenario.levelUp,
        currentLevel: 'B2',
        targetLevel: 'C1',
        trackInterference: false,
      );
      await db.tracksDao.createTrack(
        idOverride: 'it-reactivation',
        targetLangCode: 'it',
        targetLangName: 'Italian',
        nativeLangCode: 'ro',
        nativeLangName: 'Romanian',
        scenario: LearningScenario.reactivation,
        currentLevel: 'Rusty',
        targetLevel: 'Fluent',
        trackInterference: true,
      );
      await db.tracksDao.createTrack(
        idOverride: 'ja-beginner',
        targetLangCode: 'ja',
        targetLangName: 'Japanese',
        nativeLangCode: 'ro',
        nativeLangName: 'Romanian',
        scenario: LearningScenario.beginner,
        currentLevel: 'A0',
        targetLevel: 'A2',
        usesNonLatinScript: true,
      );
      tracks = await db.tracksDao.getAllTracks();
    });

    tearDown(() async => db.close());

    test('parses Schema v2.0 beginner payload with translation and pronunciation', () {
      const messy = '''
Here is your export from our Japanese session:
```json
{
  "schema_version": "2.0",
  "track_id": "ja-beginner",
  "language": "ja",
  "session_summary": "Practiced ordering coffee politely.",
  "processed_inbox_ids": ["ja_hl_1"],
  "promotions": [],
  "new_items": [
    {
      "canonical": "すみません、[sth]をください",
      "display_chunk": "すみません、[sth]をください",
      "translation": "Excuse me, [sth] please",
      "pronunciation": "sumimasen, [sth] o kudasai",
      "category": "survival_phrase",
      "register": "polite",
      "initial_state": "unknown",
      "base_phrasing": null,
      "context_sentence": "すみません、コーヒーをひとつください。",
      "note": "Polite default formula in cafes and shops.",
      "cloze_card": {
        "prompt": "すみません、_____ください。",
        "answer": "コーヒーをひとつ",
        "hint": "one coffee"
      }
    }
  ],
  "interferences": []
}
```
Good luck!
''';

      expect(DeltaParser.looksLikeDeltaPayload(messy), isTrue);
      final result = DeltaParser.parse(
        messy,
        tracks: tracks,
        fallbackTrackId: 'en-level_up',
      );
      expect(result.isOk, isTrue);
      final delta = result.delta!;
      expect(delta.schemaVersion, '2.0');
      expect(delta.trackId, 'ja-beginner');
      expect(delta.processedInboxIds, ['ja_hl_1']);
      expect(delta.newItems.single.translation, 'Excuse me, [sth] please');
      expect(delta.newItems.single.pronunciation, 'sumimasen, [sth] o kudasai');
      expect(delta.newItems.single.register, 'polite');
      expect(delta.newItems.single.initialState, 'unknown');
    });

    test('supports defensive v1 aliases and resolves track by language when track_id omitted', () {
      const legacyIt = '''
{
  "schema_version": "1.0",
  "language": "it",
  "session_summary": "Preposition check.",
  "new_items": [
    {
      "canonical": "soffermarsi su [qlcs]",
      "category": "vocab_adult",
      "b2_original": "guardare velocemente",
      "context_sentence": "Vale la pena soffermarsi su questo dettaglio."
    }
  ],
  "interferences": [
    {
      "canonical": "rendersi conto di [qlcs]",
      "type": "falso_amico",
      "ro_source": "RO: a realiza",
      "user_said": "*ho realizzato che",
      "natural_it": "mi sono reso conto",
      "note": "Use rendersi conto."
    }
  ]
}
''';

      final res = DeltaParser.parse(
        legacyIt,
        tracks: tracks,
        fallbackTrackId: 'en-level_up',
      );
      expect(res.isOk, isTrue);
      final delta = res.delta!;
      expect(delta.trackId, 'it-reactivation');
      expect(delta.newItems.single.category, 'core_vocab');
      expect(delta.newItems.single.basePhrasing, 'guardare velocemente');
      expect(delta.interferences.single.type, 'false_friend');
      expect(delta.interferences.single.sourceTransfer, 'RO: a realiza');
      expect(delta.interferences.single.naturalTarget, 'mi sono reso conto');
    });

    test('auto-repairs malformed v2 JSON (missing quotes, trailing commas, omitted track_id)', () {
      const broken = '''
{schema_version": "2.0",
  "track_id": ,
  "language": en,
  "session_summary": "Register coaching.",
  "new_items": [
    {
      "canonical": "paper over [sth]",
      "base_phrasing": "hide the problems",
      "context_sentence": "They tried to paper over the cracks.",
    },
  ],
  "interferences": [],
}
''';

      expect(DeltaParser.looksLikeDeltaPayload(broken), isTrue);
      final res = DeltaParser.parse(
        broken,
        tracks: tracks,
        fallbackTrackId: 'ja-beginner',
      );
      expect(res.isOk, isTrue);
      expect(res.wasAutoRepaired, isTrue);
      expect(res.delta!.trackId, 'en-level_up');
      expect(res.delta!.newItems.single.basePhrasing, 'hide the problems');
    });

    test('infers interference-enabled track when language is empty and interferences exist', () {
      const payload = '''
{
  "schema_version": "2.0",
  "language": "",
  "session_summary": "Transfer caught.",
  "interferences": [
    {
      "canonical": "consistere in [qlcs]",
      "source_transfer": "RO: a consta în",
      "natural_target": "Il problema consiste in due parti."
    }
  ]
}
''';
      final res = DeltaParser.parse(
        payload,
        tracks: tracks,
        fallbackTrackId: 'en-level_up',
      );
      expect(res.isOk, isTrue);
      expect(res.delta!.trackId, 'it-reactivation');
    });

    test('returns clear errors on missing braces or empty payload', () {
      expect(DeltaParser.parse('no json here').isOk, isFalse);
      expect(DeltaParser.parse('{bad json}').isOk, isFalse);
      expect(DeltaParser.parse('{"schema_version":"2.0"}').isOk, isFalse);
    });

    test('parses Schema v2.1 grammar-only payload with promotions and 4 drill types', () {
      const payload = '''
```json
{
  "schema_version": "2.1",
  "track_id": "it-reactivation",
  "language": "it",
  "session_summary": "Studied Congiuntivo Presente.",
  "grammar_promotions": [
    {
      "canonical": "stare_gerundio",
      "user_example": "Sto studiando con costanza."
    }
  ],
  "grammar_updates": [
    {
      "canonical": "congiuntivo_presente",
      "title": "Congiuntivo Presente",
      "cefr_level": "B1",
      "category": "mood_voice",
      "state": "studying",
      "formula": "credo che + -i / -a",
      "summary": "Used after opinion/doubt verbs.",
      "contrast_note": "RO: indicative vs IT congiuntivo.",
      "examples": [
        {
          "kind": "contrast",
          "sentence": "Credo che lui sia pronto.",
          "wrong_sentence": "Credo che lui è pronto.",
          "translation": "I think he is ready.",
          "note": "Opinion verb triggers congiuntivo."
        }
      ],
      "drill_cards": [
        {
          "exercise_type": "cloze",
          "prompt": "Penso che tu avere ragione.",
          "cue": "avere",
          "answer": "abbia",
          "explanation": "Use congiuntivo."
        },
        {
          "exercise_type": "conjugate",
          "prompt": "Credo che lei _____ (essere) qui.",
          "cue": "essere · 3sg",
          "answer": "sia",
          "explanation": "Irregular congiuntivo."
        },
        {
          "exercise_type": "transform",
          "prompt": "Anche se piove, usciamo.",
          "cue": "Use benché",
          "answer": "Benché piova, usciamo.",
          "explanation": "Benché triggers congiuntivo."
        },
        {
          "exercise_type": "error_fix",
          "prompt": "Non credo che viene oggi.",
          "cue": "Fix mood",
          "answer": "Non credo che venga oggi.",
          "explanation": "Negated belief takes congiuntivo."
        }
      ]
    }
  ]
}
```
''';

      expect(DeltaParser.looksLikeDeltaPayload(payload), isTrue);
      final res = DeltaParser.parse(
        payload,
        tracks: tracks,
        fallbackTrackId: 'en-level_up',
      );
      expect(res.isOk, isTrue);
      final delta = res.delta!;
      expect(delta.schemaVersion, '2.1');
      expect(delta.trackId, 'it-reactivation');
      expect(delta.grammarPromotions.single.canonical, 'stare_gerundio');
      expect(delta.grammarUpdates.single.drillCards, hasLength(4));
      expect(
        delta.grammarUpdates.single.drillCards.map((d) => d.exerciseType).toList(),
        ['cloze', 'conjugate', 'transform', 'error_fix'],
      );
      expect(delta.grammarUpdates.single.drillCards.first.prompt, contains('_____'));
    });

    test('auto-repairs malformed grammar v2.1 JSON', () {
      const broken = '''
{
  "schema_version": "2.1",
  "track_id": "ja-beginner",
  "language": ja,
  "grammar_updates": [
    {
      "canonical": "tai_desu",
      "title": "Wanting to Do",
      "cefr_level": ,
      "formula": "V-stem + たいです",
      "drill_cards": [
        {
          "exercise_type": "cloze",
          "prompt": "ラーメンを_____です。",
          "answer": "食べたい",
        },
      ],
    },
  ],
}
''';
      final res = DeltaParser.parse(
        broken,
        tracks: tracks,
        fallbackTrackId: 'en-level_up',
      );
      expect(res.isOk, isTrue);
      expect(res.wasAutoRepaired, isTrue);
      expect(res.delta!.trackId, 'ja-beginner');
      expect(res.delta!.grammarUpdates.single.canonical, 'tai_desu');
      expect(res.delta!.grammarUpdates.single.drillCards, hasLength(1));
    });
  });
}
