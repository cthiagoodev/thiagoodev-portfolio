import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';
import 'package:portfolio_web/core/widgets/app_link.dart';

class AppSectionHeader extends StatelessWidget {
  final String label;
  final String heading;
  final String? description;
  final String? actionLabel;
  final VoidCallback? onActionTap;

  const AppSectionHeader({
    super.key,
    required this.label,
    required this.heading,
    this.description,
    this.actionLabel,
    this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final tokens = theme.extension<AppThemeExtension>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: (tokens?.monoXs ?? theme.textTheme.labelSmall)
                        ?.copyWith(
                          color: tokens?.accentAmber ?? colorScheme.tertiary,
                        ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    heading,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      color: colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
            ),
            if (actionLabel != null && onActionTap != null)
              AppLink(label: actionLabel!, onTap: onActionTap),
          ],
        ),
        if (description != null && description!.trim().isNotEmpty) ...[
          const SizedBox(height: AppSpacing.sm),
          Text(
            description!,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );
  }
}
