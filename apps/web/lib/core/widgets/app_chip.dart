import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';

enum AppChipTone { neutral, accent, muted }

class AppChip extends StatelessWidget {
  final String label;
  final AppChipTone tone;
  final IconData? leadingIcon;
  final VoidCallback? onTap;
  final String? semanticLabel;

  const AppChip({
    super.key,
    required this.label,
    this.tone = AppChipTone.neutral,
    this.leadingIcon,
    this.onTap,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final tokens = theme.extension<AppThemeExtension>();
    final accent = tokens?.accentAmber ?? colorScheme.tertiary;

    final (backgroundColor, borderColor, textColor) = switch (tone) {
      AppChipTone.neutral => (
        colorScheme.surface,
        colorScheme.outlineVariant,
        colorScheme.onSurfaceVariant,
      ),
      AppChipTone.accent => (
        accent.withValues(alpha: 0.1),
        accent.withValues(alpha: 0.45),
        accent,
      ),
      AppChipTone.muted => (
        colorScheme.surface,
        colorScheme.outlineVariant,
        tokens?.onSurfaceMuted ?? colorScheme.onSurfaceVariant,
      ),
    };

    final content = Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (leadingIcon != null) ...[
            Icon(leadingIcon, size: 14, color: textColor),
            const SizedBox(width: AppSpacing.xs),
          ],
          Text(
            label,
            style: (tokens?.monoXs ?? theme.textTheme.labelSmall)?.copyWith(
              color: textColor,
            ),
          ),
        ],
      ),
    );

    if (onTap == null) {
      return Semantics(label: semanticLabel ?? label, child: content);
    }

    return Semantics(
      button: true,
      label: semanticLabel ?? label,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        child: content,
      ),
    );
  }
}
