import 'package:flutter/material.dart';
import 'package:profero/core/theme/profero_tokens.dart';

class ProferoPrimaryButton extends StatelessWidget {
  const ProferoPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.compact = false,
    this.fullWidth = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool compact;
  final bool fullWidth;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null;
    final button = GestureDetector(
      onTap: onPressed,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: fullWidth ? double.infinity : null,
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 14 : 18,
          vertical: compact ? 8 : 13,
        ),
        decoration: BoxDecoration(
          color: enabled
              ? ProferoColors.textPrimary
              : ProferoColors.activeChip,
          borderRadius: BorderRadius.circular(ProferoRadii.pill),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            fontSize: compact ? 12 : 14,
            fontWeight: FontWeight.w600,
            color: enabled ? ProferoColors.amoled : ProferoColors.textMicro,
          ),
        ),
      ),
    );
    return button;
  }
}

class ProferoSecondaryButton extends StatelessWidget {
  const ProferoSecondaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.compact = false,
    this.fullWidth = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool compact;
  final bool fullWidth;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: fullWidth ? double.infinity : null,
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 12 : 18,
          vertical: compact ? 7 : 12,
        ),
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(ProferoRadii.pill),
          border: Border.all(color: ProferoColors.buttonBorder, width: 1),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            fontSize: compact ? 11.5 : 13.5,
            fontWeight: FontWeight.w500,
            color: onPressed != null
                ? ProferoColors.textProse
                : ProferoColors.textMuted,
          ),
        ),
      ),
    );
  }
}

class ProferoInlineButton extends StatelessWidget {
  const ProferoInlineButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(ProferoRadii.pill),
          border: Border.all(color: ProferoColors.buttonBorder, width: 1),
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: ProferoColors.textProse,
          ),
        ),
      ),
    );
  }
}

class ProferoIconButton extends StatelessWidget {
  const ProferoIconButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
    this.active = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: GestureDetector(
        onTap: onPressed,
        behavior: HitTestBehavior.opaque,
        child: Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: active ? ProferoColors.activeChip : ProferoColors.surface,
            shape: BoxShape.circle,
            border: Border.all(color: ProferoColors.subtleBorder),
          ),
          child: Icon(icon, size: 16, color: ProferoColors.textSecondary),
        ),
      ),
    );
  }
}

class ProferoDot extends StatelessWidget {
  const ProferoDot({
    super.key,
    this.color = ProferoColors.textMicro,
    this.size = 6,
  });

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

class ProferoStateBadge extends StatelessWidget {
  const ProferoStateBadge({
    super.key,
    required this.label,
    this.tone = BadgeTone.neutral,
  });

  final String label;
  final BadgeTone tone;

  @override
  Widget build(BuildContext context) {
    final (Color border, Color text) = switch (tone) {
      BadgeTone.sage => (
          const Color(0x598FB59B),
          ProferoColors.accentSage,
        ),
      BadgeTone.terra => (
          const Color(0x66C98A7A),
          ProferoColors.accentTerracotta,
        ),
      BadgeTone.muted => (
          ProferoColors.subtleBorder,
          ProferoColors.textMicro,
        ),
      BadgeTone.neutral => (
          ProferoColors.hairline,
          ProferoColors.textSecondary,
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(ProferoRadii.pill),
        border: Border.all(color: border, width: 1),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 9.5,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.95,
          color: text,
        ),
      ),
    );
  }
}

enum BadgeTone { neutral, muted, sage, terra }

class ProferoCheckbox extends StatelessWidget {
  const ProferoCheckbox({
    super.key,
    required this.checked,
    required this.onChanged,
    this.circular = false,
  });

  final bool checked;
  final ValueChanged<bool> onChanged;
  final bool circular;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!checked),
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: circular ? 19 : 17,
        height: circular ? 19 : 17,
        decoration: BoxDecoration(
          color: checked ? ProferoColors.textPrimary : Colors.transparent,
          shape: circular ? BoxShape.circle : BoxShape.rectangle,
          borderRadius: circular ? null : BorderRadius.circular(5),
          border: Border.all(
            color: checked
                ? ProferoColors.textPrimary
                : ProferoColors.textMuted,
            width: 1.2,
          ),
        ),
        child: checked
            ? Icon(
                Icons.check_rounded,
                size: circular ? 12 : 12,
                color: ProferoColors.amoled,
              )
            : null,
      ),
    );
  }
}

class ProferoSheetFrame extends StatelessWidget {
  const ProferoSheetFrame({
    super.key,
    required this.title,
    required this.child,
    this.leadingDotColor,
    this.closeLabel = 'Cancel',
    this.footer,
    this.maxHeightFactor = 0.88,
  });

  final String title;
  final Color? leadingDotColor;
  final String closeLabel;
  final Widget child;
  final Widget? footer;
  final double maxHeightFactor;

  @override
  Widget build(BuildContext context) {
    final maxHeight = MediaQuery.sizeOf(context).height * maxHeightFactor;
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: Container(
        constraints: BoxConstraints(maxHeight: maxHeight),
        decoration: const BoxDecoration(
          color: ProferoColors.surface,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(ProferoRadii.sheet),
          ),
          border: Border(
            top: BorderSide(color: ProferoColors.hairline, width: 1),
          ),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 12, 22, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 36,
                    height: 4,
                    decoration: BoxDecoration(
                      color: ProferoColors.strongBorder,
                      borderRadius: BorderRadius.circular(ProferoRadii.pill),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          if (leadingDotColor != null) ...[
                            ProferoDot(color: leadingDotColor!),
                            const SizedBox(width: 6),
                          ],
                          Flexible(
                            child: Text(
                              title,
                              overflow: TextOverflow.ellipsis,
                              style: ProferoText.microLabel,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      behavior: HitTestBehavior.opaque,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Text(
                          closeLabel,
                          style: const TextStyle(
                            fontSize: 13,
                            color: ProferoColors.textSecondary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Flexible(child: child),
                if (footer != null) ...[
                  const SizedBox(height: 14),
                  footer!,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

void showProferoToast(
  BuildContext context, {
  required String title,
  String? subtitle,
}) {
  final messenger = ScaffoldMessenger.maybeOf(context);
  if (messenger == null) return;
  messenger.hideCurrentSnackBar();
  messenger.showSnackBar(
    SnackBar(
      behavior: SnackBarBehavior.floating,
      elevation: 0,
      backgroundColor: ProferoColors.surface,
      duration: const Duration(seconds: 3),
      margin: const EdgeInsets.fromLTRB(22, 0, 22, 86),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: ProferoColors.hairline, width: 1),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: ProferoColors.textPrimary,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (subtitle != null && subtitle.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: const TextStyle(
                color: ProferoColors.textSecondary,
                fontSize: 12,
                height: 1.4,
              ),
            ),
          ],
        ],
      ),
    ),
  );
}
