import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profero/core/theme/profero_theme.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/data/seed/demo_seed.dart';
import 'package:profero/features/shell/app_shell.dart';
import 'package:profero/providers/app_providers.dart';

void main() {
  testWidgets('navigates Today -> Inbox -> Lexicon and switches EN/IT', (tester) async {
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
        overrides: [
          databaseProvider.overrideWithValue(db),
        ],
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
    expect(find.text('Copy Session Brief'), findsOneWidget);
    expect(find.text('DUE FSRS'), findsOneWidget);

    // Switch to IT mode
    await tester.tap(find.text('IT'));
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();
    expect(find.text('REACTIVATED · 30 DAYS'), findsOneWidget);

    // Navigate to Inbox
    await tester.tap(find.text('Inbox'));
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Add highlight'), findsOneWidget);

    // Navigate to Lexicon -> RO -> IT radar
    await tester.tap(find.text('Lexicon'));
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();
    expect(find.text('Italian · RO → IT'), findsOneWidget);
    await tester.tap(find.text('RO → IT').first);
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();
    expect(find.text('dipendere da [qlcs]'), findsOneWidget);

    // Switch back to EN and check C1 Diffs
    await tester.tap(find.text('EN'));
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();
    expect(find.text('English B2 → C1'), findsOneWidget);
    await tester.tap(find.text('C1 Diffs'));
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();
    expect(find.text('“definitely not just a small update”'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 10));
  });

  testWidgets('completes an FSRS cloze review from Today', (tester) async {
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
        overrides: [
          databaseProvider.overrideWithValue(db),
        ],
        child: MaterialApp(
          theme: ProferoTheme.dark(),
          home: const AppShell(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Wait for Drift streams to emit seeded data
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();

    final dueFinder = find.text('DUE FSRS');
    await tester.drag(find.byType(SingleChildScrollView).first, const Offset(0, -240));
    await tester.pumpAndSettle();
    await tester.tap(dueFinder);
    await tester.pumpAndSettle();

    // Wait for async getDueQueue + route transition
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();

    expect(find.text('Reveal'), findsOneWidget);
    await tester.tap(find.text('Reveal'));
    await tester.pumpAndSettle();

    expect(find.text('Again'), findsOneWidget);
    expect(find.text('Hard'), findsOneWidget);
    expect(find.text('Good'), findsOneWidget);
    expect(find.text('Easy'), findsOneWidget);

    final beforeLogs = (await db.select(db.fsrsReviewLogs).get()).length;
    await tester.tap(find.text('Good'));
    await tester.pumpAndSettle();

    final afterLogs = await db.select(db.fsrsReviewLogs).get();
    expect(afterLogs.length, beforeLogs + 1);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 10));
  });

  testWidgets('imports a messy LLM JSON delta in 2 steps', (tester) async {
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
        overrides: [
          databaseProvider.overrideWithValue(db),
        ],
        child: MaterialApp(
          theme: ProferoTheme.dark(),
          home: const AppShell(),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();

    final importBtn = find.text('+ Import LLM JSON');
    await tester.drag(find.byType(SingleChildScrollView).first, const Offset(0, -240));
    await tester.pumpAndSettle();
    await tester.tap(importBtn);
    await tester.pumpAndSettle();

    const messyPayload = '''
Sure! Here is your session export:
```json
{
  "schema_version": "1.0",
  "language": "en",
  "session_summary": "Discussed formal hedging.",
  "new_items": [
    {
      "canonical": "paper over [sth]",
      "display_chunk": "paper over the cracks",
      "category": "collocation",
      "register": "formal",
      "initial_state": "passive_recognized",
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

    expect(find.text('paper over [sth]'), findsOneWidget);
    await tester.tap(find.text('Commit 1 Change'));
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();

    final entry = await db.lexicalDao.findByCanonical('en', 'paper over [sth]');
    expect(entry, isNotNull);
    expect(entry!.state, 'passive_recognized');

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 10));
  });
}
