import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:profero/core/constants/language_catalog.dart';
import 'package:profero/core/theme/profero_tokens.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/domain/models/track_extensions.dart';
import 'package:profero/features/shared/profero_widgets.dart';
import 'package:profero/features/tracks/track_setup_screen.dart';
import 'package:profero/providers/app_providers.dart';

class TrackSwitcherSheet extends ConsumerWidget {
  const TrackSwitcherSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: ProferoColors.sheetScrim,
      builder: (_) => const TrackSwitcherSheet(),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tracks = ref.watch(tracksStreamProvider).value ?? const <LanguageTrack>[];
    final activeId = ref.watch(activeTrackIdProvider);

    return ProferoSheetFrame(
      title: 'LANGUAGE TRACKS',
      closeLabel: 'Done',
      footer: ProferoPrimaryButton(
        label: '+ Add Language',
        onPressed: () {
          Navigator.of(context).pop();
          TrackSetupScreen.openCreate(context);
        },
      ),
      child: Flexible(
        child: ListView.separated(
          shrinkWrap: true,
          itemCount: tracks.length,
          separatorBuilder: (_, _) => const Divider(
            height: 1,
            thickness: 1,
            color: ProferoColors.subtleBorder,
          ),
          itemBuilder: (ctx, idx) {
            final t = tracks[idx];
            final active = t.id == activeId;
            final dotColor = t.trackInterference
                ? ProferoColors.accentTerracotta
                : t.learningScenario == LearningScenario.levelUp
                    ? ProferoColors.accentSage
                    : null;
            final meta = t.trackInterference
                ? '${t.learningScenario.label} · ${t.interferencePairLabel}'
                : '${t.learningScenario.label} · ${t.levelRangeLabel}';

            return GestureDetector(
              onTap: () {
                ref.read(activeTrackIdProvider.notifier).setTrack(t.id);
                Navigator.of(ctx).pop();
              },
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: active
                            ? ProferoColors.textPrimary
                            : ProferoColors.surfaceHover,
                        borderRadius: BorderRadius.circular(11),
                        border: Border.all(
                          color: active
                              ? ProferoColors.textPrimary
                              : ProferoColors.buttonBorder,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        t.targetLangCode.toUpperCase(),
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.6,
                          color: active
                              ? ProferoColors.amoled
                              : ProferoColors.textProse,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  t.targetLangName,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: ProferoColors.textPrimary,
                                  ),
                                ),
                              ),
                              if (dotColor != null) ...[
                                const SizedBox(width: 7),
                                ProferoDot(color: dotColor),
                              ],
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text(
                            meta,
                            style: const TextStyle(
                              fontSize: 12,
                              color: ProferoColors.textSecondary,
                              fontFeatures: ProferoText.tabular,
                            ),
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.of(ctx).pop();
                        TrackSetupScreen.openEdit(context, t);
                      },
                      behavior: HitTestBehavior.opaque,
                      child: const SizedBox(
                        width: 32,
                        height: 32,
                        child: Icon(
                          Icons.edit_outlined,
                          size: 15,
                          color: ProferoColors.textMicro,
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    SizedBox(
                      width: 20,
                      child: active
                          ? const Icon(
                              Icons.check_rounded,
                              size: 16,
                              color: ProferoColors.textPrimary,
                            )
                          : null,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
