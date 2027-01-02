import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:profero/core/platform/android_bridge.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/data/db/daos/fsrs_dao.dart';
import 'package:profero/data/db/daos/grammar_dao.dart';
import 'package:profero/data/db/daos/lexical_dao.dart';
import 'package:profero/data/db/daos/settings_dao.dart';
import 'package:profero/domain/models/delta_models.dart';
import 'package:profero/domain/services/backup_service.dart';
import 'package:profero/domain/services/brief_builder.dart';
import 'package:profero/domain/services/delta_commit_service.dart';
import 'package:profero/domain/services/fsrs_service.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase.open();
  ref.onDispose(db.close);
  return db;
});

final androidBridgeProvider = Provider<AndroidBridge>((ref) {
  final bridge = AndroidBridge();
  ref.onDispose(bridge.dispose);
  return bridge;
});

final deltaCommitServiceProvider = Provider<DeltaCommitService>(
  (ref) => DeltaCommitService(ref.watch(databaseProvider)),
);

final briefBuilderProvider = Provider<BriefBuilder>(
  (ref) => BriefBuilder(ref.watch(databaseProvider)),
);

final backupServiceProvider = Provider<BackupService>(
  (ref) => BackupService(ref.watch(databaseProvider)),
);

final settingsStreamProvider = StreamProvider<ProferoSettings>(
  (ref) => ref.watch(databaseProvider).settingsDao.watchSettings(),
);

final dbSummaryStatsProvider = StreamProvider<DbSummaryStats>(
  (ref) => ref.watch(databaseProvider).settingsDao.watchDbStats(),
);

final tracksStreamProvider = StreamProvider<List<LanguageTrack>>(
  (ref) => ref.watch(databaseProvider).tracksDao.watchAllTracks(),
);

class ActiveTrackIdNotifier extends Notifier<String?> {
  @override
  String? build() {
    final tracks = ref.watch(tracksStreamProvider).value;
    final savedId = ref.watch(settingsStreamProvider).value?.activeTrackId;
    if (tracks == null) return savedId;
    if (tracks.isEmpty) return null;
    if (savedId != null && tracks.any((t) => t.id == savedId)) {
      return savedId;
    }
    return tracks.first.id;
  }

  Future<void> setTrack(String trackId) async {
    state = trackId;
    await ref
        .read(databaseProvider)
        .settingsDao
        .setValue(SettingKeys.activeTrackId, trackId);
  }
}

final activeTrackIdProvider =
    NotifierProvider<ActiveTrackIdNotifier, String?>(ActiveTrackIdNotifier.new);

final activeTrackProvider = Provider<LanguageTrack?>((ref) {
  final tracks = ref.watch(tracksStreamProvider).value;
  final activeId = ref.watch(activeTrackIdProvider);
  if (tracks == null || tracks.isEmpty) return null;
  if (activeId == null) return tracks.first;
  for (final t in tracks) {
    if (t.id == activeId) return t;
  }
  return tracks.first;
});

class ActiveTabNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void setTab(int index) => state = index.clamp(0, 3);
}

final activeTabProvider =
    NotifierProvider<ActiveTabNotifier, int>(ActiveTabNotifier.new);

final fsrsServiceProvider = Provider<FsrsService>((ref) {
  final retention =
      ref.watch(settingsStreamProvider).value?.desiredRetention ?? 0.90;
  return FsrsService(desiredRetention: retention);
});

final todayTelemetryProvider = StreamProvider<TodayTelemetry>((ref) {
  final trackId = ref.watch(activeTrackIdProvider);
  if (trackId == null) return Stream.value(TodayTelemetry.empty());
  final dailyCap = ref.watch(settingsStreamProvider).value?.dailyNewCap ?? 10;
  return ref
      .watch(databaseProvider)
      .fsrsDao
      .watchTelemetry(trackId, dailyNewCap: dailyCap);
});

final pendingInboxProvider = StreamProvider<List<InboxItem>>((ref) {
  final trackId = ref.watch(activeTrackIdProvider);
  if (trackId == null) return Stream.value(const <InboxItem>[]);
  return ref.watch(databaseProvider).inboxDao.watchPending(trackId);
});

final pendingInboxCountProvider = StreamProvider<int>((ref) {
  final trackId = ref.watch(activeTrackIdProvider);
  if (trackId == null) return Stream.value(0);
  return ref.watch(databaseProvider).inboxDao.watchPendingCount(trackId);
});

final lexiconCountsProvider = StreamProvider<LexiconCounts>((ref) {
  final trackId = ref.watch(activeTrackIdProvider);
  if (trackId == null) return Stream.value(LexiconCounts.empty);
  return ref.watch(databaseProvider).lexicalDao.watchCounts(trackId);
});

class LexiconFilterNotifier extends Notifier<LexiconFilter> {
  @override
  LexiconFilter build() => const LexiconFilter(states: {'passive_recognized'});

  void setSegment(String segment) {
    final currentSearch = state.searchQuery;
    switch (segment) {
      case 'new':
        state = LexiconFilter(
          searchQuery: currentSearch,
          states: const {'unknown'},
        );
        break;
      case 'active':
        state = LexiconFilter(
          searchQuery: currentSearch,
          states: const {'active_used'},
        );
        break;
      case 'upgrades':
        state = LexiconFilter(
          searchQuery: currentSearch,
          upgradesOnly: true,
        );
        break;
      case 'trap':
        state = LexiconFilter(
          searchQuery: currentSearch,
          interferencesOnly: true,
        );
        break;
      case 'passive':
      default:
        state = LexiconFilter(
          searchQuery: currentSearch,
          states: const {'passive_recognized'},
        );
    }
  }

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void toggleState(String value) {
    final next = Set<String>.from(state.states);
    if (!next.remove(value)) next.add(value);
    state = state.copyWith(
      states: next,
      upgradesOnly: false,
      interferencesOnly: false,
    );
  }

  void toggleCategory(String value) {
    final next = Set<String>.from(state.categories);
    if (!next.remove(value)) next.add(value);
    state = state.copyWith(categories: next);
  }

  void toggleRegister(String value) {
    final next = Set<String>.from(state.registers);
    if (!next.remove(value)) next.add(value);
    state = state.copyWith(registers: next);
  }

  void clearAllFacets() {
    state = const LexiconFilter();
  }
}

final lexiconFilterProvider =
    NotifierProvider<LexiconFilterNotifier, LexiconFilter>(
  LexiconFilterNotifier.new,
);

final filteredLexiconProvider = StreamProvider<List<LexicalEntryListItem>>((ref) {
  final trackId = ref.watch(activeTrackIdProvider);
  if (trackId == null) return Stream.value(const <LexicalEntryListItem>[]);
  final filter = ref.watch(lexiconFilterProvider);
  return ref
      .watch(databaseProvider)
      .lexicalDao
      .watchFilteredEntries(trackId, filter);
});

final entryDetailProvider =
    StreamProvider.family<EntryDetailBundle?, int>((ref, entryId) {
  return ref.watch(databaseProvider).lexicalDao.watchEntryDetail(entryId);
});

class GrammarFilter {
  const GrammarFilter({
    this.segment = 'all',
    this.searchQuery = '',
  });

  final String segment; // 'all' | 'studying' | 'applied' | 'queued'
  final String searchQuery;

  GrammarFilter copyWith({String? segment, String? searchQuery}) =>
      GrammarFilter(
        segment: segment ?? this.segment,
        searchQuery: searchQuery ?? this.searchQuery,
      );
}

class GrammarFilterNotifier extends Notifier<GrammarFilter> {
  @override
  GrammarFilter build() => const GrammarFilter();

  void setSegment(String segment) => state = state.copyWith(segment: segment);

  void setSearchQuery(String query) =>
      state = state.copyWith(searchQuery: query);

  void reset() => state = const GrammarFilter();
}

final grammarFilterProvider =
    NotifierProvider<GrammarFilterNotifier, GrammarFilter>(
  GrammarFilterNotifier.new,
);

final grammarCountsProvider = StreamProvider<GrammarCounts>((ref) {
  final trackId = ref.watch(activeTrackIdProvider);
  if (trackId == null) return Stream.value(GrammarCounts.zero);
  return ref.watch(databaseProvider).grammarDao.watchCounts(trackId);
});

final filteredGrammarTopicsProvider =
    StreamProvider<List<GrammarTopicListItem>>((ref) {
  final trackId = ref.watch(activeTrackIdProvider);
  if (trackId == null) return Stream.value(const <GrammarTopicListItem>[]);
  final filter = ref.watch(grammarFilterProvider);
  return ref.watch(databaseProvider).grammarDao.watchTopics(
        trackId,
        stateFilter: filter.segment,
        searchQuery: filter.searchQuery,
      );
});

final grammarDetailProvider =
    StreamProvider.family<GrammarDetailBundle?, int>((ref, topicId) {
  return ref.watch(databaseProvider).grammarDao.watchTopicDetail(topicId);
});

class ClipboardCandidate {
  const ClipboardCandidate({
    required this.hash,
    required this.rawText,
    required this.delta,
  });

  final String hash;
  final String rawText;
  final SessionDelta delta;
}

class ClipboardCandidateNotifier extends Notifier<ClipboardCandidate?> {
  @override
  ClipboardCandidate? build() => null;

  void setCandidate(ClipboardCandidate? value) => state = value;
  void clear() => state = null;
}

final clipboardCandidateProvider =
    NotifierProvider<ClipboardCandidateNotifier, ClipboardCandidate?>(
  ClipboardCandidateNotifier.new,
);
