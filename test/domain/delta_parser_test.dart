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
  });
}
