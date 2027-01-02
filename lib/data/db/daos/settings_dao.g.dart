// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_dao.dart';

// ignore_for_file: type=lint
mixin _$SettingsDaoMixin on DatabaseAccessor<AppDatabase> {
  $AppSettingsTable get appSettings => attachedDatabase.appSettings;
  $LanguageTracksTable get languageTracks => attachedDatabase.languageTracks;
  $LexicalEntriesTable get lexicalEntries => attachedDatabase.lexicalEntries;
  $InboxItemsTable get inboxItems => attachedDatabase.inboxItems;
  $SessionsTable get sessions => attachedDatabase.sessions;
  $GrammarTopicsTable get grammarTopics => attachedDatabase.grammarTopics;
  SettingsDaoManager get managers => SettingsDaoManager(this);
}

class SettingsDaoManager {
  final _$SettingsDaoMixin _db;
  SettingsDaoManager(this._db);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db.attachedDatabase, _db.appSettings);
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
  $$InboxItemsTableTableManager get inboxItems =>
      $$InboxItemsTableTableManager(_db.attachedDatabase, _db.inboxItems);
  $$SessionsTableTableManager get sessions =>
      $$SessionsTableTableManager(_db.attachedDatabase, _db.sessions);
  $$GrammarTopicsTableTableManager get grammarTopics =>
      $$GrammarTopicsTableTableManager(_db.attachedDatabase, _db.grammarTopics);
}
