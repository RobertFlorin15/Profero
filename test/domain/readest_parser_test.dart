import 'package:flutter_test/flutter_test.dart';
import 'package:profero/core/constants/language_catalog.dart';
import 'package:profero/data/db/daos/inbox_dao.dart';
import 'package:profero/domain/services/readest_parser.dart';

void main() {
  group('ReadestParser', () {
    test('parses Readest JSON using dynamic colorMap and defaultIntent', () {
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

      expect(
        ReadestParser.looksLikeReadestExport(json, fileName: 'book.json'),
        isTrue,
      );
      final map = LanguageCatalog.defaultColorMap(LearningScenario.levelUp);
      final parsed = ReadestParser.parse(
        json,
        defaultIntent: map.values.first,
        colorMap: map,
        existingKeys: {existingHash},
        fileName: 'book.json',
      );

      expect(parsed.detectedFormat, 'Readest JSON');
      expect(parsed.skippedDuplicates, 1);
      expect(parsed.highlights.length, 1);
      expect(parsed.highlights.single.rawColor, 'yellow');
      expect(parsed.highlights.single.intent, 'Target Collocation');
      expect(parsed.highlights.single.chapter, 'Ch. 4');
      expect(parsed.highlights.single.cfi, 'epubcfi(/6/10!/4/6)');
    });

    test('parses Markdown export with beginner scenario intents and multi-line blockquotes', () {
      const md = '''
# Genki I

## Chapter 3

> すみません、コーヒーをひとつ
> ください。
[yellow]

> ここで写真を撮ってもいいですか？
''';

      final map = LanguageCatalog.defaultColorMap(LearningScenario.beginner);
      final parsed = ReadestParser.parse(
        md,
        defaultIntent: 'Daily Vocab',
        colorMap: map,
        fileName: 'genki.md',
      );

      expect(parsed.detectedFormat, 'Markdown');
      expect(parsed.detectedBookTitle, 'Genki I');
      expect(parsed.highlights.length, 2);
      expect(parsed.highlights[0].intent, 'Core Phrase');
      expect(parsed.highlights[0].chapter, 'Chapter 3');
      expect(parsed.highlights[1].intent, 'Daily Vocab');
    });

    test('falls back cleanly to plain text blocks', () {
      const txt =
          'This is a long enough sentence pulled from an essay.\n\nAnd here is another standalone quote from a newsletter.';
      final map = LanguageCatalog.defaultColorMap(
        LearningScenario.reactivation,
        interferencePairLabel: 'EN → ES',
      );
      final parsed = ReadestParser.parse(
        txt,
        defaultIntent: 'Core Vocab',
        colorMap: map,
        fileName: 'notes.txt',
      );
      expect(parsed.detectedFormat, 'Plain Text');
      expect(parsed.highlights.length, 2);
      expect(parsed.highlights.first.intent, 'Core Vocab');
    });
  });
}
