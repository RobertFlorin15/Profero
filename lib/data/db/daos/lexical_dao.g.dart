// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lexical_dao.dart';

// ignore_for_file: type=lint
mixin _$LexicalDaoMixin on DatabaseAccessor<AppDatabase> {
  $LanguageTracksTable get languageTracks => attachedDatabase.languageTracks;
  $LexicalEntriesTable get lexicalEntries => attachedDatabase.lexicalEntries;
  $EntryExamplesTable get entryExamples => attachedDatabase.entryExamples;
  $SessionsTable get sessions => attachedDatabase.sessions;
  $StateTransitionsTable get stateTransitions =>
      attachedDatabase.stateTransitions;
  $FsrsCardsTable get fsrsCards => attachedDatabase.fsrsCards;
  LexicalDaoManager get managers => LexicalDaoManager(this);
}

class LexicalDaoManager {
  final _$LexicalDaoMixin _db;
  LexicalDaoManager(this._db);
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
  $$EntryExamplesTableTableManager get entryExamples =>
      $$EntryExamplesTableTableManager(_db.attachedDatabase, _db.entryExamples);
  $$SessionsTableTableManager get sessions =>
      $$SessionsTableTableManager(_db.attachedDatabase, _db.sessions);
  $$StateTransitionsTableTableManager get stateTransitions =>
      $$StateTransitionsTableTableManager(
        _db.attachedDatabase,
        _db.stateTransitions,
      );
  $$FsrsCardsTableTableManager get fsrsCards =>
      $$FsrsCardsTableTableManager(_db.attachedDatabase, _db.fsrsCards);
}
