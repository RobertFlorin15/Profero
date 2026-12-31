import 'package:drift/drift.dart';
import 'package:profero/core/utils/canonical_normalizer.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/data/db/tables.dart';

part 'inbox_dao.g.dart';

class InboxInsertCandidate {
  const InboxInsertCandidate({
    required this.language,
    required this.text,
    required this.bookTitle,
    required this.intent,
    required this.sourceType,
    this.chapter,
    this.cfi,
    this.rawColor,
    this.isSelected = false,
  });

  final String language;
  final String text;
  final String bookTitle;
  final String? chapter;
  final String? cfi;
  final String? rawColor;
  final String intent;
  final String sourceType;
  final bool isSelected;
}

@DriftAccessor(tables: [InboxItems])
class InboxDao extends DatabaseAccessor<AppDatabase> with _$InboxDaoMixin {
  InboxDao(super.db);

  Stream<List<InboxItem>> watchPending(String language) {
    return (select(inboxItems)
          ..where(
            (t) => t.language.equals(language) & t.isProcessed.equals(false),
          )
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch();
  }

  Stream<int> watchPendingCount(String language) {
    return customSelect(
      'SELECT COUNT(*) AS cnt FROM inbox_items WHERE language = ? AND is_processed = 0',
      variables: [Variable.withString(language)],
      readsFrom: {inboxItems},
    ).watchSingle().map((row) => row.read<int>('cnt'));
  }

  Future<List<InboxItem>> getSelected(String language) {
    return (select(inboxItems)
          ..where(
            (t) =>
                t.language.equals(language) &
                t.isProcessed.equals(false) &
                t.isSelected.equals(true),
          )
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .get();
  }

  Future<Set<String>> getExistingHashesAndCfis(String language) async {
    final all = await (select(inboxItems)
          ..where((t) => t.language.equals(language)))
        .get();
    final set = <String>{};
    for (final item in all) {
      set.add(item.normalizedHash);
      if (item.cfi != null && item.cfi!.trim().isNotEmpty) {
        set.add('cfi:${item.cfi!.trim()}');
      }
    }
    return set;
  }

  Future<String> insertSingle(InboxInsertCandidate candidate) async {
    final now = DateTime.now().toUtc();
    final id = '${candidate.language}_inb_${now.microsecondsSinceEpoch}';
    final hash = computeInboxHash(candidate.bookTitle, candidate.text);
    await into(inboxItems).insert(
      InboxItemsCompanion.insert(
        id: id,
        language: candidate.language,
        textContent: candidate.text.trim(),
        normalizedHash: hash,
        bookTitle: Value(
          candidate.bookTitle.trim().isEmpty
              ? 'Shared Capture'
              : candidate.bookTitle.trim(),
        ),
        chapter: Value(candidate.chapter?.trim()),
        cfi: Value(candidate.cfi?.trim()),
        rawColor: Value(candidate.rawColor?.trim().toLowerCase()),
        intent: candidate.intent,
        sourceType: candidate.sourceType,
        isSelected: Value(candidate.isSelected),
        createdAt: now,
      ),
    );
    return id;
  }

  Future<int> insertBatchDedup(List<InboxInsertCandidate> candidates) async {
    if (candidates.isEmpty) return 0;
    final lang = candidates.first.language;
    final existing = await getExistingHashesAndCfis(lang);
    var inserted = 0;
    final baseMicros = DateTime.now().toUtc().microsecondsSinceEpoch;

    await db.transaction(() async {
      for (var i = 0; i < candidates.length; i++) {
        final c = candidates[i];
        final hash = computeInboxHash(c.bookTitle, c.text);
        final cfiKey =
            c.cfi != null && c.cfi!.trim().isNotEmpty ? 'cfi:${c.cfi!.trim()}' : null;
        if (existing.contains(hash) ||
            (cfiKey != null && existing.contains(cfiKey))) {
          continue;
        }
        existing.add(hash);
        if (cfiKey != null) existing.add(cfiKey);

        final id = '${c.language}_rd_${baseMicros + i}';
        await into(inboxItems).insert(
          InboxItemsCompanion.insert(
            id: id,
            language: c.language,
            textContent: c.text.trim(),
            normalizedHash: hash,
            bookTitle: Value(
              c.bookTitle.trim().isEmpty ? 'Readest Import' : c.bookTitle.trim(),
            ),
            chapter: Value(c.chapter?.trim()),
            cfi: Value(c.cfi?.trim()),
            rawColor: Value(c.rawColor?.trim().toLowerCase()),
            intent: c.intent,
            sourceType: c.sourceType,
            isSelected: Value(c.isSelected),
            createdAt: DateTime.now().toUtc(),
          ),
        );
        inserted++;
      }
    });
    return inserted;
  }

  Future<void> toggleSelected(String id, bool selected) {
    return (update(inboxItems)..where((t) => t.id.equals(id))).write(
      InboxItemsCompanion(isSelected: Value(selected)),
    );
  }

  Future<void> deleteItem(String id) {
    return (delete(inboxItems)..where((t) => t.id.equals(id))).go();
  }

  Future<int> markProcessed(List<String> ids) async {
    if (ids.isEmpty) return 0;
    final now = DateTime.now().toUtc();
    return (update(inboxItems)..where((t) => t.id.isIn(ids))).write(
      InboxItemsCompanion(
        isProcessed: const Value(true),
        isSelected: const Value(false),
        processedAt: Value(now),
      ),
    );
  }

  static String computeInboxHash(String bookTitle, String quote) {
    return sha256Hex('${normalizeQuote(bookTitle)}|${normalizeQuote(quote)}');
  }
}
