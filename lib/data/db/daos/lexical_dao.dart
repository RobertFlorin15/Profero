import 'package:drift/drift.dart';
import 'package:profero/core/utils/canonical_normalizer.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/data/db/tables.dart';

part 'lexical_dao.g.dart';

class LexiconFilter {
  const LexiconFilter({
    this.searchQuery = '',
    this.states = const {},
    this.categories = const {},
    this.registers = const {},
    this.c1DiffsOnly = false,
    this.interferencesOnly = false,
  });

  final String searchQuery;
  final Set<String> states;
  final Set<String> categories;
  final Set<String> registers;
  final bool c1DiffsOnly;
  final bool interferencesOnly;

  bool get hasFacetFilters =>
      searchQuery.trim().isNotEmpty ||
      states.isNotEmpty ||
      categories.isNotEmpty ||
      registers.isNotEmpty;

  LexiconFilter copyWith({
    String? searchQuery,
    Set<String>? states,
    Set<String>? categories,
    Set<String>? registers,
    bool? c1DiffsOnly,
    bool? interferencesOnly,
  }) {
    return LexiconFilter(
      searchQuery: searchQuery ?? this.searchQuery,
      states: states ?? this.states,
      categories: categories ?? this.categories,
      registers: registers ?? this.registers,
      c1DiffsOnly: c1DiffsOnly ?? this.c1DiffsOnly,
      interferencesOnly: interferencesOnly ?? this.interferencesOnly,
    );
  }
}

class LexicalEntryListItem {
  const LexicalEntryListItem({
    required this.entry,
    this.primaryContext,
    this.activeCard,
  });

  final LexicalEntry entry;
  final EntryExample? primaryContext;
  final FsrsCard? activeCard;
}

class EntryDetailBundle {
  const EntryDetailBundle({
    required this.entry,
    required this.examples,
    required this.transitions,
    this.activeCard,
  });

  final LexicalEntry entry;
  final List<EntryExample> examples;
  final List<StateTransition> transitions;
  final FsrsCard? activeCard;
}

class LexiconCounts {
  const LexiconCounts({
    required this.unknown,
    required this.passive,
    required this.active,
    required this.c1Diffs,
    required this.interferences,
    required this.interferenceByType,
  });

  final int unknown;
  final int passive;
  final int active;
  final int c1Diffs;
  final int interferences;
  final Map<String, int> interferenceByType;

  int get total => unknown + passive + active;
}

@DriftAccessor(
  tables: [
    LexicalEntries,
    EntryExamples,
    StateTransitions,
    FsrsCards,
  ],
)
class LexicalDao extends DatabaseAccessor<AppDatabase> with _$LexicalDaoMixin {
  LexicalDao(super.db);

  Stream<LexiconCounts> watchCounts(String language) {
    final query = select(lexicalEntries)
      ..where((t) => t.language.equals(language));
    return query.watch().map((rows) {
      var unknown = 0;
      var passive = 0;
      var active = 0;
      var c1Diffs = 0;
      var interferences = 0;
      final byType = <String, int>{};

      for (final row in rows) {
        switch (row.state) {
          case 'unknown':
            unknown++;
            break;
          case 'active_used':
            active++;
            break;
          default:
            passive++;
        }
        if (row.b2Original != null && row.b2Original!.trim().isNotEmpty) {
          c1Diffs++;
        }
        if (row.isInterference) {
          interferences++;
          final key = (row.interferenceType ?? 'other').toLowerCase();
          byType[key] = (byType[key] ?? 0) + 1;
        }
      }

      return LexiconCounts(
        unknown: unknown,
        passive: passive,
        active: active,
        c1Diffs: c1Diffs,
        interferences: interferences,
        interferenceByType: byType,
      );
    });
  }

  Stream<List<LexicalEntryListItem>> watchFilteredEntries(
    String language,
    LexiconFilter filter,
  ) {
    final entryStream = (select(lexicalEntries)
          ..where((t) => t.language.equals(language))
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
        .watch();

    return entryStream.asyncMap((entries) async {
      final q = filter.searchQuery.trim().toLowerCase();
      final filtered = entries.where((e) {
        if (filter.interferencesOnly && !e.isInterference) return false;
        if (filter.c1DiffsOnly &&
            (e.b2Original == null || e.b2Original!.trim().isEmpty)) {
          return false;
        }
        if (filter.states.isNotEmpty && !filter.states.contains(e.state)) {
          return false;
        }
        if (filter.categories.isNotEmpty &&
            !filter.categories.contains(e.category)) {
          return false;
        }
        if (filter.registers.isNotEmpty &&
            !filter.registers.contains(e.register)) {
          return false;
        }
        return true;
      }).toList();

      if (filtered.isEmpty) return <LexicalEntryListItem>[];

      final ids = filtered.map((e) => e.id).toList();
      final examples = await (select(entryExamples)
            ..where((t) => t.entryId.isIn(ids))
            ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
          .get();
      final cards = await (select(fsrsCards)
            ..where((t) => t.entryId.isIn(ids) & t.isActive.equals(true)))
          .get();

      final exampleByEntry = <int, EntryExample>{};
      final allExamplesText = <int, StringBuffer>{};
      for (final ex in examples) {
        exampleByEntry.putIfAbsent(ex.entryId, () => ex);
        (allExamplesText[ex.entryId] ??= StringBuffer())
          ..write(' ')
          ..write(ex.sentence.toLowerCase())
          ..write(' ')
          ..write((ex.sourceBook ?? '').toLowerCase());
      }
      final cardByEntry = {for (final c in cards) c.entryId: c};

      final items = <LexicalEntryListItem>[];
      for (final entry in filtered) {
        if (q.isNotEmpty) {
          final haystack = [
            entry.canonical,
            entry.displayChunk.toLowerCase(),
            entry.note.toLowerCase(),
            entry.category.toLowerCase(),
            entry.register.toLowerCase(),
            (entry.b2Original ?? '').toLowerCase(),
            (entry.roSource ?? '').toLowerCase(),
            (entry.naturalIt ?? '').toLowerCase(),
            allExamplesText[entry.id]?.toString() ?? '',
          ].join(' ');
          if (!haystack.contains(q)) continue;
        }
        items.add(
          LexicalEntryListItem(
            entry: entry,
            primaryContext: exampleByEntry[entry.id],
            activeCard: cardByEntry[entry.id],
          ),
        );
      }

      if (filter.states.isNotEmpty || q.isNotEmpty) {
        items.sort((a, b) {
          final ad = a.activeCard?.dueAt;
          final bd = b.activeCard?.dueAt;
          if (ad == null && bd == null) {
            return b.entry.updatedAt.compareTo(a.entry.updatedAt);
          }
          if (ad == null) return 1;
          if (bd == null) return -1;
          return ad.compareTo(bd);
        });
      }

      return items;
    });
  }

  Stream<EntryDetailBundle?> watchEntryDetail(int entryId) {
    final entryStream = (select(lexicalEntries)
          ..where((t) => t.id.equals(entryId)))
        .watchSingleOrNull();

    return entryStream.asyncMap((entry) async {
      if (entry == null) return null;
      final examples = await (select(entryExamples)
            ..where((t) => t.entryId.equals(entryId))
            ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
          .get();
      final transitions = await (select(stateTransitions)
            ..where((t) => t.entryId.equals(entryId))
            ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
          .get();
      final card = await (select(fsrsCards)
            ..where((t) => t.entryId.equals(entryId) & t.isActive.equals(true))
            ..limit(1))
          .getSingleOrNull();

      return EntryDetailBundle(
        entry: entry,
        examples: examples,
        transitions: transitions,
        activeCard: card,
      );
    });
  }

  Future<LexicalEntry?> findByCanonical(String language, String canonical) {
    final key = normalizeCanonical(canonical);
    return (select(lexicalEntries)
          ..where((t) => t.language.equals(language) & t.canonical.equals(key))
          ..limit(1))
        .getSingleOrNull();
  }

  Future<void> addExampleIfAbsent({
    required int entryId,
    required String kind,
    required String sentence,
    String? sourceBook,
    DateTime? createdAt,
  }) async {
    final trimmed = sentence.trim();
    if (trimmed.isEmpty) return;
    final hash = sha256Hex(normalizeQuote(trimmed));
    await into(entryExamples).insert(
      EntryExamplesCompanion.insert(
        entryId: entryId,
        kind: kind,
        sentence: trimmed,
        normalizedHash: hash,
        sourceBook: Value(sourceBook),
        createdAt: createdAt ?? DateTime.now().toUtc(),
      ),
      mode: InsertMode.insertOrIgnore,
    );
  }

  Future<void> updateEntryManual({
    required int entryId,
    required String displayChunk,
    required String category,
    required String register,
    required String note,
    String? b2Original,
    String? newState,
  }) async {
    await db.transaction(() async {
      final current = await (select(lexicalEntries)
            ..where((t) => t.id.equals(entryId)))
          .getSingle();
      final now = DateTime.now().toUtc();
      final targetState = newState ?? current.state;
      final stateChanged = targetState != current.state;

      await (update(lexicalEntries)..where((t) => t.id.equals(entryId))).write(
        LexicalEntriesCompanion(
          displayChunk: Value(displayChunk.trim()),
          category: Value(category),
          register: Value(register),
          note: Value(note.trim()),
          b2Original: Value(
            b2Original != null && b2Original.trim().isNotEmpty
                ? b2Original.trim()
                : null,
          ),
          state: Value(targetState),
          updatedAt: Value(now),
          stateChangedAt: Value(stateChanged ? now : current.stateChangedAt),
        ),
      );

      if (stateChanged) {
        await into(stateTransitions).insert(
          StateTransitionsCompanion.insert(
            entryId: entryId,
            fromState: Value(current.state),
            toState: targetState,
            reason: 'manual',
            createdAt: now,
          ),
        );
      }
    });
  }

  Future<void> deleteEntry(int entryId) {
    return (delete(lexicalEntries)..where((t) => t.id.equals(entryId))).go();
  }

  /// Prioritizes up to [limit] stuck passive targets:
  /// highest FSRS review count without promotion, then oldest stateChangedAt.
  Future<List<LexicalEntry>> getStuckPassiveTargets(
    String language, {
    int limit = 5,
  }) async {
    final passives = await (select(lexicalEntries)
          ..where(
            (t) =>
                t.language.equals(language) &
                t.state.equals('passive_recognized'),
          ))
        .get();
    if (passives.isEmpty) return [];

    final ids = passives.map((e) => e.id).toList();
    final cards = await (select(fsrsCards)
          ..where((t) => t.entryId.isIn(ids) & t.isActive.equals(true)))
        .get();
    final reviewCountByEntry = {for (final c in cards) c.entryId: c.reviewCount};

    passives.sort((a, b) {
      final rcA = reviewCountByEntry[a.id] ?? 0;
      final rcB = reviewCountByEntry[b.id] ?? 0;
      if (rcA != rcB) return rcB.compareTo(rcA);
      return a.stateChangedAt.compareTo(b.stateChangedAt);
    });
    return passives.take(limit).toList();
  }

  Future<List<LexicalEntry>> getRecentInterferences(
    String language, {
    int limit = 5,
  }) {
    return (select(lexicalEntries)
          ..where(
            (t) => t.language.equals(language) & t.isInterference.equals(true),
          )
          ..orderBy([
            (t) => OrderingTerm.desc(t.lastRelapseAt),
            (t) => OrderingTerm.desc(t.updatedAt),
          ])
          ..limit(limit))
        .get();
  }

  Future<FsrsCard?> getActiveCardForEntry(int entryId) {
    return (select(fsrsCards)
          ..where((t) => t.entryId.equals(entryId) & t.isActive.equals(true))
          ..limit(1))
        .getSingleOrNull();
  }
}
