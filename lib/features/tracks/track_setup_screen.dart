import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:profero/core/constants/language_catalog.dart';
import 'package:profero/core/theme/profero_tokens.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/data/seed/demo_seed.dart';
import 'package:profero/domain/models/track_extensions.dart';
import 'package:profero/features/shared/profero_widgets.dart';
import 'package:profero/providers/app_providers.dart';

enum TrackSetupMode { onboarding, create, edit }

class TrackSetupScreen extends ConsumerStatefulWidget {
  const TrackSetupScreen({
    super.key,
    required this.mode,
    this.existingTrack,
  });

  const TrackSetupScreen.onboarding({super.key})
      : mode = TrackSetupMode.onboarding,
        existingTrack = null;

  const TrackSetupScreen.create({super.key})
      : mode = TrackSetupMode.create,
        existingTrack = null;

  const TrackSetupScreen.edit({
    super.key,
    required LanguageTrack track,
  })  : mode = TrackSetupMode.edit,
        existingTrack = track;

  final TrackSetupMode mode;
  final LanguageTrack? existingTrack;

  static Future<String?> openCreate(BuildContext context) {
    return Navigator.of(context).push<String>(
      MaterialPageRoute(builder: (_) => const TrackSetupScreen.create()),
    );
  }

  static Future<void> openEdit(BuildContext context, LanguageTrack track) {
    return Navigator.of(context).push<void>(
      MaterialPageRoute(builder: (_) => TrackSetupScreen.edit(track: track)),
    );
  }

  @override
  ConsumerState<TrackSetupScreen> createState() => _TrackSetupScreenState();
}

class _TrackSetupScreenState extends ConsumerState<TrackSetupScreen> {
  late String _targetCode;
  late String _targetName;
  late String _nativeCode;
  late String _nativeName;
  late LearningScenario _scenario;
  late String _currentLevel;
  late String _targetLevel;
  late bool _nonLatinScript;
  late bool _trackInterference;
  String? _interferenceCode;
  String? _interferenceName;
  late List<String> _focusTopics;
  late final TextEditingController _contextCtrl;
  bool _busy = false;

  bool get _isOnboarding => widget.mode == TrackSetupMode.onboarding;
  bool get _isEdit => widget.mode == TrackSetupMode.edit;

  String get _pairLabel {
    final src = (_interferenceCode?.trim().isNotEmpty ?? false)
        ? _interferenceCode!.trim().toUpperCase()
        : _nativeCode.trim().toUpperCase();
    return '$src → ${_targetCode.trim().toUpperCase()}';
  }

  @override
  void initState() {
    super.initState();
    final t = widget.existingTrack;
    if (t != null) {
      _targetCode = t.targetLangCode;
      _targetName = t.targetLangName;
      _nativeCode = t.nativeLangCode;
      _nativeName = t.nativeLangName;
      _scenario = t.learningScenario;
      _currentLevel = t.currentLevel;
      _targetLevel = t.targetLevel;
      _nonLatinScript = t.usesNonLatinScript;
      _trackInterference = t.trackInterference;
      _interferenceCode = t.interferenceLangCode;
      _interferenceName = t.interferenceLangName;
      _focusTopics = List<String>.from(t.focusTopics);
      _contextCtrl = TextEditingController(text: t.personalContext);
    } else {
      final defaultTarget = LanguageCatalog.byCode('en')!;
      final defaultNative = LanguageCatalog.byCode('ro')!;
      _targetCode = defaultTarget.code;
      _targetName = defaultTarget.name;
      _nativeCode = defaultNative.code;
      _nativeName = defaultNative.name;
      _scenario = LearningScenario.levelUp;
      final levels = _scenario.defaultLevels;
      _currentLevel = levels.$1;
      _targetLevel = levels.$2;
      _nonLatinScript = defaultTarget.nonLatinScript;
      _trackInterference = _scenario.defaultTrackInterference;
      _focusTopics = List<String>.from(
        LanguageCatalog.defaultFocusTopics(_scenario),
      );
      _contextCtrl = TextEditingController();
    }
  }

  @override
  void dispose() {
    _contextCtrl.dispose();
    super.dispose();
  }

  void _selectTargetLanguage(LanguageOption opt) {
    setState(() {
      _targetCode = opt.code;
      _targetName = opt.name;
      _nonLatinScript = opt.nonLatinScript;
    });
  }

  void _selectScenario(LearningScenario next) {
    if (next == _scenario) return;
    setState(() {
      _scenario = next;
      final levels = next.defaultLevels;
      _currentLevel = levels.$1;
      _targetLevel = levels.$2;
      if (!_isEdit) {
        _trackInterference = next.defaultTrackInterference;
        _focusTopics = List<String>.from(
          LanguageCatalog.defaultFocusTopics(next),
        );
      }
    });
  }

  Future<void> _openLanguagePicker({
    required String title,
    required String selectedCode,
    required bool allowCustom,
    required ValueChanged<LanguageOption> onPicked,
  }) async {
    final searchCtrl = TextEditingController();
    final customNameCtrl = TextEditingController();
    final customCodeCtrl = TextEditingController();
    var showCustom = false;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: ProferoColors.sheetScrim,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) {
          final q = searchCtrl.text.trim().toLowerCase();
          final matches = LanguageCatalog.languages.where((l) {
            if (q.isEmpty) return true;
            return l.name.toLowerCase().contains(q) ||
                l.nativeName.toLowerCase().contains(q) ||
                l.code.toLowerCase().contains(q);
          }).toList();

          return ProferoSheetFrame(
            title: title,
            closeLabel: 'Close',
            maxHeightFactor: 0.82,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (!showCustom) ...[
                  TextField(
                    controller: searchCtrl,
                    onChanged: (_) => setSheetState(() {}),
                    style: const TextStyle(
                      fontSize: 13.5,
                      color: ProferoColors.textPrimary,
                    ),
                    decoration: const InputDecoration(
                      hintText: 'Search languages…',
                      isDense: true,
                      prefixIcon: Icon(
                        Icons.search_rounded,
                        size: 16,
                        color: ProferoColors.textMicro,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Flexible(
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemCount: matches.length,
                      separatorBuilder: (_, _) => const Divider(
                        height: 1,
                        thickness: 1,
                        color: ProferoColors.subtleBorder,
                      ),
                      itemBuilder: (_, idx) {
                        final opt = matches[idx];
                        final active = opt.code == selectedCode;
                        return GestureDetector(
                          onTap: () {
                            onPicked(opt);
                            Navigator.of(ctx).pop();
                          },
                          behavior: HitTestBehavior.opaque,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 34,
                                  child: Text(
                                    opt.code.toUpperCase(),
                                    style: ProferoText.mono(
                                      size: 11,
                                      color: ProferoColors.textMicro,
                                      weight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        opt.name,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          color: ProferoColors.textPrimary,
                                        ),
                                      ),
                                      Text(
                                        opt.nativeName,
                                        style: const TextStyle(
                                          fontSize: 11.5,
                                          color: ProferoColors.textMicro,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (active)
                                  const Icon(
                                    Icons.check_rounded,
                                    size: 16,
                                    color: ProferoColors.textPrimary,
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  if (allowCustom) ...[
                    const SizedBox(height: 10),
                    ProferoSecondaryButton(
                      label: '+ Custom Language',
                      onPressed: () => setSheetState(() => showCustom = true),
                    ),
                  ],
                ] else ...[
                  const Text('LANGUAGE NAME', style: ProferoText.microLabel),
                  const SizedBox(height: 6),
                  TextField(
                    controller: customNameCtrl,
                    style: const TextStyle(
                      fontSize: 14,
                      color: ProferoColors.textPrimary,
                    ),
                    decoration: const InputDecoration(
                      hintText: 'e.g., Catalan, Latin, Persian',
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text('SHORT CODE (ISO)', style: ProferoText.microLabel),
                  const SizedBox(height: 6),
                  TextField(
                    controller: customCodeCtrl,
                    style: ProferoText.mono(
                      size: 13,
                      color: ProferoColors.textPrimary,
                    ),
                    decoration: const InputDecoration(
                      hintText: 'e.g., ca, la, fa',
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: ProferoSecondaryButton(
                          label: 'Back',
                          onPressed: () =>
                              setSheetState(() => showCustom = false),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: ProferoPrimaryButton(
                          label: 'Use Language',
                          onPressed: () {
                            final name = customNameCtrl.text.trim();
                            if (name.isEmpty) return;
                            final rawCode = customCodeCtrl.text.trim();
                            final code = rawCode.isNotEmpty
                                ? rawCode.toLowerCase()
                                : name
                                    .toLowerCase()
                                    .replaceAll(RegExp(r'[^a-z]'), '')
                                    .padRight(2, 'x')
                                    .substring(0, 2);
                            onPicked(
                              LanguageOption(
                                code: code,
                                name: name,
                                nativeName: name,
                              ),
                            );
                            Navigator.of(ctx).pop();
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
    searchCtrl.dispose();
    customNameCtrl.dispose();
    customCodeCtrl.dispose();
  }

  Future<void> _openLevelPicker() async {
    final presets = _scenario.levelRangePresets;
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      barrierColor: ProferoColors.sheetScrim,
      builder: (ctx) => ProferoSheetFrame(
        title: 'LEVEL GOAL',
        closeLabel: 'Close',
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: presets.map((pair) {
            final active = pair.$1 == _currentLevel && pair.$2 == _targetLevel;
            return GestureDetector(
              onTap: () {
                setState(() {
                  _currentLevel = pair.$1;
                  _targetLevel = pair.$2;
                });
                Navigator.of(ctx).pop();
              },
              behavior: HitTestBehavior.opaque,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: ProferoColors.subtleBorder),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${pair.$1} → ${pair.$2}',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: active ? FontWeight.w600 : FontWeight.w400,
                        color: ProferoColors.textPrimary,
                      ),
                    ),
                    if (active)
                      const Icon(
                        Icons.check_rounded,
                        size: 16,
                        color: ProferoColors.textPrimary,
                      ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Future<void> _addFocusTopic() async {
    final ctrl = TextEditingController();
    final added = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('ADD FOCUS TOPIC', style: ProferoText.microLabel),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          style: const TextStyle(color: ProferoColors.textPrimary, fontSize: 14),
          decoration: const InputDecoration(
            hintText: 'e.g., Hotel check-in, Polite requests',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text(
              'Cancel',
              style: TextStyle(color: ProferoColors.textSecondary),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(ctrl.text.trim()),
            child: const Text(
              'Add',
              style: TextStyle(
                color: ProferoColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
    ctrl.dispose();
    if (added != null && added.isNotEmpty && !_focusTopics.contains(added)) {
      setState(() => _focusTopics.add(added));
    }
  }

  Future<void> _save() async {
    if (_busy) return;
    setState(() => _busy = true);
    final db = ref.read(databaseProvider);

    if (_isEdit) {
      await db.tracksDao.updateTrack(
        trackId: widget.existingTrack!.id,
        targetLangCode: _targetCode,
        targetLangName: _targetName,
        nativeLangCode: _nativeCode,
        nativeLangName: _nativeName,
        scenario: _scenario,
        currentLevel: _currentLevel,
        targetLevel: _targetLevel,
        trackInterference: _trackInterference,
        interferenceLangCode: _interferenceCode,
        interferenceLangName: _interferenceName,
        usesNonLatinScript: _nonLatinScript,
        personalContext: _contextCtrl.text,
        focusTopics: _focusTopics,
      );
      if (!mounted) return;
      Navigator.of(context).pop();
      showProferoToast(context, title: '$_targetName track updated');
      return;
    }

    final created = await db.tracksDao.createTrack(
      targetLangCode: _targetCode,
      targetLangName: _targetName,
      nativeLangCode: _nativeCode,
      nativeLangName: _nativeName,
      scenario: _scenario,
      currentLevel: _currentLevel,
      targetLevel: _targetLevel,
      trackInterference: _trackInterference,
      interferenceLangCode: _interferenceCode,
      interferenceLangName: _interferenceName,
      usesNonLatinScript: _nonLatinScript,
      personalContext: _contextCtrl.text,
      focusTopics: _focusTopics,
      setActive: true,
    );
    await ref.read(activeTrackIdProvider.notifier).setTrack(created.id);
    if (!mounted) return;
    if (_isOnboarding) {
      setState(() => _busy = false);
      return;
    }
    Navigator.of(context).pop(created.id);
    showProferoToast(
      context,
      title: '$_targetName track added',
      subtitle: '${_scenario.label} · $_currentLevel → $_targetLevel',
    );
  }

  Future<void> _deleteTrack() async {
    final track = widget.existingTrack;
    if (track == null) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('DELETE TRACK', style: ProferoText.microLabel),
        content: Text(
          'Delete ${track.targetLangName} (${track.levelRangeLabel}) and all its entries, FSRS cards, sessions, and captures? This cannot be undone.',
          style: const TextStyle(
            fontSize: 13.5,
            height: 1.5,
            color: ProferoColors.textProse,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text(
              'Cancel',
              style: TextStyle(color: ProferoColors.textSecondary),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text(
              'Delete',
              style: TextStyle(
                color: ProferoColors.accentTerracotta,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await ref.read(databaseProvider).tracksDao.deleteTrack(track.id);
    if (!mounted) return;
    Navigator.of(context).pop();
    showProferoToast(context, title: '${track.targetLangName} track deleted');
  }

  Future<void> _loadDemos() async {
    if (_busy) return;
    setState(() => _busy = true);
    await seedDemoData(ref.read(databaseProvider));
    if (!mounted) return;
    setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    final quickPicks = LanguageCatalog.quickPickCodes
        .map(LanguageCatalog.byCode)
        .whereType<LanguageOption>()
        .toList();
    final isQuickPick = quickPicks.any((o) => o.code == _targetCode);

    return Scaffold(
      backgroundColor: ProferoColors.amoled,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            Padding(
              padding: EdgeInsets.fromLTRB(
                22,
                _isOnboarding ? 16 : 10,
                22,
                _isOnboarding ? 8 : 10,
              ),
              child: _isOnboarding
                  ? Row(
                      children: [
                        SvgPicture.asset(
                          'assets/svg/profero_mark.svg',
                          width: 26,
                          height: 26,
                          semanticsLabel: 'Profero logo',
                        ),
                        const SizedBox(width: 10),
                        const Text(
                          'PROFERO',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 3.08,
                            color: ProferoColors.textPrimary,
                          ),
                        ),
                      ],
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.of(context).pop(),
                          behavior: HitTestBehavior.opaque,
                          child: const SizedBox(
                            width: 52,
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 6),
                              child: Text(
                                'Back',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: ProferoColors.textPrimary,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Text(
                          _isEdit ? 'EDIT TRACK' : 'ADD LANGUAGE',
                          style: ProferoText.microLabel,
                        ),
                        const SizedBox(width: 52),
                      ],
                    ),
            ),

            // Scrollable form body
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(22, 6, 22, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (_isOnboarding) ...[
                      const Text(
                        'Set up your first language',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -0.45,
                          color: ProferoColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 5),
                      const Text(
                        'Local-first FSRS memory paired with any external LLM tutor.',
                        style: TextStyle(
                          fontSize: 12.5,
                          height: 1.45,
                          color: ProferoColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 14),
                    ],

                    const Text('TARGET LANGUAGE', style: ProferoText.microLabel),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        ...quickPicks.map(
                          (opt) => _PickChip(
                            label: opt.name,
                            active: _targetCode == opt.code,
                            onTap: () => _selectTargetLanguage(opt),
                          ),
                        ),
                        if (!isQuickPick)
                          _PickChip(
                            label: _targetName,
                            active: true,
                            onTap: () => _openLanguagePicker(
                              title: 'TARGET LANGUAGE',
                              selectedCode: _targetCode,
                              allowCustom: true,
                              onPicked: _selectTargetLanguage,
                            ),
                          ),
                        _PickChip(
                          label: 'More…',
                          active: false,
                          dashed: true,
                          onTap: () => _openLanguagePicker(
                            title: 'TARGET LANGUAGE',
                            selectedCode: _targetCode,
                            allowCustom: true,
                            onPicked: _selectTargetLanguage,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),
                    const Text('LEARNING SCENARIO', style: ProferoText.microLabel),
                    const SizedBox(height: 8),
                    ...LearningScenario.values.map(
                      (s) => Padding(
                        padding: const EdgeInsets.only(bottom: 7),
                        child: _ScenarioCard(
                          scenario: s,
                          active: _scenario == s,
                          onTap: () => _selectScenario(s),
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: _CompactSelectorBox(
                            label: 'LEVEL GOAL',
                            value: '$_currentLevel → $_targetLevel',
                            onTap: _openLevelPicker,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _CompactSelectorBox(
                            label: 'NATIVE LANGUAGE',
                            value: _nativeName,
                            onTap: () => _openLanguagePicker(
                              title: 'NATIVE LANGUAGE',
                              selectedCode: _nativeCode,
                              allowCustom: true,
                              onPicked: (opt) => setState(() {
                                _nativeCode = opt.code;
                                _nativeName = opt.name;
                              }),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: ProferoColors.surface,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: ProferoColors.subtleBorder),
                      ),
                      child: Column(
                        children: [
                          _ToggleRow(
                            title: 'Non-Latin script / reading',
                            subtitle: 'Adds optional pronunciation & romaji',
                            value: _nonLatinScript,
                            onChanged: (v) =>
                                setState(() => _nonLatinScript = v),
                          ),
                          const Divider(
                            height: 1,
                            color: ProferoColors.subtleBorder,
                          ),
                          _ToggleRow(
                            title: 'Track L1 interference',
                            subtitle: 'Flag $_pairLabel false friends & transfer',
                            value: _trackInterference,
                            onChanged: (v) =>
                                setState(() => _trackInterference = v),
                          ),
                          if (_trackInterference) ...[
                            const Divider(
                              height: 1,
                              color: ProferoColors.subtleBorder,
                            ),
                            GestureDetector(
                              onTap: () => _openLanguagePicker(
                                title: 'INTERFERENCE SOURCE LANGUAGE',
                                selectedCode: _interferenceCode ?? _nativeCode,
                                allowCustom: true,
                                onPicked: (opt) => setState(() {
                                  _interferenceCode = opt.code;
                                  _interferenceName = opt.name;
                                }),
                              ),
                              behavior: HitTestBehavior.opaque,
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 11),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text(
                                      'Source language',
                                      style: TextStyle(
                                        fontSize: 12.5,
                                        color: ProferoColors.textSecondary,
                                      ),
                                    ),
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          _interferenceName ?? _nativeName,
                                          style: const TextStyle(
                                            fontSize: 12.5,
                                            fontWeight: FontWeight.w500,
                                            color: ProferoColors.textPrimary,
                                          ),
                                        ),
                                        const SizedBox(width: 2),
                                        const Icon(
                                          Icons.chevron_right_rounded,
                                          size: 16,
                                          color: ProferoColors.textSecondary,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),

                    const SizedBox(height: 14),
                    RichText(
                      text: const TextSpan(
                        style: ProferoText.microLabel,
                        children: [
                          TextSpan(text: 'PERSONAL CONTEXT '),
                          TextSpan(
                            text: '(OPTIONAL)',
                            style: TextStyle(color: ProferoColors.textMuted),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: _contextCtrl,
                      maxLines: 2,
                      style: const TextStyle(
                        fontSize: 13,
                        color: ProferoColors.textProse,
                      ),
                      decoration: const InputDecoration(
                        hintText:
                            'e.g., Preparing for a trip, spoke until age 7, work meetings…',
                      ),
                    ),

                    const SizedBox(height: 14),
                    const Text('FOCUS TOPICS', style: ProferoText.microLabel),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        ..._focusTopics.map(
                          (topic) => GestureDetector(
                            onTap: () =>
                                setState(() => _focusTopics.remove(topic)),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: ProferoColors.surface,
                                borderRadius:
                                    BorderRadius.circular(ProferoRadii.pill),
                                border:
                                    Border.all(color: ProferoColors.hairline),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Flexible(
                                    child: Text(
                                      topic,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 11.5,
                                        color: ProferoColors.textProse,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 5),
                                  const Icon(
                                    Icons.close_rounded,
                                    size: 12,
                                    color: ProferoColors.textMicro,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        _PickChip(
                          label: '+ Add topic',
                          active: false,
                          dashed: true,
                          onTap: _addFocusTopic,
                        ),
                      ],
                    ),

                    if (_isEdit) ...[
                      const SizedBox(height: 22),
                      GestureDetector(
                        onTap: _deleteTrack,
                        behavior: HitTestBehavior.opaque,
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            borderRadius:
                                BorderRadius.circular(ProferoRadii.pill),
                            border: Border.all(
                              color: const Color(0x66C98A7A),
                            ),
                          ),
                          alignment: Alignment.center,
                          child: const Text(
                            'Delete Track',
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w500,
                              color: ProferoColors.accentTerracotta,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),

            // Fixed bottom CTA
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 8, 22, 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ProferoPrimaryButton(
                    label: _busy
                        ? 'Saving…'
                        : _isEdit
                            ? 'Save Track'
                            : 'Start $_targetName Track',
                    onPressed: _busy ? null : _save,
                  ),
                  if (_isOnboarding) ...[
                    const SizedBox(height: 12),
                    GestureDetector(
                      onTap: _busy ? null : _loadDemos,
                      behavior: HitTestBehavior.opaque,
                      child: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 4),
                        child: Text(
                          'Load 3 Demo Languages',
                          style: TextStyle(
                            fontSize: 12.5,
                            color: ProferoColors.textSecondary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PickChip extends StatelessWidget {
  const _PickChip({
    required this.label,
    required this.active,
    required this.onTap,
    this.dashed = false,
  });

  final String label;
  final bool active;
  final bool dashed;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
        decoration: BoxDecoration(
          color: active ? ProferoColors.textPrimary : Colors.transparent,
          borderRadius: BorderRadius.circular(ProferoRadii.pill),
          border: Border.all(
            color: active
                ? ProferoColors.textPrimary
                : dashed
                    ? ProferoColors.strongBorder
                    : ProferoColors.hairline,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11.5,
            fontWeight: active ? FontWeight.w600 : FontWeight.w500,
            color: active
                ? ProferoColors.amoled
                : dashed
                    ? ProferoColors.textProse
                    : ProferoColors.textSecondary,
          ),
        ),
      ),
    );
  }
}

class _ScenarioCard extends StatelessWidget {
  const _ScenarioCard({
    required this.scenario,
    required this.active,
    required this.onTap,
  });

  final LearningScenario scenario;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
        decoration: BoxDecoration(
          color: active ? ProferoColors.surfaceHover : ProferoColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color:
                active ? ProferoColors.textPrimary : ProferoColors.subtleBorder,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    scenario.label,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: ProferoColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    scenario.description,
                    style: const TextStyle(
                      fontSize: 11.5,
                      color: ProferoColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                color: active ? ProferoColors.textPrimary : Colors.transparent,
                shape: BoxShape.circle,
                border: Border.all(
                  color: active
                      ? ProferoColors.textPrimary
                      : ProferoColors.textMuted,
                  width: 1.2,
                ),
              ),
              child: active
                  ? const Icon(
                      Icons.check_rounded,
                      size: 11,
                      color: ProferoColors.amoled,
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

class _CompactSelectorBox extends StatelessWidget {
  const _CompactSelectorBox({
    required this.label,
    required this.value,
    required this.onTap,
  });

  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: ProferoColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: ProferoColors.subtleBorder),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: ProferoText.microLabel.copyWith(fontSize: 9.5)),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    value,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: ProferoColors.textPrimary,
                    ),
                  ),
                ),
                const Icon(
                  Icons.keyboard_arrow_down_rounded,
                  size: 16,
                  color: ProferoColors.textSecondary,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ToggleRow extends StatelessWidget {
  const _ToggleRow({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10.5),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: ProferoColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 10.5,
                      color: ProferoColors.textMicro,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Container(
              width: 40,
              height: 22,
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: value
                    ? ProferoColors.textPrimary
                    : ProferoColors.activeChip,
                borderRadius: BorderRadius.circular(ProferoRadii.pill),
                border: Border.all(
                  color: value
                      ? ProferoColors.textPrimary
                      : ProferoColors.strongBorder,
                ),
              ),
              alignment: value ? Alignment.centerRight : Alignment.centerLeft,
              child: Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  color: value
                      ? ProferoColors.amoled
                      : ProferoColors.textSecondary,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
