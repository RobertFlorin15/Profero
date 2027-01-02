import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profero/core/theme/profero_theme.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/data/seed/demo_seed.dart';
import 'package:profero/features/shared/profero_header.dart';
import 'package:profero/features/shell/app_shell.dart';
import 'package:profero/providers/app_providers.dart';

void main() {
  testWidgets('empty DB shows Onboarding and creates a Beginner track', (tester) async {
    final db = AppDatabase(NativeDatabase.memory());

    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() async {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
      await db.close();
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: MaterialApp(
          theme: ProferoTheme.dark(),
          home: const AppShell(),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();

    expect(find.text('Set up your first language'), findsOneWidget);
    await tester.tap(find.text('Japanese'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Beginner'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Start Japanese Track'));
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();

    expect(find.text('JA'), findsOneWidget);
    expect(find.text('A0→A2'), findsOneWidget);
    expect(find.text('BUILDING'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 10));
  });

  testWidgets('switches across EN Level Up, IT Reactivation, and JA Beginner tracks', (tester) async {
    final db = AppDatabase(NativeDatabase.memory());
    await seedDemoData(db);

    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() async {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
      await db.close();
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: MaterialApp(
          theme: ProferoTheme.dark(),
          home: const AppShell(),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();

    // Today EN renders
    expect(find.text('PROFERO'), findsOneWidget);
    expect(find.text('DUE FSRS'), findsOneWidget);
    expect(find.text('INBOX'), findsOneWidget);

    // Go to Lexicon -> EN Upgrades
    await tester.tap(find.text('Lexicon'));
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();
    expect(find.text('English · B2 → C1'), findsOneWidget);
    await tester.ensureVisible(find.text('Upgrades'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Upgrades'));
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();
    expect(find.text('“definitely not just a small update”'), findsOneWidget);

    // Switch to IT Reactivation via header pill
    await tester.tap(find.byType(TrackSelectorPill));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Italian'));
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();
    expect(find.text('Italian · Reactivation'), findsOneWidget);
    await tester.ensureVisible(find.text('RO → IT').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('RO → IT').first);
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();
    expect(find.text('dipendere da [qlcs]'), findsOneWidget);

    // Switch to JA Beginner -> New tab shows reading + translation
    await tester.tap(find.byType(TrackSelectorPill));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Japanese'));
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();
    expect(find.text('Japanese · A0 → A2'), findsOneWidget);
    expect(find.text('New'), findsOneWidget);
    expect(find.text('Excuse me, [sth] please'), findsNothing); // passive item
    expect(find.text('May I [verb]?'), findsOneWidget);
    expect(find.text('[verb]-te mo ii desu ka'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 10));
  });

  testWidgets('completes an FSRS review with Show reading on Japanese track', (tester) async {
    final db = AppDatabase(NativeDatabase.memory());
    await seedDemoData(db);
    await db.settingsDao.setValue('active_track_id', 'ja-beginner');

    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() async {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
      await db.close();
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: MaterialApp(
          theme: ProferoTheme.dark(),
          home: const AppShell(),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();

    final dueFinder = find.text('DUE FSRS');
    await tester.drag(
      find.byType(SingleChildScrollView).first,
      const Offset(0, -240),
    );
    await tester.pumpAndSettle();
    await tester.tap(dueFinder);
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();

    expect(find.text('Show reading'), findsOneWidget);
    await tester.tap(find.text('Show reading'));
    await tester.pumpAndSettle();
    expect(find.text('Hide reading'), findsOneWidget);

    await tester.tap(find.text('Reveal'));
    await tester.pumpAndSettle();
    expect(find.text('Good'), findsOneWidget);

    final beforeLogs = (await db.select(db.fsrsReviewLogs).get()).length;
    await tester.tap(find.text('Good'));
    await tester.pumpAndSettle();

    final afterLogs = await db.select(db.fsrsReviewLogs).get();
    expect(afterLogs.length, beforeLogs + 1);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 10));
  });

  testWidgets('imports a messy Schema v2.0 LLM JSON delta in 2 steps', (tester) async {
    final db = AppDatabase(NativeDatabase.memory());
    await seedDemoData(db);

    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() async {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
      await db.close();
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: MaterialApp(
          theme: ProferoTheme.dark(),
          home: const AppShell(),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();

    final importBtn = find.text('+ Import LLM JSON');
    await tester.drag(
      find.byType(SingleChildScrollView).first,
      const Offset(0, -240),
    );
    await tester.pumpAndSettle();
    await tester.tap(importBtn);
    await tester.pumpAndSettle();

    const messyPayload = '''
Sure! Here is your session export:
```json
{
  "schema_version": "2.0",
  "track_id": "en-level_up",
  "language": "en",
  "session_summary": "Discussed formal hedging.",
  "new_items": [
    {
      "canonical": "paper over [sth]",
      "display_chunk": "paper over the cracks",
      "category": "collocation",
      "register": "formal",
      "initial_state": "passive_recognized",
      "base_phrasing": "hide the problems",
      "context_sentence": "They tried to paper over the cracks with a press release.",
      "note": "To conceal flaws superficially."
    }
  ]
}
```
Hope that helps!
''';

    await tester.enterText(find.byType(TextField).first, messyPayload);
    await tester.tap(find.text('Parse Delta'));
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();

    expect(find.text('paper over the cracks'), findsOneWidget);
    await tester.tap(find.text('Commit 1 Change'));
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();

    final entry =
        await db.lexicalDao.findByCanonical('en-level_up', 'paper over [sth]');
    expect(entry, isNotNull);
    expect(entry!.state, 'passive_recognized');
    expect(entry.basePhrasing, 'hide the problems');

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 10));
  });

  testWidgets('navigates 4-tab bar to Grammar, opens detail sheet, and launches multi-exercise drill', (tester) async {
    final db = AppDatabase(NativeDatabase.memory());
    await seedDemoData(db);
    await db.settingsDao.setValue('active_track_id', 'it-reactivation');

    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() async {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
      await db.close();
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: MaterialApp(
          theme: ProferoTheme.dark(),
          home: const AppShell(),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();

    // 4-tab bar labels visible without overflow
    expect(find.text('Today'), findsOneWidget);
    expect(find.text('Inbox'), findsOneWidget);
    expect(find.text('Grammar'), findsOneWidget);
    expect(find.text('Lexicon'), findsOneWidget);

    await tester.tap(find.text('Grammar'));
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();

    expect(find.text('Congiuntivo Presente'), findsOneWidget);
    await tester.tap(find.text('Congiuntivo Presente'));
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();

    expect(find.text('FORMULA'), findsOneWidget);
    expect(find.text('Study with LLM'), findsOneWidget);
    expect(find.text('Drill (3)'), findsOneWidget);

    await tester.tap(find.text('Drill (3)'));
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();

    // Multi-exercise drill opens with View Rule › shortcut
    expect(find.text('View Rule ›'), findsOneWidget);
    await tester.tap(find.text('Reveal'));
    await tester.pumpAndSettle();
    expect(find.text('Good'), findsOneWidget);

    final beforeLogs = (await db.select(db.grammarReviewLogs).get()).length;
    await tester.tap(find.text('Good'));
    await tester.pumpAndSettle();
    final afterLogs = await db.select(db.grammarReviewLogs).get();
    expect(afterLogs.length, beforeLogs + 1);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 10));
  });

  testWidgets('imports a Schema v2.1 grammar JSON payload in 2 steps', (tester) async {
    final db = AppDatabase(NativeDatabase.memory());
    await seedDemoData(db);

    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() async {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
      await db.close();
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: MaterialApp(
          theme: ProferoTheme.dark(),
          home: const AppShell(),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();

    await tester.drag(
      find.byType(SingleChildScrollView).first,
      const Offset(0, -240),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('+ Import LLM JSON'));
    await tester.pumpAndSettle();

    const grammarPayload = '''
{
  "schema_version": "2.1",
  "track_id": "en-level_up",
  "language": "en",
  "session_summary": "Added participle clauses.",
  "grammar_updates": [
    {
      "canonical": "participle_clauses",
      "title": "Participle Clauses",
      "cefr_level": "C1",
      "category": "clause_linking",
      "state": "studying",
      "formula": "V-ing / V-ed, main clause",
      "summary": "Compresses adverbial clauses tightly.",
      "drill_cards": [
        {
          "exercise_type": "transform",
          "prompt": "Because he knew the risks, he backed out.",
          "cue": "Start with Knowing...",
          "answer": "Knowing the risks, he backed out.",
          "explanation": "Use present participle."
        }
      ]
    }
  ]
}
''';

    await tester.enterText(find.byType(TextField).first, grammarPayload);
    await tester.tap(find.text('Parse Delta'));
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();

    expect(find.text('GRAMMAR RULES & DRILLS'), findsOneWidget);
    expect(find.text('Participle Clauses · C1'), findsOneWidget);
    await tester.tap(find.text('Commit 1 Change'));
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();

    final rule = await db.grammarDao
        .findByCanonical('en-level_up', 'participle_clauses');
    expect(rule, isNotNull);
    expect(rule!.state, 'studying');
    final detail = await db.grammarDao.watchTopicDetail(rule.id).first;
    expect(detail!.cards, hasLength(1));

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 10));
  });
}
