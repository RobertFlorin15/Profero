import 'package:drift/drift.dart';

class LanguageTracks extends Table {
  TextColumn get id => text()();
  TextColumn get targetLangCode => text()();
  TextColumn get targetLangName => text()();
  TextColumn get nativeLangCode => text()();
  TextColumn get nativeLangName => text()();
  TextColumn get scenario => text()(); // 'beginner' | 'level_up' | 'reactivation'
  TextColumn get currentLevel => text()();
  TextColumn get targetLevel => text()();
  BoolColumn get trackInterference =>
      boolean().withDefault(const Constant(false))();
  TextColumn get interferenceLangCode => text().nullable()();
  TextColumn get interferenceLangName => text().nullable()();
  BoolColumn get usesNonLatinScript =>
      boolean().withDefault(const Constant(false))();
  TextColumn get personalContext => text().withDefault(const Constant(''))();
  TextColumn get focusTopicsJson => text().withDefault(const Constant('[]'))();
  TextColumn get customSystemPrompt => text().nullable()();
  TextColumn get colorMapJson => text().withDefault(const Constant('{}'))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class LexicalEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get trackId => text().references(
        LanguageTracks,
        #id,
        onDelete: KeyAction.cascade,
      )();
  TextColumn get canonical => text()(); // lowercase deduplication key
  TextColumn get displayChunk => text()();
  TextColumn get translation => text().nullable()();
  TextColumn get pronunciation => text().nullable()();
  TextColumn get category => text()();
  TextColumn get register => text().withDefault(const Constant('neutral'))();
  TextColumn get state =>
      text().withDefault(const Constant('passive_recognized'))();
  BoolColumn get isInterference =>
      boolean().withDefault(const Constant(false))();
  TextColumn get basePhrasing => text().nullable()();
  TextColumn get interferenceType => text().nullable()();
  TextColumn get sourceTransfer => text().nullable()();
  TextColumn get userSaid => text().nullable()();
  TextColumn get naturalTarget => text().nullable()();
  TextColumn get note => text().withDefault(const Constant(''))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get stateChangedAt => dateTime()();
  DateTimeColumn get lastRelapseAt => dateTime().nullable()();

  @override
  List<Set<Column>> get uniqueKeys => [
        {trackId, canonical},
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
  TextColumn get sourceLabel => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  List<Set<Column>> get uniqueKeys => [
        {entryId, normalizedHash},
      ];
}

class Sessions extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get trackId => text().references(
        LanguageTracks,
        #id,
        onDelete: KeyAction.cascade,
      )();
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
  TextColumn get trackId => text().references(
        LanguageTracks,
        #id,
        onDelete: KeyAction.cascade,
      )();
  TextColumn get prompt => text()(); // full sentence containing _____
  TextColumn get answer => text()();
  TextColumn get hint => text().withDefault(const Constant(''))();
  TextColumn get accentKind =>
      text().withDefault(const Constant('neutral'))(); // 'sage' | 'terra' | 'neutral'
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
  TextColumn get trackId => text().references(
        LanguageTracks,
        #id,
        onDelete: KeyAction.cascade,
      )();
  IntColumn get rating => integer()(); // 1=again 2=hard 3=good 4=easy
  DateTimeColumn get reviewAt => dateTime()();
  IntColumn get stateBefore => integer()();
  RealColumn get stabilityAfter => real().nullable()();
  RealColumn get difficultyAfter => real().nullable()();
}

class InboxItems extends Table {
  TextColumn get id => text()();
  TextColumn get trackId => text().references(
        LanguageTracks,
        #id,
        onDelete: KeyAction.cascade,
      )();
  TextColumn get textContent => text().named('text')();
  TextColumn get normalizedHash => text()();
  TextColumn get sourceTitle =>
      text().withDefault(const Constant('Quick Capture'))();
  TextColumn get section => text().nullable()();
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

class GrammarTopics extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get trackId => text().references(
        LanguageTracks,
        #id,
        onDelete: KeyAction.cascade,
      )();
  TextColumn get canonical => text()();
  TextColumn get title => text()();
  TextColumn get cefrLevel => text().withDefault(const Constant(''))();
  TextColumn get category => text().withDefault(const Constant('structure'))();
  TextColumn get state =>
      text().withDefault(const Constant('queued'))(); // 'queued' | 'studying' | 'applied'
  TextColumn get formula => text().withDefault(const Constant(''))();
  TextColumn get summary => text().withDefault(const Constant(''))();
  TextColumn get contrastNote => text().withDefault(const Constant(''))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get stateChangedAt => dateTime()();

  @override
  List<Set<Column>> get uniqueKeys => [
        {trackId, canonical},
      ];
}

class GrammarExamples extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get topicId => integer().references(
        GrammarTopics,
        #id,
        onDelete: KeyAction.cascade,
      )();
  TextColumn get kind =>
      text().withDefault(const Constant('correct'))(); // 'correct' | 'contrast' | 'user_produced'
  TextColumn get sentence => text()();
  TextColumn get wrongSentence => text().nullable()();
  TextColumn get translation => text().nullable()();
  TextColumn get pronunciation => text().nullable()();
  TextColumn get note => text().withDefault(const Constant(''))();
  TextColumn get normalizedHash => text()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  List<Set<Column>> get uniqueKeys => [
        {topicId, normalizedHash},
      ];
}

class GrammarCards extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get topicId => integer().references(
        GrammarTopics,
        #id,
        onDelete: KeyAction.cascade,
      )();
  TextColumn get trackId => text().references(
        LanguageTracks,
        #id,
        onDelete: KeyAction.cascade,
      )();
  TextColumn get exerciseType =>
      text().withDefault(const Constant('cloze'))(); // 'cloze' | 'conjugate' | 'transform' | 'error_fix'
  TextColumn get prompt => text()();
  TextColumn get cue => text().withDefault(const Constant(''))();
  TextColumn get answer => text()();
  TextColumn get pronunciation => text().nullable()();
  TextColumn get translation => text().nullable()();
  TextColumn get explanation => text().withDefault(const Constant(''))();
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

class GrammarReviewLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get cardId => integer().references(
        GrammarCards,
        #id,
        onDelete: KeyAction.cascade,
      )();
  IntColumn get topicId => integer().references(
        GrammarTopics,
        #id,
        onDelete: KeyAction.cascade,
      )();
  TextColumn get trackId => text().references(
        LanguageTracks,
        #id,
        onDelete: KeyAction.cascade,
      )();
  IntColumn get rating => integer()(); // 1=again 2=hard 3=good 4=easy
  DateTimeColumn get reviewAt => dateTime()();
  IntColumn get stateBefore => integer()();
  RealColumn get stabilityAfter => real().nullable()();
  RealColumn get difficultyAfter => real().nullable()();
}
