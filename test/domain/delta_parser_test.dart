import 'package:flutter_test/flutter_test.dart';
import 'package:profero/domain/services/delta_parser.dart';

void main() {
  group('DeltaParser', () {
    test('strips surrounding prose and markdown code fences', () {
      const messy = '''
Here is your export from our session:
```json
{
  "schema_version": "1.0",
  "language": "en",
  "session_summary": "Practiced register shifts.",
  "processed_inbox_ids": ["en_hl_1", "en_hl_2"],
  "promotions": [
    {
      "canonical": "Gloss Over [sth]",
      "user_example": "He glossed over the trade-offs."
    }
  ],
  "new_items": [
    {
      "canonical": "cast aspersions on [sb]",
      "display_chunk": "cast aspersions on someone",
      "category": "collocation",
      "register": "literary",
      "initial_state": "passive",
      "b2_original": "say bad things about someone",
      "context_sentence": "She refused to cast aspersions on the committee.",
      "note": "High-register phrasing.",
      "cloze_card": {
        "prompt": "She refused to _____ the committee.",
        "answer": "cast aspersions on",
        "hint": "literary"
      }
    }
  ],
  "interferences": []
}
```
Let me know when you want to continue!
''';

      expect(DeltaParser.looksLikeDeltaPayload(messy), isTrue);
      final result = DeltaParser.parse(messy);
      expect(result.isOk, isTrue);
      final delta = result.delta!;
      expect(delta.language, 'en');
      expect(delta.processedInboxIds, ['en_hl_1', 'en_hl_2']);
      expect(delta.promotions.single.canonical, 'gloss over [sth]');
      expect(delta.newItems.single.initialState, 'passive_recognized');
      expect(delta.newItems.single.b2Original, 'say bad things about someone');
      expect(delta.newItems.single.cloze.prompt, contains('_____'));
      expect(delta.interferences, isEmpty);
    });

    test('parses IT interference payload and forces b2Original to null', () {
      const itJson = '''
{
  "schema_version": "1.0",
  "language": "it",
  "session_summary": "Calvino retelling and preposition check.",
  "new_items": [
    {
      "canonical": "soffermarsi su [qlcs]",
      "category": "vocab_adult",
      "b2_original": "should be ignored for it",
      "context_sentence": "Vale la pena soffermarsi su questo dettaglio."
    }
  ],
  "interferences": [
    {
      "canonical": "consistere in [qlcs]",
      "type": "preposition",
      "ro_source": "RO: a consta în",
      "user_said": "*consiste di due parti",
      "natural_it": "Il problema consiste in due parti",
      "note": "Use in instead of di."
    }
  ]
}
''';

      final res = DeltaParser.parse(itJson);
      expect(res.isOk, isTrue);
      final delta = res.delta!;
      expect(delta.language, 'it');
      expect(delta.newItems.single.b2Original, isNull);
      expect(delta.interferences.single.type, 'preposition');
      expect(delta.interferences.single.cloze.prompt, contains('_____'));
    });

    test('returns clear errors on missing braces or syntax errors', () {
      expect(DeltaParser.parse('no json here').isOk, isFalse);
      expect(DeltaParser.parse('{bad json}').isOk, isFalse);
      expect(DeltaParser.parse('{"schema_version":"1.0"}').isOk, isFalse);
    });

    test('repairs EN missing "en" value and missing quote before schema_version', () {
      const broken = '''
{schema_version": "1.0",
  "language": ,
  "session_summary": "Register coaching.",
  "new_items": [
    {
      "canonical": "paper over [sth]",
      "context_sentence": "They tried to paper over the cracks."
    }
  ],
  "interferences": []
}
''';
      expect(DeltaParser.looksLikeDeltaPayload(broken), isTrue);
      final res = DeltaParser.parse(broken, fallbackLanguage: 'en');
      expect(res.isOk, isTrue);
      expect(res.wasAutoRepaired, isTrue);
      expect(res.delta!.schemaVersion, '1.0');
      expect(res.delta!.language, 'en');
      expect(res.delta!.newItems.single.canonical, 'paper over [sth]');
    });

    test('repairs EN omitted language field and missing opening quote before 1.0', () {
      const broken = '''
{
  "schema_version": 1.0",
  "session_summary": "Idiomatic chunks.",
  "new_items": [
    {
      "canonical": "err on the side of caution",
      "context_sentence": "It pays to err on the side of caution."
    }
  ]
}
''';
      expect(DeltaParser.looksLikeDeltaPayload(broken), isTrue);
      final res = DeltaParser.parse(broken, fallbackLanguage: 'en');
      expect(res.isOk, isTrue);
      expect(res.wasAutoRepaired, isTrue);
      expect(res.delta!.schemaVersion, '1.0');
      expect(res.delta!.language, 'en');
    });

    test('repairs IT missing opening quote before schema_version and before 1.0', () {
      const brokenKeyQuote = '''
{schema_version": "1.0",
  "language": "it",
  "session_summary": "Congiuntivo drill.",
  "interferences": [
    {
      "canonical": "dipendere da [qlcs]",
      "type": "preposition",
      "ro_source": "RO: a depinde de",
      "natural_it": "Tutto dipende da te."
    }
  ]
}
''';
      const brokenValQuote = '''
{
  "schema_version": 1.0",
  "language": "it",
  "session_summary": "Congiuntivo drill.",
  "new_items": [
    {
      "canonical": "soffermarsi su [qlcs]",
      "context_sentence": "Vale la pena soffermarsi su questo dettaglio."
    }
  ]
}
''';
      expect(DeltaParser.looksLikeDeltaPayload(brokenKeyQuote), isTrue);
      final r1 = DeltaParser.parse(brokenKeyQuote, fallbackLanguage: 'it');
      expect(r1.isOk, isTrue);
      expect(r1.wasAutoRepaired, isTrue);
      expect(r1.delta!.language, 'it');

      final r2 = DeltaParser.parse(brokenValQuote, fallbackLanguage: 'it');
      expect(r2.isOk, isTrue);
      expect(r2.wasAutoRepaired, isTrue);
      expect(r2.delta!.schemaVersion, '1.0');
      expect(r2.delta!.language, 'it');
    });

    test('repairs missing leading brace and trailing commas', () {
      const broken = '''
schema_version": "1.0",
  "language": "",
  "session_summary": "Quick test.",
  "new_items": [
    {
      "canonical": "gloss over [sth]",
      "context_sentence": "He glossed over it.",
    },
  ],
}
''';
      expect(DeltaParser.looksLikeDeltaPayload(broken), isTrue);
      final res = DeltaParser.parse(broken, fallbackLanguage: 'it');
      expect(res.isOk, isTrue);
      expect(res.wasAutoRepaired, isTrue);
      expect(res.delta!.language, 'it');
    });

    test('infers IT when language is empty and interferences exist', () {
      const payload = '''
{
  "schema_version": "1.0",
  "language": "",
  "session_summary": "RO trap caught.",
  "interferences": [
    {
      "canonical": "consistere in [qlcs]",
      "ro_source": "RO: a consta în",
      "natural_it": "Il problema consiste in due parti."
    }
  ]
}
''';
      final res = DeltaParser.parse(payload, fallbackLanguage: 'en');
      expect(res.isOk, isTrue);
      expect(res.delta!.language, 'it');
    });
  });
}
