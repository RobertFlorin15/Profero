import 'package:drift/drift.dart';

class LexicalEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get language => text()(); // 'en' | 'it'
  TextColumn get canonical => text()(); // lowercase deduplication key
  TextColumn get displayChunk => text()();
  TextColumn get category => text()();
  TextColumn get register => text().withDefault(const Constant('neutral'))();
  TextColumn get state =>
      text().withDefault(const Constant('passive_recognized'))();
  BoolColumn get isInterference =>
      boolean().withDefault(const Constant(false))();
  TextColumn get b2Original => text().nullable()();
  TextColumn get interferenceType => text().nullable()();
  TextColumn get roSource => text().nullable()();
  TextColumn get userSaid => text().nullable()();
  TextColumn get naturalIt => text().nullable()();
  TextColumn get note => text().withDefault(const Constant(''))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get stateChangedAt => dateTime()();
  DateTimeColumn get lastRelapseAt => dateTime().nullable()();

  @override
  List<Set<Column>> get uniqueKeys => [
        {language, canonical},
      ];
}

class EntryExamples extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get entryId => integer().references(
        LexicalEntries,
        #id,
        onDelete: KeyAction.cascade,
      )();
  TextColumn get kind => text()(); // 'context' | 'user_produced' | 'reading_quote'
  TextColumn get sentence => text()();
  TextColumn get normalizedHash => text()();
  TextColumn get sourceBook => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  List<Set<Column>> get uniqueKeys => [
        {entryId, normalizedHash},
      ];
}

class Sessions extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get language => text()(); // 'en' | 'it'
  TextColumn get summary => text()();
  DateTimeColumn get importedAt => dateTime()();
  IntColumn get promotionsCount => integer().withDefault(const Constant(0))();
  IntColumn get newItemsCount => integer().withDefault(const Constant(0))();
  IntColumn get interferencesCount =>
      integer().withDefault(const Constant(0))();
  IntColumn get processedInboxCount =>
      integer().withDefault(const Constant(0))();
}

class StateTransitions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get entryId => integer().references(
        LexicalEntries,
        #id,
        onDelete: KeyAction.cascade,
      )();
  TextColumn get fromState => text().nullable()();
  TextColumn get toState => text()();
  TextColumn get reason => text()(); // 'import' | 'fsrs_graduated' | 'llm_promotion' | 'manual' | 'interference_relapse'
  IntColumn get sessionId => integer().nullable().references(
        Sessions,
        #id,
        onDelete: KeyAction.setNull,
      )();
  DateTimeColumn get createdAt => dateTime()();
}

class FsrsCards extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get entryId => integer().references(
        LexicalEntries,
        #id,
        onDelete: KeyAction.cascade,
      )();
  TextColumn get language => text()(); // 'en' | 'it'
  TextColumn get prompt => text()(); // full sentence containing _____
  TextColumn get answer => text()();
  TextColumn get hint => text().withDefault(const Constant(''))();
  TextColumn get accentKind =>
      text().withDefault(const Constant('sage'))(); // 'sage' | 'terra' | 'neutral'
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  IntColumn get fsrsState =>
      integer().withDefault(const Constant(1))(); // 1=learning 2=review 3=relearning
  IntColumn get step => integer().nullable()();
  RealColumn get stability => real().nullable()();
  RealColumn get difficulty => real().nullable()();
  DateTimeColumn get dueAt => dateTime()();
  DateTimeColumn get lastReviewAt => dateTime().nullable()();
  IntColumn get reviewCount => integer().withDefault(const Constant(0))();
}

class FsrsReviewLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get cardId => integer().references(
        FsrsCards,
        #id,
        onDelete: KeyAction.cascade,
      )();
  IntColumn get entryId => integer().references(
        LexicalEntries,
        #id,
        onDelete: KeyAction.cascade,
      )();
  TextColumn get language => text()();
  IntColumn get rating => integer()(); // 1=again 2=hard 3=good 4=easy
  DateTimeColumn get reviewAt => dateTime()();
  IntColumn get stateBefore => integer()();
  RealColumn get stabilityAfter => real().nullable()();
  RealColumn get difficultyAfter => real().nullable()();
}

class InboxItems extends Table {
  TextColumn get id => text()();
  TextColumn get language => text()(); // 'en' | 'it'
  TextColumn get textContent => text().named('text')();
  TextColumn get normalizedHash => text()();
  TextColumn get bookTitle => text().withDefault(const Constant('Shared Capture'))();
  TextColumn get chapter => text().nullable()();
  TextColumn get cfi => text().nullable()();
  TextColumn get rawColor => text().nullable()();
  TextColumn get intent => text()();
  TextColumn get sourceType =>
      text()(); // 'readest_json' | 'readest_md' | 'share' | 'manual'
  BoolColumn get isSelected => boolean().withDefault(const Constant(false))();
  BoolColumn get isProcessed => boolean().withDefault(const Constant(false))();
  DateTimeColumn get processedAt => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class AppSettings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}
