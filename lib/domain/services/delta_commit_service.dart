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
        delta.trackId,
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
        delta.trackId,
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
        delta.trackId,
        inf.canonical,
      );
      if (existing == null) {
        inf.dedupStatus = DeltaDedupStatus.newEntry;
      } else {
        inf.dedupStatus = DeltaDedupStatus.interferenceRelapse;
      }
    }

    for (final gp in delta.grammarPromotions) {
      final existing = await _db.grammarDao.findByCanonical(
        delta.trackId,
        gp.canonical,
      );
      if (existing == null) {
        gp.dedupStatus = DeltaDedupStatus.targetMissing;
      } else if (existing.state == 'applied') {
        gp.dedupStatus = DeltaDedupStatus.alreadyActive;
      } else {
        gp.dedupStatus = DeltaDedupStatus.mergesExisting;
      }
    }

    for (final g in delta.grammarUpdates) {
      final existing = await _db.grammarDao.findByCanonical(
        delta.trackId,
        g.canonical,
      );
      if (existing == null) {
        g.dedupStatus = DeltaDedupStatus.newEntry;
      } else if (existing.state == 'applied') {
        g.dedupStatus = DeltaDedupStatus.alreadyActive;
      } else {
        g.dedupStatus = DeltaDedupStatus.mergesExisting;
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
    var grammarPromotionsApplied = 0;
    var grammarTopicsInserted = 0;
    var grammarTopicsMerged = 0;
    var grammarDrillsAdded = 0;

    await _db.transaction(() async {
      final selectedPromotions =
          delta.promotions.where((p) => p.selected).toList();
      final selectedNewItems = delta.newItems.where((n) => n.selected).toList();
      final selectedInterferences =
          delta.interferences.where((i) => i.selected).toList();

      final sessionId = await _db.into(_db.sessions).insert(
            SessionsCompanion.insert(
              trackId: delta.trackId,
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
        final entry = await _db.lexicalDao.findByCanonical(delta.trackId, key);
        if (entry == null) {
          final id = await _db.into(_db.lexicalEntries).insert(
                LexicalEntriesCompanion.insert(
                  trackId: delta.trackId,
                  canonical: key,
                  displayChunk: p.canonical,
                  category: 'collocation',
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
        final existing =
            await _db.lexicalDao.findByCanonical(delta.trackId, key);
        final accent = (n.basePhrasing != null && n.basePhrasing!.isNotEmpty)
            ? 'sage'
            : 'neutral';
        if (existing == null) {
          final entryId = await _db.into(_db.lexicalEntries).insert(
                LexicalEntriesCompanion.insert(
                  trackId: delta.trackId,
                  canonical: key,
                  displayChunk: n.displayChunk,
                  translation: Value(n.translation),
                  pronunciation: Value(n.pronunciation),
                  category: n.category,
                  register: Value(n.register),
                  state: Value(n.initialState),
                  basePhrasing: Value(n.basePhrasing),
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
            trackId: delta.trackId,
            cloze: n.cloze,
            accentKind: accent,
            dueAt: now,
            forceReactivate: true,
          );
          newItemsInserted++;
        } else {
          await (_db.update(_db.lexicalEntries)
                ..where((t) => t.id.equals(existing.id)))
              .write(
            LexicalEntriesCompanion(
              basePhrasing: Value(existing.basePhrasing ?? n.basePhrasing),
              translation: Value(existing.translation ?? n.translation),
              pronunciation: Value(existing.pronunciation ?? n.pronunciation),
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
          final existingCard =
              await _db.lexicalDao.getActiveCardForEntry(existing.id);
          if (existingCard == null) {
            await _upsertSingleActiveCard(
              entryId: existing.id,
              trackId: delta.trackId,
              cloze: n.cloze,
              accentKind: accent,
              dueAt: now,
              forceReactivate: true,
            );
          }
          itemsMerged++;
        }
      }

      // 3) Interferences (L1 -> L2): enrich existing entry & log relapse if recurring
      for (final inf in selectedInterferences) {
        final key = normalizeCanonical(inf.canonical);
        final existing =
            await _db.lexicalDao.findByCanonical(delta.trackId, key);
        final contextSentence = _resolveInterferenceContextSentence(inf);
        if (existing == null) {
          final entryId = await _db.into(_db.lexicalEntries).insert(
                LexicalEntriesCompanion.insert(
                  trackId: delta.trackId,
                  canonical: key,
                  displayChunk: inf.canonical,
                  translation: Value(inf.translation),
                  pronunciation: Value(inf.pronunciation),
                  category: _categoryForInterferenceType(inf.type),
                  state: const Value('passive_recognized'),
                  isInterference: const Value(true),
                  interferenceType: Value(inf.type),
                  sourceTransfer: Value(inf.sourceTransfer),
                  userSaid: Value(inf.userSaid),
                  naturalTarget: Value(inf.naturalTarget),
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
            trackId: delta.trackId,
            cloze: inf.cloze,
            accentKind: 'terra',
            dueAt: now,
            forceReactivate: true,
          );
          interferencesApplied++;
        } else {
          await (_db.update(_db.lexicalEntries)
                ..where((t) => t.id.equals(existing.id)))
              .write(
            LexicalEntriesCompanion(
              isInterference: const Value(true),
              interferenceType: Value(inf.type),
              sourceTransfer: Value(inf.sourceTransfer),
              userSaid: Value(inf.userSaid),
              naturalTarget: Value(inf.naturalTarget),
              translation: Value(existing.translation ?? inf.translation),
              pronunciation: Value(existing.pronunciation ?? inf.pronunciation),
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
            trackId: delta.trackId,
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

      // 5) Grammar promotions: strict -> applied + user_produced example
      final selectedGrammarPromotions =
          delta.grammarPromotions.where((g) => g.selected).toList();
      for (final gp in selectedGrammarPromotions) {
        final key = normalizeCanonical(gp.canonical);
        final existing =
            await _db.grammarDao.findByCanonical(delta.trackId, key);
        int topicId;
        if (existing == null) {
          topicId = await _db.grammarDao.upsertTopicManual(
            trackId: delta.trackId,
            title: gp.canonical.replaceAll('_', ' '),
            canonicalOverride: key,
            cefrLevel: '',
            category: 'structure',
            state: 'applied',
            formula: '',
            summary: '',
            contrastNote: '',
          );
        } else {
          topicId = existing.id;
          if (existing.state != 'applied') {
            await _db.grammarDao.updateTopicState(existing.id, 'applied');
          }
        }
        if (gp.userExample.isNotEmpty) {
          await _db.grammarDao.addExampleIfAbsent(
            topicId: topicId,
            kind: 'user_produced',
            sentence: gp.userExample,
            createdAt: now,
          );
        }
        grammarPromotionsApplied++;
      }

      // 6) Grammar updates: canonical upsert per (trackId, canonical); never downgrade 'applied'
      final selectedGrammarUpdates =
          delta.grammarUpdates.where((g) => g.selected).toList();
      for (final g in selectedGrammarUpdates) {
        final key = normalizeCanonical(g.canonical);
        final existing =
            await _db.grammarDao.findByCanonical(delta.trackId, key);
        int topicId;
        if (existing == null) {
          topicId = await _db.grammarDao.upsertTopicManual(
            trackId: delta.trackId,
            title: g.title,
            canonicalOverride: key,
            cefrLevel: g.cefrLevel,
            category: g.category,
            state: g.state,
            formula: g.formula,
            summary: g.summary,
            contrastNote: g.contrastNote,
          );
          grammarTopicsInserted++;
        } else {
          topicId = existing.id;
          final nextState = existing.state == 'applied'
              ? 'applied'
              : (g.state == 'applied' || g.state == 'studying')
                  ? g.state
                  : existing.state;
          await (_db.update(_db.grammarTopics)
                ..where((t) => t.id.equals(existing.id)))
              .write(
            GrammarTopicsCompanion(
              title: Value(g.title.isNotEmpty ? g.title : existing.title),
              cefrLevel: Value(
                g.cefrLevel.isNotEmpty ? g.cefrLevel : existing.cefrLevel,
              ),
              category: Value(
                g.category.isNotEmpty ? g.category : existing.category,
              ),
              state: Value(nextState),
              formula: Value(
                g.formula.isNotEmpty ? g.formula : existing.formula,
              ),
              summary: Value(
                g.summary.isNotEmpty ? g.summary : existing.summary,
              ),
              contrastNote: Value(
                g.contrastNote.isNotEmpty
                    ? g.contrastNote
                    : existing.contrastNote,
              ),
              updatedAt: Value(now),
              stateChangedAt: existing.state != nextState
                  ? Value(now)
                  : const Value.absent(),
            ),
          );
          grammarTopicsMerged++;
        }

        for (final ex in g.examples) {
          await _db.grammarDao.addExampleIfAbsent(
            topicId: topicId,
            kind: ex.kind,
            sentence: ex.sentence,
            wrongSentence: ex.wrongSentence,
            translation: ex.translation,
            pronunciation: ex.pronunciation,
            note: ex.note,
            createdAt: now,
          );
        }

        for (final dr in g.drillCards) {
          final added = await _db.grammarDao.addDrillCardIfAbsent(
            topicId: topicId,
            trackId: delta.trackId,
            exerciseType: dr.exerciseType,
            prompt: dr.prompt,
            cue: dr.cue,
            answer: dr.answer,
            pronunciation: dr.pronunciation,
            translation: dr.translation,
            explanation: dr.explanation,
            dueAt: now,
          );
          if (added) grammarDrillsAdded++;
        }
      }
    });

    return DeltaCommitSummary(
      promotionsApplied: promotionsApplied,
      newItemsInserted: newItemsInserted,
      itemsMerged: itemsMerged,
      interferencesApplied: interferencesApplied,
      relapsesRecorded: relapsesRecorded,
      inboxArchived: inboxArchived,
      grammarPromotionsApplied: grammarPromotionsApplied,
      grammarTopicsInserted: grammarTopicsInserted,
      grammarTopicsMerged: grammarTopicsMerged,
      grammarDrillsAdded: grammarDrillsAdded,
    );
  }

  String _resolveInterferenceContextSentence(InterferenceDraft inf) {
    final naturalTarget = inf.naturalTarget.trim();
    final prompt = inf.cloze.prompt.trim();
    final answer = inf.cloze.answer.trim();
    final blankPattern = RegExp(r'_{3,}');
    var reconstructed = '';
    if (blankPattern.hasMatch(prompt) && answer.isNotEmpty) {
      reconstructed = prompt.replaceFirst(blankPattern, answer).trim();
      if (reconstructed.length > naturalTarget.length) {
        return reconstructed;
      }
    }
    return naturalTarget.isNotEmpty ? naturalTarget : reconstructed;
  }

  String _categoryForInterferenceType(String type) {
    switch (type.trim().toLowerCase()) {
      case 'false_friend':
      case 'falso_amico':
        return 'core_vocab';
      case 'auxiliary':
      case 'gender_case':
        return 'grammar_pattern';
      case 'calque':
        return 'collocation';
      case 'preposition':
      case 'syntax':
      case 'word_order':
      default:
        return 'syntax';
    }
  }

  Future<void> _upsertSingleActiveCard({
    required int entryId,
    required String trackId,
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
              trackId: trackId,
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
