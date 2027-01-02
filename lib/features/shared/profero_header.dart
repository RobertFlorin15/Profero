import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:profero/core/theme/profero_tokens.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/domain/models/track_extensions.dart';

class ProferoHeader extends StatelessWidget {
  const ProferoHeader({
    super.key,
    required this.activeTrack,
    required this.onOpenTrackSwitcher,
    required this.onOpenSettings,
  });

  final LanguageTrack activeTrack;
  final VoidCallback onOpenTrackSwitcher;
  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 10, 22, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              SvgPicture.asset(
                'assets/svg/profero_mark.svg',
                width: 24,
                height: 24,
                semanticsLabel: 'Profero logo',
              ),
              const SizedBox(width: 10),
              const Text('PROFERO', style: ProferoText.brandWordmark),
            ],
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: TrackSelectorPill(
                    track: activeTrack,
                    onTap: onOpenTrackSwitcher,
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: onOpenSettings,
                  behavior: HitTestBehavior.opaque,
                  child: Semantics(
                    button: true,
                    label: 'Settings',
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: ProferoColors.surface,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: ProferoColors.subtleBorder,
                          width: 1,
                        ),
                      ),
                      child: const Icon(
                        Icons.tune_rounded,
                        size: 14,
                        color: ProferoColors.textSecondary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TrackSelectorPill extends StatelessWidget {
  const TrackSelectorPill({
    super.key,
    required this.track,
    required this.onTap,
  });

  final LanguageTrack track;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Switch language track (${track.targetLangName})',
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Container(
          height: 30,
          padding: const EdgeInsets.only(left: 12, right: 9),
          decoration: BoxDecoration(
            color: ProferoColors.surface,
            borderRadius: BorderRadius.circular(ProferoRadii.pill),
            border: Border.all(color: ProferoColors.subtleBorder, width: 1),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                track.targetLangCode.toUpperCase(),
                style: const TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                  color: ProferoColors.textPrimary,
                  fontFeatures: ProferoText.tabular,
                ),
              ),
              const Text(
                ' · ',
                style: TextStyle(
                  fontSize: 10.5,
                  color: ProferoColors.textMuted,
                ),
              ),
              Flexible(
                child: Text(
                  track.shortRangeLabel,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.3,
                    color: ProferoColors.textProse,
                    fontFeatures: ProferoText.tabular,
                  ),
                ),
              ),
              const SizedBox(width: 3),
              const Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 14,
                color: ProferoColors.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Compact track selector used inside modal sheets (Quick Capture, JSON Import).
class TrackPickerPill extends StatelessWidget {
  const TrackPickerPill({
    super.key,
    required this.tracks,
    required this.selectedTrackId,
    required this.onChanged,
  });

  final List<LanguageTrack> tracks;
  final String selectedTrackId;
  final ValueChanged<LanguageTrack> onChanged;

  LanguageTrack get _current {
    for (final t in tracks) {
      if (t.id == selectedTrackId) return t;
    }
    return tracks.first;
  }

  Future<void> _openPicker(BuildContext context) async {
    if (tracks.length <= 1) return;
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      barrierColor: ProferoColors.sheetScrim,
      builder: (ctx) => Container(
        decoration: const BoxDecoration(
          color: ProferoColors.surface,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(ProferoRadii.sheet),
          ),
          border: Border(top: BorderSide(color: ProferoColors.hairline)),
        ),
        padding: const EdgeInsets.fromLTRB(22, 14, 22, 24),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('SELECT TRACK', style: ProferoText.microLabel),
              const SizedBox(height: 10),
              ...tracks.map((t) {
                final active = t.id == selectedTrackId;
                return GestureDetector(
                  onTap: () {
                    onChanged(t);
                    Navigator.of(ctx).pop();
                  },
                  behavior: HitTestBehavior.opaque,
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: ProferoColors.subtleBorder),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${t.targetLangName} · ${t.shortRangeLabel}',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight:
                                active ? FontWeight.w600 : FontWeight.w400,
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
              }),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (tracks.isEmpty) return const SizedBox.shrink();
    final cur = _current;
    return GestureDetector(
      onTap: () => _openPicker(context),
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: ProferoColors.surface,
          borderRadius: BorderRadius.circular(ProferoRadii.pill),
          border: Border.all(color: ProferoColors.hairline),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              cur.shortBadgeLabel,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.4,
                color: ProferoColors.textPrimary,
                fontFeatures: ProferoText.tabular,
              ),
            ),
            if (tracks.length > 1) ...[
              const SizedBox(width: 2),
              const Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 13,
                color: ProferoColors.textSecondary,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
