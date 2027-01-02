import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:profero/core/platform/android_bridge.dart';
import 'package:profero/core/theme/profero_tokens.dart';
import 'package:profero/core/utils/canonical_normalizer.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/data/db/daos/fsrs_dao.dart';
import 'package:profero/data/db/daos/settings_dao.dart';
import 'package:profero/domain/services/delta_parser.dart';
import 'package:profero/domain/services/fsrs_service.dart';
import 'package:profero/domain/services/readest_parser.dart';
import 'package:profero/features/fsrs/fsrs_review_screen.dart';
import 'package:profero/features/grammar/grammar_screen.dart';
import 'package:profero/features/handshake/sheets/json_import_sheet.dart';
import 'package:profero/features/handshake/sheets/session_brief_sheet.dart';
import 'package:profero/features/inbox/inbox_screen.dart';
import 'package:profero/features/inbox/sheets/quick_capture_sheet.dart';
import 'package:profero/features/inbox/sheets/readest_import_sheet.dart';
import 'package:profero/features/lexicon/lexicon_screen.dart';
import 'package:profero/features/settings/settings_screen.dart';
import 'package:profero/features/shared/floating_bottom_nav.dart';
import 'package:profero/features/shared/profero_header.dart';
import 'package:profero/features/shared/profero_widgets.dart';
import 'package:profero/features/today/today_screen.dart';
import 'package:profero/features/tracks/track_setup_screen.dart';
import 'package:profero/features/tracks/track_switcher_sheet.dart';
import 'package:profero/providers/app_providers.dart';

class AppShell extends ConsumerStatefulWidget {
  const AppShell({super.key});

  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell>
    with WidgetsBindingObserver {
  StreamSubscription<IncomingSharePayload>? _shareSub;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initShareListener();
      _checkClipboardSmart();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _shareSub?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _checkClipboardSmart();
    }
  }

  Future<void> _initShareListener() async {
    final bridge = ref.read(androidBridgeProvider);
    _shareSub = bridge.onShareReceived.listen(_routeIncomingShare);
    final initial = await bridge.getInitialShare();
    if (initial != null && mounted) {
      _routeIncomingShare(initial);
    }
  }

  /// 3-way Android Share router:
  /// 1) LLM JSON delta -> Review & Confirm (Step 2)
  /// 2) Readest / Markdown export -> Import Sheet
  /// 3) Plain text quote -> Quick Capture Sheet
  Future<void> _routeIncomingShare(IncomingSharePayload payload) async {
    if (!mounted) return;
    final body = payload.body.trim();
    if (body.isEmpty) return;

    final tracks = await ref.read(databaseProvider).tracksDao.getAllTracks();
    if (!mounted || tracks.isEmpty) return;

    if (DeltaParser.looksLikeDeltaPayload(body)) {
      final fallbackId = ref.read(activeTrackIdProvider) ?? tracks.first.id;
      final parsed = DeltaParser.parse(
        body,
        tracks: tracks,
        fallbackTrackId: fallbackId,
      );
      if (parsed.isOk) {
        JsonImportSheet.show(
          context,
          initialRawText: body,
          initialDelta: parsed.delta,
        );
      } else {
        JsonImportSheet.show(context, initialRawText: body);
      }
      return;
    }

    if (payload.type == 'file' ||
        ReadestParser.looksLikeReadestExport(body, fileName: payload.fileName)) {
      ReadestImportSheet.show(
        context,
        initialContent: body,
        initialFileName: payload.fileName,
      );
      return;
    }

    QuickCaptureSheet.show(
      context,
      initialText: body,
      fromShare: true,
    );
  }

  /// Smart Session clipboard detection (avoids Android 12+ paste toast spam).
  Future<void> _checkClipboardSmart() async {
    final db = ref.read(databaseProvider);
    final settings = await db.settingsDao.getSettings();
    if (settings.clipboardMode == 'off') return;

    if (settings.clipboardMode == 'smart') {
      final lastBrief = settings.lastBriefCopiedAt;
      if (lastBrief == null) return;
      final elapsed = DateTime.now().toUtc().difference(lastBrief.toUtc());
      if (elapsed > const Duration(minutes: 90)) return;
    }

    final tracks = await db.tracksDao.getAllTracks();
    if (tracks.isEmpty) return;

    final bridge = ref.read(androidBridgeProvider);
    final hasText = await bridge.hasPlainTextClipboard();
    if (!hasText) return;

    final clip = await Clipboard.getData(Clipboard.kTextPlain);
    final raw = clip?.text?.trim() ?? '';
    if (raw.isEmpty || !DeltaParser.looksLikeDeltaPayload(raw)) return;

    final hash = sha256Hex(raw);
    if (hash == settings.lastClipboardHash) return;

    final parsed = DeltaParser.parse(
      raw,
      tracks: tracks,
      fallbackTrackId: ref.read(activeTrackIdProvider) ?? tracks.first.id,
    );
    if (!parsed.isOk || !mounted) return;

    ref.read(clipboardCandidateProvider.notifier).setCandidate(
          ClipboardCandidate(
            hash: hash,
            rawText: raw,
            delta: parsed.delta!,
          ),
        );
  }

  Future<void> _dismissClipboard() async {
    final cand = ref.read(clipboardCandidateProvider);
    ref.read(clipboardCandidateProvider.notifier).clear();
    if (cand != null) {
      await ref
          .read(databaseProvider)
          .settingsDao
          .setValue(SettingKeys.lastClipboardHash, cand.hash);
    }
  }

  Future<void> _copyBriefAndOpenSheet(LanguageTrack track) async {
    final settings = await ref.read(databaseProvider).settingsDao.getSettings();
    final brief = await ref.read(briefBuilderProvider).build(track);
    await Clipboard.setData(
      ClipboardData(
        text: brief.textToCopy(
          includeSystemPrompt: settings.includePromptInBrief,
        ),
      ),
    );
    await ref.read(databaseProvider).settingsDao.setValue(
          SettingKeys.lastBriefCopiedAt,
          DateTime.now().toUtc().toIso8601String(),
        );
    if (!mounted) return;
    await SessionBriefSheet.show(context, track: track, initialBrief: brief);
  }

  Future<void> _openFsrsQueue(LanguageTrack track) async {
    final db = ref.read(databaseProvider);
    final settings = await db.settingsDao.getSettings();
    final lexicalQueue = await db.fsrsDao.getDueQueue(
      track.id,
      dailyNewCap: settings.dailyNewCap,
    );
    final grammarQueue = await db.grammarDao.getDueGrammarQueue(track.id);
    if (!mounted) return;
    final unified = <UnifiedReviewItem>[
      ...lexicalQueue.map(LexicalReviewItem.new),
      ...grammarQueue.map(GrammarReviewItem.new),
    ];
    if (unified.isEmpty) {
      showProferoToast(
        context,
        title: 'Queue clear',
        subtitle:
            'No FSRS cards are due for ${track.targetLangName} right now.',
      );
      return;
    }
    final completed = await FsrsReviewScreen.open(
      context,
      queue: unified,
      track: track,
    );
    if (!mounted || completed == 0) return;
    showProferoToast(
      context,
      title: 'Review complete',
      subtitle: '$completed card(s) scheduled with FSRS.',
    );
  }

  Future<void> _openGrammarDrillQueue(
    LanguageTrack track, {
    int? topicId,
  }) async {
    final grammarQueue = await ref.read(databaseProvider).grammarDao.getDueGrammarQueue(
          track.id,
          topicId: topicId,
          includeUpcomingForSingleTopic: topicId != null,
        );
    if (!mounted) return;
    if (grammarQueue.isEmpty) {
      showProferoToast(
        context,
        title: 'No drills available',
        subtitle: topicId != null
            ? 'Run Study with LLM or Edit to add drill cards.'
            : 'No grammar drills are due right now.',
      );
      return;
    }
    final completed = await FsrsReviewScreen.open(
      context,
      queue: grammarQueue.map(GrammarReviewItem.new).toList(),
      track: track,
    );
    if (!mounted || completed == 0) return;
    showProferoToast(
      context,
      title: 'Drills complete',
      subtitle: '$completed grammar drill(s) scheduled with FSRS.',
    );
  }

  Future<void> _openSingleEntryReview(int entryId) async {
    final db = ref.read(databaseProvider);
    final detail = await db.lexicalDao.watchEntryDetail(entryId).first;
    if (!mounted || detail?.activeCard == null) return;
    final track = await db.tracksDao.getById(detail!.entry.trackId);
    if (!mounted || track == null) return;
    await FsrsReviewScreen.open(
      context,
      queue: [
        LexicalReviewItem(
          ReviewQueueItem(card: detail.activeCard!, entry: detail.entry),
        ),
      ],
      track: track,
    );
  }

  @override
  Widget build(BuildContext context) {
    final tracksAsync = ref.watch(tracksStreamProvider);
    final activeTrack = ref.watch(activeTrackProvider);
    final activeTab = ref.watch(activeTabProvider);

    // Avoid flashing Onboarding before Drift emits existing tracks.
    if (tracksAsync.isLoading && !tracksAsync.hasValue) {
      return const Scaffold(backgroundColor: ProferoColors.amoled);
    }

    if (activeTrack == null) {
      return const TrackSetupScreen.onboarding();
    }

    return Scaffold(
      backgroundColor: ProferoColors.amoled,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            ProferoHeader(
              activeTrack: activeTrack,
              onOpenTrackSwitcher: () => TrackSwitcherSheet.show(context),
              onOpenSettings: () => SettingsScreen.open(context),
            ),
            Expanded(
              child: Stack(
                children: [
                  IndexedStack(
                    index: activeTab,
                    children: [
                      TodayScreen(
                        track: activeTrack,
                        onOpenFsrs: () => _openFsrsQueue(activeTrack),
                        onOpenInbox: () =>
                            ref.read(activeTabProvider.notifier).setTab(1),
                        onCopyBrief: () => _copyBriefAndOpenSheet(activeTrack),
                        onOpenJsonImport: () => JsonImportSheet.show(context),
                        onReviewClipboard: (cand) {
                          JsonImportSheet.show(
                            context,
                            initialRawText: cand.rawText,
                            initialDelta: cand.delta,
                          );
                        },
                        onDismissClipboard: _dismissClipboard,
                      ),
                      InboxScreen(
                        track: activeTrack,
                        onOpenReadestImport: () =>
                            ReadestImportSheet.show(context),
                        onOpenQuickCapture: () =>
                            QuickCaptureSheet.show(context),
                        onCopyBrief: () => _copyBriefAndOpenSheet(activeTrack),
                      ),
                      GrammarScreen(
                        track: activeTrack,
                        onDrillAllDue: () =>
                            _openGrammarDrillQueue(activeTrack),
                        onDrillTopic: (topicId) => _openGrammarDrillQueue(
                          activeTrack,
                          topicId: topicId,
                        ),
                      ),
                      LexiconScreen(
                        track: activeTrack,
                        onReviewEntryCard: (target) =>
                            _openSingleEntryReview(target.entryId),
                      ),
                    ],
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: FloatingBottomNav(
                      activeIndex: activeTab,
                      onSelected: (idx) =>
                          ref.read(activeTabProvider.notifier).setTab(idx),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
