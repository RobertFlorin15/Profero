// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grammar_dao.dart';

// ignore_for_file: type=lint
mixin _$GrammarDaoMixin on DatabaseAccessor<AppDatabase> {
  $LanguageTracksTable get languageTracks => attachedDatabase.languageTracks;
  $GrammarTopicsTable get grammarTopics => attachedDatabase.grammarTopics;
  $GrammarExamplesTable get grammarExamples => attachedDatabase.grammarExamples;
  $GrammarCardsTable get grammarCards => attachedDatabase.grammarCards;
  $GrammarReviewLogsTable get grammarReviewLogs =>
      attachedDatabase.grammarReviewLogs;
  GrammarDaoManager get managers => GrammarDaoManager(this);
}

class GrammarDaoManager {
  final _$GrammarDaoMixin _db;
  GrammarDaoManager(this._db);
  $$LanguageTracksTableTableManager get languageTracks =>
      $$LanguageTracksTableTableManager(
        _db.attachedDatabase,
        _db.languageTracks,
      );
  $$GrammarTopicsTableTableManager get grammarTopics =>
      $$GrammarTopicsTableTableManager(_db.attachedDatabase, _db.grammarTopics);
  $$GrammarExamplesTableTableManager get grammarExamples =>
      $$GrammarExamplesTableTableManager(
        _db.attachedDatabase,
        _db.grammarExamples,
      );
  $$GrammarCardsTableTableManager get grammarCards =>
      $$GrammarCardsTableTableManager(_db.attachedDatabase, _db.grammarCards);
  $$GrammarReviewLogsTableTableManager get grammarReviewLogs =>
      $$GrammarReviewLogsTableTableManager(
        _db.attachedDatabase,
        _db.grammarReviewLogs,
      );
}
