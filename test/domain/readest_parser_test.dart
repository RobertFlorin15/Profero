import 'package:flutter_test/flutter_test.dart';
import 'package:profero/core/constants/system_prompts.dart';
import 'package:profero/data/db/daos/inbox_dao.dart';
import 'package:profero/domain/services/readest_parser.dart';

void main() {
  group('ReadestParser', () {
    test('parses Readest JSON with exact colors, CFI, and duplicate skipping', () {
      const book = 'The Remains of the Day';
      const existingQuote =
          'It is not my place to cast aspersions on his motives.';
      final existingHash = InboxDao.computeInboxHash(
        '$book · Kazuo Ishiguro',
        existingQuote,
      );

      const json = '''
{
  "title": "The Remains of the Day",
  "author": "Kazuo Ishiguro",
  "annotations": [
    {
      "text": "It is not my place to cast aspersions on his motives.",
      "color": "blue",
      "chapter": "Ch. 3",
      "cfi": "epubcfi(/6/8!/4/2)"
    },
    {
      "text": "He quickly glossed over the inconvenient details.",
      "color": "yellow",
      "chapter": "Ch. 4",
      "cfi": "epubcfi(/6/10!/4/6)"
    }
  ]
}
''';

      expect(ReadestParser.looksLikeReadestExport(json, fileName: 'book.json'), isTrue);
      final parsed = ReadestParser.parse(
        json,
        language: 'en',
        colorMap: ProferoDefaults.defaultEnColorMap,
        existingKeys: {existingHash},
        fileName: 'book.json',
      );

      expect(parsed.detectedFormat, 'Readest JSON');
      expect(parsed.skippedDuplicates, 1);
      expect(parsed.highlights.length, 1);
      expect(parsed.highlights.single.rawColor, 'yellow');
      expect(parsed.highlights.single.intent, 'C1 Collocation');
      expect(parsed.highlights.single.chapter, 'Ch. 4');
      expect(parsed.highlights.single.cfi, 'epubcfi(/6/10!/4/6)');
    });

    test('parses Markdown export with multi-line blockquotes and color tags', () {
      const md = '''
# Le città invisibili

## Le città e la memoria

> La città non dice il suo passato, lo contiene
> come le linee d'una mano.
[red]

> Benché nessuno si soffermi più a leggerlo.
''';

      final parsed = ReadestParser.parse(
        md,
        language: 'it',
        colorMap: ProferoDefaults.defaultItColorMap,
        fileName: 'calvino.md',
      );

      expect(parsed.detectedFormat, 'Markdown');
      expect(parsed.detectedBookTitle, 'Le città invisibili');
      expect(parsed.highlights.length, 2);
      expect(parsed.highlights[0].text, contains("linee d'una mano"));
      expect(parsed.highlights[0].chapter, 'Le città e la memoria');
      expect(parsed.highlights[1].intent, 'Adult Vocab');
    });

    test('falls back cleanly to plain text blocks', () {
      const txt =
          'This is a long enough sentence pulled from an essay.\n\nAnd here is another standalone quote from a newsletter.';
      final parsed = ReadestParser.parse(
        txt,
        language: 'en',
        colorMap: ProferoDefaults.defaultEnColorMap,
        fileName: 'notes.txt',
      );
      expect(parsed.detectedFormat, 'Plain Text');
      expect(parsed.highlights.length, 2);
    });
  });
}
