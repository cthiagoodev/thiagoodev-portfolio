import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';

class AppLink extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final IconData? leadingIcon;
  final bool showExternalArrow;
  final bool emphasized;
  final String? semanticLabel;

  const AppLink({
    super.key,
    required this.label,
    this.onTap,
    this.leadingIcon,
    this.showExternalArrow = false,
    this.emphasized = false,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final tokens = theme.extension<AppThemeExtension>();
    final textColor = emphasized
        ? colorScheme.onSurface
        : colorScheme.onSurfaceVariant;
    final decorationColor = emphasized
        ? colorScheme.outline
        : colorScheme.outlineVariant;
    final displayText = showExternalArrow ? '$label ↗' : label;

    return Semantics(
      link: true,
      label: semanticLabel ?? label,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xs,
            vertical: 2,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (leadingIcon != null) ...[
                Icon(leadingIcon, size: 16, color: textColor),
                const SizedBox(width: AppSpacing.xs),
              ],
              Text(
                displayText,
                style: (tokens?.monoXs ?? theme.textTheme.labelSmall)?.copyWith(
                  color: textColor,
                  decoration: TextDecoration.underline,
                  decorationColor: decorationColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
