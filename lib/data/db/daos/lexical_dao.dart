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
    this.upgradesOnly = false,
    this.interferencesOnly = false,
  });

  final String searchQuery;
  final Set<String> states;
  final Set<String> categories;
  final Set<String> registers;
  final bool upgradesOnly;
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
    bool? upgradesOnly,
    bool? interferencesOnly,
  }) {
    return LexiconFilter(
      searchQuery: searchQuery ?? this.searchQuery,
      states: states ?? this.states,
      categories: categories ?? this.categories,
      registers: registers ?? this.registers,
      upgradesOnly: upgradesOnly ?? this.upgradesOnly,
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
    required this.upgrades,
    required this.interferences,
    required this.interferenceByType,
  });

  final int unknown;
  final int passive;
  final int active;
  final int upgrades;
  final int interferences;
  final Map<String, int> interferenceByType;

  int get total => unknown + passive + active;

  static const LexiconCounts empty = LexiconCounts(
    unknown: 0,
    passive: 0,
    active: 0,
    upgrades: 0,
    interferences: 0,
    interferenceByType: {},
  );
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

  Stream<LexiconCounts> watchCounts(String trackId) {
    final query = select(lexicalEntries)
      ..where((t) => t.trackId.equals(trackId));
    return query.watch().map((rows) {
      var unknown = 0;
      var passive = 0;
      var active = 0;
      var upgrades = 0;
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
        if (row.basePhrasing != null && row.basePhrasing!.trim().isNotEmpty) {
          upgrades++;
        }
        if (row.isInterference) {
          interferences++;
          final rawType = (row.interferenceType ?? 'other').toLowerCase();
          final key = rawType == 'falso_amico' ? 'false_friend' : rawType;
          byType[key] = (byType[key] ?? 0) + 1;
        }
      }

      return LexiconCounts(
        unknown: unknown,
        passive: passive,
        active: active,
        upgrades: upgrades,
        interferences: interferences,
        interferenceByType: byType,
      );
    });
  }

  Stream<List<LexicalEntryListItem>> watchFilteredEntries(
    String trackId,
    LexiconFilter filter,
  ) {
    final entryStream = (select(lexicalEntries)
          ..where((t) => t.trackId.equals(trackId))
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
        .watch();

    return entryStream.asyncMap((entries) async {
      final q = filter.searchQuery.trim().toLowerCase();
      final filtered = entries.where((e) {
        if (filter.interferencesOnly && !e.isInterference) return false;
        if (filter.upgradesOnly &&
            (e.basePhrasing == null || e.basePhrasing!.trim().isEmpty)) {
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
          ..write((ex.sourceLabel ?? '').toLowerCase());
      }
      final cardByEntry = {for (final c in cards) c.entryId: c};

      final items = <LexicalEntryListItem>[];
      for (final entry in filtered) {
        if (q.isNotEmpty) {
          final haystack = [
            entry.canonical,
            entry.displayChunk.toLowerCase(),
            (entry.translation ?? '').toLowerCase(),
            (entry.pronunciation ?? '').toLowerCase(),
            entry.note.toLowerCase(),
            entry.category.toLowerCase(),
            entry.register.toLowerCase(),
            (entry.basePhrasing ?? '').toLowerCase(),
            (entry.sourceTransfer ?? '').toLowerCase(),
            (entry.naturalTarget ?? '').toLowerCase(),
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

  Future<LexicalEntry?> findByCanonical(String trackId, String canonical) {
    final key = normalizeCanonical(canonical);
    return (select(lexicalEntries)
          ..where((t) => t.trackId.equals(trackId) & t.canonical.equals(key))
          ..limit(1))
        .getSingleOrNull();
  }

  Future<void> addExampleIfAbsent({
    required int entryId,
    required String kind,
    required String sentence,
    String? sourceLabel,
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
        sourceLabel: Value(sourceLabel),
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
    String? translation,
    String? pronunciation,
    String? basePhrasing,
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
          translation: Value(
            translation != null && translation.trim().isNotEmpty
                ? translation.trim()
                : null,
          ),
          pronunciation: Value(
            pronunciation != null && pronunciation.trim().isNotEmpty
                ? pronunciation.trim()
                : null,
          ),
          category: Value(category),
          register: Value(register),
          note: Value(note.trim()),
          basePhrasing: Value(
            basePhrasing != null && basePhrasing.trim().isNotEmpty
                ? basePhrasing.trim()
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
    String trackId, {
    int limit = 5,
  }) async {
    final passives = await (select(lexicalEntries)
          ..where(
            (t) =>
                t.trackId.equals(trackId) &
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

  /// Returns up to [limit] recent `unknown` items for beginner sessions when
  /// passive targets are still empty.
  Future<List<LexicalEntry>> getRecentUnknownTargets(
    String trackId, {
    int limit = 3,
  }) {
    return (select(lexicalEntries)
          ..where((t) => t.trackId.equals(trackId) & t.state.equals('unknown'))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)])
          ..limit(limit))
        .get();
  }

  Future<List<LexicalEntry>> getRecentInterferences(
    String trackId, {
    int limit = 5,
  }) {
    return (select(lexicalEntries)
          ..where(
            (t) => t.trackId.equals(trackId) & t.isInterference.equals(true),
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
