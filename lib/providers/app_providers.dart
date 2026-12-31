import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:profero/core/platform/android_bridge.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/data/db/daos/fsrs_dao.dart';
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

class ActiveLanguageNotifier extends Notifier<String> {
  @override
  String build() {
    final loaded = ref.watch(settingsStreamProvider).value;
    return loaded?.activeLang ?? 'en';
  }

  Future<void> setLanguage(String lang) async {
    final normalized = lang == 'it' ? 'it' : 'en';
    state = normalized;
    await ref
        .read(databaseProvider)
        .settingsDao
        .setValue(SettingKeys.activeLang, normalized);
  }
}

final activeLanguageProvider =
    NotifierProvider<ActiveLanguageNotifier, String>(ActiveLanguageNotifier.new);

class ActiveTabNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void setTab(int index) => state = index.clamp(0, 2);
}

final activeTabProvider =
    NotifierProvider<ActiveTabNotifier, int>(ActiveTabNotifier.new);

final fsrsServiceProvider = Provider<FsrsService>((ref) {
  final retention = ref.watch(settingsStreamProvider).value?.desiredRetention ?? 0.90;
  return FsrsService(desiredRetention: retention);
});

final todayTelemetryProvider = StreamProvider<TodayTelemetry>((ref) {
  final lang = ref.watch(activeLanguageProvider);
  final dailyCap = ref.watch(settingsStreamProvider).value?.dailyNewCap ?? 10;
  return ref
      .watch(databaseProvider)
      .fsrsDao
      .watchTelemetry(lang, dailyNewCap: dailyCap);
});

final pendingInboxProvider = StreamProvider<List<InboxItem>>((ref) {
  final lang = ref.watch(activeLanguageProvider);
  return ref.watch(databaseProvider).inboxDao.watchPending(lang);
});

final pendingInboxCountProvider = StreamProvider<int>((ref) {
  final lang = ref.watch(activeLanguageProvider);
  return ref.watch(databaseProvider).inboxDao.watchPendingCount(lang);
});

final lexiconCountsProvider = StreamProvider<LexiconCounts>((ref) {
  final lang = ref.watch(activeLanguageProvider);
  return ref.watch(databaseProvider).lexicalDao.watchCounts(lang);
});

class LexiconFilterNotifier extends Notifier<LexiconFilter> {
  @override
  LexiconFilter build() => const LexiconFilter(states: {'passive_recognized'});

  void setSegment(String segment) {
    final currentSearch = state.searchQuery;
    switch (segment) {
      case 'active':
        state = LexiconFilter(
          searchQuery: currentSearch,
          states: const {'active_used'},
        );
        break;
      case 'diffs':
        state = LexiconFilter(
          searchQuery: currentSearch,
          c1DiffsOnly: true,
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
      c1DiffsOnly: false,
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
  final lang = ref.watch(activeLanguageProvider);
  final filter = ref.watch(lexiconFilterProvider);
  return ref.watch(databaseProvider).lexicalDao.watchFilteredEntries(lang, filter);
});

final entryDetailProvider =
    StreamProvider.family<EntryDetailBundle?, int>((ref, entryId) {
  return ref.watch(databaseProvider).lexicalDao.watchEntryDetail(entryId);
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
