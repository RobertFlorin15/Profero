// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fsrs_dao.dart';

// ignore_for_file: type=lint
mixin _$FsrsDaoMixin on DatabaseAccessor<AppDatabase> {
  $LanguageTracksTable get languageTracks => attachedDatabase.languageTracks;
  $LexicalEntriesTable get lexicalEntries => attachedDatabase.lexicalEntries;
  $FsrsCardsTable get fsrsCards => attachedDatabase.fsrsCards;
  $FsrsReviewLogsTable get fsrsReviewLogs => attachedDatabase.fsrsReviewLogs;
  $SessionsTable get sessions => attachedDatabase.sessions;
  $StateTransitionsTable get stateTransitions =>
      attachedDatabase.stateTransitions;
  $GrammarTopicsTable get grammarTopics => attachedDatabase.grammarTopics;
  $GrammarCardsTable get grammarCards => attachedDatabase.grammarCards;
  $GrammarReviewLogsTable get grammarReviewLogs =>
      attachedDatabase.grammarReviewLogs;
  FsrsDaoManager get managers => FsrsDaoManager(this);
}

class FsrsDaoManager {
  final _$FsrsDaoMixin _db;
  FsrsDaoManager(this._db);
  $$LanguageTracksTableTableManager get languageTracks =>
      $$LanguageTracksTableTableManager(
        _db.attachedDatabase,
        _db.languageTracks,
      );
  $$LexicalEntriesTableTableManager get lexicalEntries =>
      $$LexicalEntriesTableTableManager(
        _db.attachedDatabase,
        _db.lexicalEntries,
      );
  $$FsrsCardsTableTableManager get fsrsCards =>
      $$FsrsCardsTableTableManager(_db.attachedDatabase, _db.fsrsCards);
  $$FsrsReviewLogsTableTableManager get fsrsReviewLogs =>
      $$FsrsReviewLogsTableTableManager(
        _db.attachedDatabase,
        _db.fsrsReviewLogs,
      );
  $$SessionsTableTableManager get sessions =>
      $$SessionsTableTableManager(_db.attachedDatabase, _db.sessions);
  $$StateTransitionsTableTableManager get stateTransitions =>
      $$StateTransitionsTableTableManager(
        _db.attachedDatabase,
        _db.stateTransitions,
      );
  $$GrammarTopicsTableTableManager get grammarTopics =>
      $$GrammarTopicsTableTableManager(_db.attachedDatabase, _db.grammarTopics);
  $$GrammarCardsTableTableManager get grammarCards =>
      $$GrammarCardsTableTableManager(_db.attachedDatabase, _db.grammarCards);
  $$GrammarReviewLogsTableTableManager get grammarReviewLogs =>
      $$GrammarReviewLogsTableTableManager(
        _db.attachedDatabase,
        _db.grammarReviewLogs,
      );
}
