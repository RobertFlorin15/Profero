import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:profero/core/theme/profero_tokens.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/domain/models/track_extensions.dart';
import 'package:profero/features/shared/profero_widgets.dart';
import 'package:profero/providers/app_providers.dart';

class ClipboardDetectedBanner extends ConsumerWidget {
  const ClipboardDetectedBanner({
    super.key,
    required this.candidate,
    required this.onReview,
    required this.onDismiss,
  });

  final ClipboardCandidate candidate;
  final VoidCallback onReview;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final d = candidate.delta;
    final tracks = ref.watch(tracksStreamProvider).value ?? const <LanguageTrack>[];
    LanguageTrack? resolvedTrack;
    for (final t in tracks) {
      if (t.id == d.trackId) {
        resolvedTrack = t;
        break;
      }
    }

    final badgeLabel = resolvedTrack != null
        ? resolvedTrack.targetLangCode.toUpperCase()
        : (d.languageHint?.toUpperCase() ?? 'V${d.schemaVersion}');
    final trapLabel = resolvedTrack != null && resolvedTrack.trackInterference
        ? '${resolvedTrack.interferencePairLabel} trap'
        : 'interference';

    final parts = <String>[];
    if (d.promotions.isNotEmpty) {
      parts.add(
        '${d.promotions.length} promotion${d.promotions.length == 1 ? '' : 's'}',
      );
    }
    if (d.newItems.isNotEmpty) {
      parts.add(
        '${d.newItems.length} new chunk${d.newItems.length == 1 ? '' : 's'}',
      );
    }
    if (d.interferences.isNotEmpty) {
      parts.add(
        '${d.interferences.length} $trapLabel${d.interferences.length == 1 ? '' : 's'}',
      );
    }
    if (d.grammarPromotions.isNotEmpty) {
      parts.add(
        '${d.grammarPromotions.length} grammar applied',
      );
    }
    if (d.grammarUpdates.isNotEmpty) {
      parts.add(
        '${d.grammarUpdates.length} grammar rule${d.grammarUpdates.length == 1 ? '' : 's'}',
      );
    }
    if (d.processedInboxIds.isNotEmpty) {
      parts.add(
        '${d.processedInboxIds.length} inbox ID${d.processedInboxIds.length == 1 ? '' : 's'}',
      );
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: ProferoColors.surface,
        borderRadius: BorderRadius.circular(ProferoRadii.card),
        border: Border.all(color: ProferoColors.hairline, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const ProferoDot(color: ProferoColors.accentSage),
                  const SizedBox(width: 6),
                  Text(
                    'CLIPBOARD DETECTED · v${d.schemaVersion}',
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.1,
                      color: ProferoColors.textPrimary,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: BoxDecoration(
                  color: ProferoColors.amoled,
                  borderRadius: BorderRadius.circular(ProferoRadii.pill),
                  border: Border.all(color: ProferoColors.hairline),
                ),
                child: Text(
                  badgeLabel,
                  style: const TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.7,
                    color: ProferoColors.textProse,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            'LLM JSON delta ready — ${parts.join(' · ')}.',
            style: const TextStyle(
              fontSize: 12.5,
              height: 1.45,
              color: ProferoColors.textProse,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              ProferoPrimaryButton(
                label: 'Review & Import',
                compact: true,
                fullWidth: false,
                onPressed: onReview,
              ),
              const SizedBox(width: 8),
              ProferoSecondaryButton(
                label: 'Dismiss',
                compact: true,
                fullWidth: false,
                onPressed: onDismiss,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
