import 'package:drift/drift.dart';
import 'package:profero/core/utils/canonical_normalizer.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/domain/models/delta_models.dart';

class DeltaCommitService {
  DeltaCommitService(this._db);

  final AppDatabase _db;

  /// Annotates each draft row with its live deduplication status against SQLite.
  Future<SessionDelta> annotateDedupStatus(SessionDelta delta) async {
    for (final p in delta.promotions) {
      final existing = await _db.lexicalDao.findByCanonical(
        delta.language,
        p.canonical,
      );
      if (existing == null) {
        p.dedupStatus = DeltaDedupStatus.targetMissing;
      } else if (existing.state == 'active_used') {
        p.dedupStatus = DeltaDedupStatus.alreadyActive;
      } else {
        p.dedupStatus = DeltaDedupStatus.mergesExisting;
      }
    }

    for (final n in delta.newItems) {
      final existing = await _db.lexicalDao.findByCanonical(
        delta.language,
        n.canonical,
      );
      if (existing == null) {
        n.dedupStatus = DeltaDedupStatus.newEntry;
      } else if (existing.state == 'active_used') {
        n.dedupStatus = DeltaDedupStatus.alreadyActive;
      } else {
        n.dedupStatus = DeltaDedupStatus.mergesExisting;
      }
    }

    for (final inf in delta.interferences) {
      final existing = await _db.lexicalDao.findByCanonical(
        delta.language,
        inf.canonical,
      );
      if (existing == null) {
        inf.dedupStatus = DeltaDedupStatus.newEntry;
      } else {
        inf.dedupStatus = DeltaDedupStatus.interferenceRelapse;
      }
    }

    return delta;
  }

  /// Atomically commits all selected delta items, logs state transitions,
  /// schedules FSRS cloze cards, and archives processed inbox IDs.
  Future<DeltaCommitSummary> commit(SessionDelta delta) async {
    final now = DateTime.now().toUtc();
    var promotionsApplied = 0;
    var newItemsInserted = 0;
    var itemsMerged = 0;
    var interferencesApplied = 0;
    var relapsesRecorded = 0;
    var inboxArchived = 0;

    await _db.transaction(() async {
      final selectedPromotions = delta.promotions.where((p) => p.selected).toList();
      final selectedNewItems = delta.newItems.where((n) => n.selected).toList();
      final selectedInterferences =
          delta.interferences.where((i) => i.selected).toList();

      final sessionId = await _db.into(_db.sessions).insert(
            SessionsCompanion.insert(
              language: delta.language,
              summary: delta.sessionSummary,
              importedAt: now,
              promotionsCount: Value(selectedPromotions.length),
              newItemsCount: Value(selectedNewItems.length),
              interferencesCount: Value(selectedInterferences.length),
              processedInboxCount: Value(delta.processedInboxIds.length),
            ),
          );

      // 1) Promotions: strict passive/unknown -> active_used transition
      for (final p in selectedPromotions) {
        final key = normalizeCanonical(p.canonical);
        var entry = await _db.lexicalDao.findByCanonical(delta.language, key);
        if (entry == null) {
          // If LLM promoted a chunk not yet in SQLite, create it directly as active_used
          final id = await _db.into(_db.lexicalEntries).insert(
                LexicalEntriesCompanion.insert(
                  language: delta.language,
                  canonical: key,
                  displayChunk: p.canonical,
                  category: delta.language == 'it' ? 'vocab_adult' : 'collocation',
                  state: const Value('active_used'),
                  createdAt: now,
                  updatedAt: now,
                  stateChangedAt: now,
                ),
              );
          await _db.into(_db.stateTransitions).insert(
                StateTransitionsCompanion.insert(
                  entryId: id,
                  fromState: const Value(null),
                  toState: 'active_used',
                  reason: 'llm_promotion',
                  sessionId: Value(sessionId),
                  createdAt: now,
                ),
              );
          if (p.userExample.isNotEmpty) {
            await _db.lexicalDao.addExampleIfAbsent(
              entryId: id,
              kind: 'user_produced',
              sentence: p.userExample,
              createdAt: now,
            );
          }
          promotionsApplied++;
          continue;
        }

        if (entry.state != 'active_used') {
          await (_db.update(_db.lexicalEntries)
                ..where((t) => t.id.equals(entry.id)))
              .write(
            LexicalEntriesCompanion(
              state: const Value('active_used'),
              updatedAt: Value(now),
              stateChangedAt: Value(now),
            ),
          );
          await _db.into(_db.stateTransitions).insert(
                StateTransitionsCompanion.insert(
                  entryId: entry.id,
                  fromState: Value(entry.state),
                  toState: 'active_used',
                  reason: 'llm_promotion',
                  sessionId: Value(sessionId),
                  createdAt: now,
                ),
              );
        } else {
          await (_db.update(_db.lexicalEntries)
                ..where((t) => t.id.equals(entry.id)))
              .write(LexicalEntriesCompanion(updatedAt: Value(now)));
        }

        if (p.userExample.isNotEmpty) {
          await _db.lexicalDao.addExampleIfAbsent(
            entryId: entry.id,
            kind: 'user_produced',
            sentence: p.userExample,
            createdAt: now,
          );
        }
        promotionsApplied++;
      }

      // 2) New items: canonical dedup; never downgrade active_used
      for (final n in selectedNewItems) {
        final key = normalizeCanonical(n.canonical);
        final existing = await _db.lexicalDao.findByCanonical(delta.language, key);
        if (existing == null) {
          final entryId = await _db.into(_db.lexicalEntries).insert(
                LexicalEntriesCompanion.insert(
                  language: delta.language,
                  canonical: key,
                  displayChunk: n.displayChunk,
                  category: n.category,
                  register: Value(n.register),
                  state: Value(n.initialState),
                  b2Original: Value(n.b2Original),
                  note: Value(n.note),
                  createdAt: now,
                  updatedAt: now,
                  stateChangedAt: now,
                ),
              );
          await _db.lexicalDao.addExampleIfAbsent(
            entryId: entryId,
            kind: 'context',
            sentence: n.contextSentence,
            createdAt: now,
          );
          await _db.into(_db.stateTransitions).insert(
                StateTransitionsCompanion.insert(
                  entryId: entryId,
                  fromState: const Value(null),
                  toState: n.initialState,
                  reason: 'import',
                  sessionId: Value(sessionId),
                  createdAt: now,
                ),
              );
          await _upsertSingleActiveCard(
            entryId: entryId,
            language: delta.language,
            cloze: n.cloze,
            accentKind: delta.language == 'en' ? 'sage' : 'neutral',
            dueAt: now,
            forceReactivate: true,
          );
          newItemsInserted++;
        } else {
          // Merge without downgrading state
          await (_db.update(_db.lexicalEntries)
                ..where((t) => t.id.equals(existing.id)))
              .write(
            LexicalEntriesCompanion(
              b2Original: Value(existing.b2Original ?? n.b2Original),
              note: Value(existing.note.isEmpty ? n.note : existing.note),
              updatedAt: Value(now),
            ),
          );
          await _db.lexicalDao.addExampleIfAbsent(
            entryId: existing.id,
            kind: 'context',
            sentence: n.contextSentence,
            createdAt: now,
          );
          final existingCard = await _db.lexicalDao.getActiveCardForEntry(existing.id);
          if (existingCard == null) {
            await _upsertSingleActiveCard(
              entryId: existing.id,
              language: delta.language,
              cloze: n.cloze,
              accentKind: delta.language == 'en' ? 'sage' : 'neutral',
              dueAt: now,
              forceReactivate: true,
            );
          }
          itemsMerged++;
        }
      }

      // 3) Interferences (RO -> IT): enrich existing entry & log relapse if recurring
      for (final inf in selectedInterferences) {
        final key = normalizeCanonical(inf.canonical);
        final existing = await _db.lexicalDao.findByCanonical(delta.language, key);
        final contextSentence = _resolveInterferenceContextSentence(inf);
        if (existing == null) {
          final entryId = await _db.into(_db.lexicalEntries).insert(
                LexicalEntriesCompanion.insert(
                  language: delta.language,
                  canonical: key,
                  displayChunk: inf.canonical,
                  category: _categoryForInterferenceType(inf.type),
                  state: const Value('passive_recognized'),
                  isInterference: const Value(true),
                  interferenceType: Value(inf.type),
                  roSource: Value(inf.roSource),
                  userSaid: Value(inf.userSaid),
                  naturalIt: Value(inf.naturalIt),
                  note: Value(inf.note),
                  createdAt: now,
                  updatedAt: now,
                  stateChangedAt: now,
                  lastRelapseAt: Value(now),
                ),
              );
          await _db.lexicalDao.addExampleIfAbsent(
            entryId: entryId,
            kind: 'context',
            sentence: contextSentence,
            createdAt: now,
          );
          await _db.into(_db.stateTransitions).insert(
                StateTransitionsCompanion.insert(
                  entryId: entryId,
                  fromState: const Value(null),
                  toState: 'passive_recognized',
                  reason: 'import',
                  sessionId: Value(sessionId),
                  createdAt: now,
                ),
              );
          await _upsertSingleActiveCard(
            entryId: entryId,
            language: delta.language,
            cloze: inf.cloze,
            accentKind: 'terra',
            dueAt: now,
            forceReactivate: true,
          );
          interferencesApplied++;
        } else {
          // Relapse: mark as interference, log transition, reactivate card immediately
          await (_db.update(_db.lexicalEntries)
                ..where((t) => t.id.equals(existing.id)))
              .write(
            LexicalEntriesCompanion(
              isInterference: const Value(true),
              interferenceType: Value(inf.type),
              roSource: Value(inf.roSource),
              userSaid: Value(inf.userSaid),
              naturalIt: Value(inf.naturalIt),
              note: Value(inf.note.isNotEmpty ? inf.note : existing.note),
              updatedAt: Value(now),
              lastRelapseAt: Value(now),
            ),
          );
          await _db.lexicalDao.addExampleIfAbsent(
            entryId: existing.id,
            kind: 'context',
            sentence: contextSentence,
            createdAt: now,
          );
          await _db.into(_db.stateTransitions).insert(
                StateTransitionsCompanion.insert(
                  entryId: existing.id,
                  fromState: Value(existing.state),
                  toState: existing.state,
                  reason: 'interference_relapse',
                  sessionId: Value(sessionId),
                  createdAt: now,
                ),
              );
          await _upsertSingleActiveCard(
            entryId: existing.id,
            language: delta.language,
            cloze: inf.cloze,
            accentKind: 'terra',
            dueAt: now,
            forceReactivate: true,
          );
          interferencesApplied++;
          relapsesRecorded++;
        }
      }

      // 4) Archive processed inbox IDs
      if (delta.processedInboxIds.isNotEmpty) {
        inboxArchived = await _db.inboxDao.markProcessed(delta.processedInboxIds);
      }
    });

    return DeltaCommitSummary(
      promotionsApplied: promotionsApplied,
      newItemsInserted: newItemsInserted,
      itemsMerged: itemsMerged,
      interferencesApplied: interferencesApplied,
      relapsesRecorded: relapsesRecorded,
      inboxArchived: inboxArchived,
    );
  }

  String _resolveInterferenceContextSentence(InterferenceDraft inf) {
    final naturalIt = inf.naturalIt.trim();
    final prompt = inf.cloze.prompt.trim();
    final answer = inf.cloze.answer.trim();
    final blankPattern = RegExp(r'_{3,}');
    var reconstructed = '';
    if (blankPattern.hasMatch(prompt) && answer.isNotEmpty) {
      reconstructed = prompt.replaceFirst(blankPattern, answer).trim();
      if (reconstructed.length > naturalIt.length) {
        return reconstructed;
      }
    }
    return naturalIt.isNotEmpty ? naturalIt : reconstructed;
  }

  String _categoryForInterferenceType(String type) {
    switch (type.trim().toLowerCase()) {
      case 'falso_amico':
        return 'vocab_adult';
      case 'auxiliary':
        return 'grammar_structure';
      case 'calque':
        return 'collocation';
      case 'preposition':
      case 'syntax':
      default:
        return 'syntax';
    }
  }

  Future<void> _upsertSingleActiveCard({
    required int entryId,
    required String language,
    required ClozeDraft cloze,
    required String accentKind,
    required DateTime dueAt,
    required bool forceReactivate,
  }) async {
    final existingCard = await _db.lexicalDao.getActiveCardForEntry(entryId);
    if (existingCard == null) {
      await _db.into(_db.fsrsCards).insert(
            FsrsCardsCompanion.insert(
              entryId: entryId,
              language: language,
              prompt: cloze.prompt,
              answer: cloze.answer,
              hint: Value(cloze.hint),
              accentKind: Value(accentKind),
              isActive: const Value(true),
              fsrsState: const Value(1),
              step: const Value(0),
              dueAt: dueAt,
            ),
          );
    } else if (forceReactivate) {
      await (_db.update(_db.fsrsCards)
            ..where((t) => t.id.equals(existingCard.id)))
          .write(
        FsrsCardsCompanion(
          prompt: Value(cloze.prompt),
          answer: Value(cloze.answer),
          hint: Value(cloze.hint),
          accentKind: Value(accentKind),
          dueAt: Value(dueAt),
        ),
      );
    }
  }
}
