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

class SessionDelta {
  SessionDelta({
    required this.schemaVersion,
    required this.trackId,
    required this.sessionSummary,
    required this.processedInboxIds,
    required this.promotions,
    required this.newItems,
    required this.interferences,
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

  int get selectedChangeCount =>
      promotions.where((p) => p.selected).length +
      newItems.where((n) => n.selected).length +
      interferences.where((i) => i.selected).length;

  int get duplicateMergeCount =>
      newItems
          .where((n) =>
              n.dedupStatus == DeltaDedupStatus.mergesExisting ||
              n.dedupStatus == DeltaDedupStatus.alreadyActive)
          .length +
      interferences
          .where((i) => i.dedupStatus == DeltaDedupStatus.interferenceRelapse)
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
  });

  final int promotionsApplied;
  final int newItemsInserted;
  final int itemsMerged;
  final int interferencesApplied;
  final int relapsesRecorded;
  final int inboxArchived;

  int get totalChanges =>
      promotionsApplied + newItemsInserted + itemsMerged + interferencesApplied;
}
