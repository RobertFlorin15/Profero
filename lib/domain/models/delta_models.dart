class ClozeDraft {
  ClozeDraft({
    required this.prompt,
    required this.answer,
    this.hint = '',
  });

  String prompt;
  String answer;
  String hint;
}

class PromotionDraft {
  PromotionDraft({
    required this.canonical,
    required this.userExample,
    this.selected = true,
    this.dedupStatus = DeltaDedupStatus.newEntry,
  });

  String canonical;
  String userExample;
  bool selected;
  DeltaDedupStatus dedupStatus;
}

class NewItemDraft {
  NewItemDraft({
    required this.canonical,
    required this.displayChunk,
    required this.category,
    required this.register,
    required this.initialState,
    required this.contextSentence,
    required this.note,
    required this.cloze,
    this.translation,
    this.pronunciation,
    this.basePhrasing,
    this.selected = true,
    this.dedupStatus = DeltaDedupStatus.newEntry,
  });

  String canonical;
  String displayChunk;
  String? translation;
  String? pronunciation;
  String category;
  String register;
  String initialState; // 'passive_recognized' | 'unknown'
  String? basePhrasing;
  String contextSentence;
  String note;
  ClozeDraft cloze;
  bool selected;
  DeltaDedupStatus dedupStatus;
}

class InterferenceDraft {
  InterferenceDraft({
    required this.canonical,
    required this.type,
    required this.sourceTransfer,
    required this.userSaid,
    required this.naturalTarget,
    required this.note,
    required this.cloze,
    this.translation,
    this.pronunciation,
    this.selected = true,
    this.dedupStatus = DeltaDedupStatus.newEntry,
  });

  String canonical;
  String type; // false_friend | calque | preposition | syntax | auxiliary | gender_case | word_order
  String sourceTransfer;
  String userSaid;
  String naturalTarget;
  String? translation;
  String? pronunciation;
  String note;
  ClozeDraft cloze;
  bool selected;
  DeltaDedupStatus dedupStatus;
}

enum DeltaDedupStatus {
  newEntry,
  mergesExisting,
  alreadyActive,
  interferenceRelapse,
  targetMissing,
}

class GrammarPromotionDraft {
  GrammarPromotionDraft({
    required this.canonical,
    required this.userExample,
    this.selected = true,
    this.dedupStatus = DeltaDedupStatus.newEntry,
  });

  String canonical;
  String userExample;
  bool selected;
  DeltaDedupStatus dedupStatus;
}

class GrammarExampleDraft {
  GrammarExampleDraft({
    required this.kind,
    required this.sentence,
    this.wrongSentence,
    this.translation,
    this.pronunciation,
    this.note = '',
  });

  String kind; // 'correct' | 'contrast' | 'user_produced'
  String sentence;
  String? wrongSentence;
  String? translation;
  String? pronunciation;
  String note;
}

class GrammarDrillDraft {
  GrammarDrillDraft({
    required this.exerciseType,
    required this.prompt,
    this.cue = '',
    required this.answer,
    this.pronunciation,
    this.translation,
    this.explanation = '',
  });

  String exerciseType; // 'cloze' | 'conjugate' | 'transform' | 'error_fix'
  String prompt;
  String cue;
  String answer;
  String? pronunciation;
  String? translation;
  String explanation;
}

class GrammarTopicDraft {
  GrammarTopicDraft({
    required this.canonical,
    required this.title,
    this.cefrLevel = '',
    this.category = 'structure',
    this.state = 'queued',
    this.formula = '',
    this.summary = '',
    this.contrastNote = '',
    this.examples = const [],
    this.drillCards = const [],
    this.selected = true,
    this.dedupStatus = DeltaDedupStatus.newEntry,
  });

  String canonical;
  String title;
  String cefrLevel;
  String category;
  String state; // 'queued' | 'studying' | 'applied'
  String formula;
  String summary;
  String contrastNote;
  List<GrammarExampleDraft> examples;
  List<GrammarDrillDraft> drillCards;
  bool selected;
  DeltaDedupStatus dedupStatus;
}

class SessionDelta {
  SessionDelta({
    required this.schemaVersion,
    required this.trackId,
    required this.sessionSummary,
    required this.processedInboxIds,
    required this.promotions,
    required this.newItems,
    required this.interferences,
    this.grammarPromotions = const [],
    this.grammarUpdates = const [],
    this.languageHint,
  });

  final String schemaVersion;
  String trackId;
  final String? languageHint;
  final String sessionSummary;
  final List<String> processedInboxIds;
  final List<PromotionDraft> promotions;
  final List<NewItemDraft> newItems;
  final List<InterferenceDraft> interferences;
  final List<GrammarPromotionDraft> grammarPromotions;
  final List<GrammarTopicDraft> grammarUpdates;

  int get selectedChangeCount =>
      promotions.where((p) => p.selected).length +
      newItems.where((n) => n.selected).length +
      interferences.where((i) => i.selected).length +
      grammarPromotions.where((g) => g.selected).length +
      grammarUpdates.where((g) => g.selected).length;

  int get selectedDrillCardCount => grammarUpdates
      .where((g) => g.selected)
      .fold<int>(0, (sum, g) => sum + g.drillCards.length);

  int get duplicateMergeCount =>
      newItems
          .where((n) =>
              n.dedupStatus == DeltaDedupStatus.mergesExisting ||
              n.dedupStatus == DeltaDedupStatus.alreadyActive)
          .length +
      interferences
          .where((i) => i.dedupStatus == DeltaDedupStatus.interferenceRelapse)
          .length +
      grammarUpdates
          .where((g) =>
              g.dedupStatus == DeltaDedupStatus.mergesExisting ||
              g.dedupStatus == DeltaDedupStatus.alreadyActive)
          .length;
}

class DeltaParseResult {
  const DeltaParseResult.ok(this.delta, {this.wasAutoRepaired = false})
      : error = null;
  const DeltaParseResult.err(this.error)
      : delta = null,
        wasAutoRepaired = false;

  final SessionDelta? delta;
  final String? error;
  final bool wasAutoRepaired;

  bool get isOk => delta != null;
}

class DeltaCommitSummary {
  const DeltaCommitSummary({
    required this.promotionsApplied,
    required this.newItemsInserted,
    required this.itemsMerged,
    required this.interferencesApplied,
    required this.relapsesRecorded,
    required this.inboxArchived,
    this.grammarPromotionsApplied = 0,
    this.grammarTopicsInserted = 0,
    this.grammarTopicsMerged = 0,
    this.grammarDrillsAdded = 0,
  });

  final int promotionsApplied;
  final int newItemsInserted;
  final int itemsMerged;
  final int interferencesApplied;
  final int relapsesRecorded;
  final int inboxArchived;
  final int grammarPromotionsApplied;
  final int grammarTopicsInserted;
  final int grammarTopicsMerged;
  final int grammarDrillsAdded;

  int get totalChanges =>
      promotionsApplied +
      newItemsInserted +
      itemsMerged +
      interferencesApplied +
      grammarPromotionsApplied +
      grammarTopicsInserted +
      grammarTopicsMerged;
}
