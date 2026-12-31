import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:profero/core/platform/android_bridge.dart';
import 'package:profero/core/theme/profero_tokens.dart';
import 'package:profero/core/utils/canonical_normalizer.dart';
import 'package:profero/data/db/daos/fsrs_dao.dart';
import 'package:profero/data/db/daos/settings_dao.dart';
import 'package:profero/domain/services/delta_parser.dart';
import 'package:profero/domain/services/readest_parser.dart';
import 'package:profero/features/fsrs/fsrs_review_screen.dart';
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
  /// 1) LLM JSON delta v1.0 -> Review & Confirm (Step 2)
  /// 2) Readest export (.json/.md/.txt) -> Readest Import Sheet
  /// 3) Plain text quote -> Quick Capture Sheet
  void _routeIncomingShare(IncomingSharePayload payload) {
    if (!mounted) return;
    final body = payload.body.trim();
    if (body.isEmpty) return;

    if (DeltaParser.looksLikeDeltaPayload(body)) {
      final lang = ref.read(activeLanguageProvider);
      final parsed = DeltaParser.parse(body, fallbackLanguage: lang);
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
      fallbackLanguage: ref.read(activeLanguageProvider),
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

  Future<void> _copyBriefAndOpenSheet() async {
    final lang = ref.read(activeLanguageProvider);
    final brief = await ref.read(briefBuilderProvider).build(lang);
    await Clipboard.setData(ClipboardData(text: brief.jsonPayload));
    await ref.read(databaseProvider).settingsDao.setValue(
          SettingKeys.lastBriefCopiedAt,
          DateTime.now().toUtc().toIso8601String(),
        );
    if (!mounted) return;
    await SessionBriefSheet.show(context, brief);
  }

  Future<void> _openFsrsQueue() async {
    final lang = ref.read(activeLanguageProvider);
    final settings = await ref.read(databaseProvider).settingsDao.getSettings();
    final queue = await ref.read(databaseProvider).fsrsDao.getDueQueue(
          lang,
          dailyNewCap: settings.dailyNewCap,
        );
    if (!mounted) return;
    if (queue.isEmpty) {
      showProferoToast(
        context,
        title: 'Queue clear',
        subtitle: 'No FSRS cards are due for ${lang.toUpperCase()} right now.',
      );
      return;
    }
    final completed = await FsrsReviewScreen.open(
      context,
      queue: queue,
      language: lang,
    );
    if (!mounted || completed == 0) return;
    showProferoToast(
      context,
      title: 'Review complete',
      subtitle: '$completed card(s) scheduled with FSRS.',
    );
  }

  Future<void> _openSingleEntryReview(int entryId) async {
    final db = ref.read(databaseProvider);
    final detail = await db.lexicalDao.watchEntryDetail(entryId).first;
    if (!mounted || detail?.activeCard == null) return;
    await FsrsReviewScreen.open(
      context,
      queue: [
        ReviewQueueItem(card: detail!.activeCard!, entry: detail.entry),
      ],
      language: detail.entry.language,
    );
  }

  @override
  Widget build(BuildContext context) {
    final activeLang = ref.watch(activeLanguageProvider);
    final activeTab = ref.watch(activeTabProvider);

    return Scaffold(
      backgroundColor: ProferoColors.amoled,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            ProferoHeader(
              activeLanguage: activeLang,
              onLanguageChanged: (lang) =>
                  ref.read(activeLanguageProvider.notifier).setLanguage(lang),
              onOpenSettings: () => SettingsScreen.open(context),
            ),
            Expanded(
              child: Stack(
                children: [
                  IndexedStack(
                    index: activeTab,
                    children: [
                      TodayScreen(
                        onOpenFsrs: _openFsrsQueue,
                        onOpenInbox: () =>
                            ref.read(activeTabProvider.notifier).setTab(1),
                        onCopyBrief: _copyBriefAndOpenSheet,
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
                        onOpenReadestImport: () =>
                            ReadestImportSheet.show(context),
                        onOpenQuickCapture: () =>
                            QuickCaptureSheet.show(context),
                        onCopyBrief: _copyBriefAndOpenSheet,
                      ),
                      LexiconScreen(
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
