import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';

class AppBreadcrumbItem {
  final String label;
  final VoidCallback? onTap;

  const AppBreadcrumbItem({required this.label, this.onTap});
}

class AppBreadcrumb extends StatelessWidget {
  final List<AppBreadcrumbItem> items;
  final String separator;

  const AppBreadcrumb({super.key, required this.items, this.separator = '/'});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final tokens = theme.extension<AppThemeExtension>();
    final baseStyle = tokens?.monoXs ?? theme.textTheme.labelSmall;

    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.xs,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        for (var index = 0; index < items.length; index++) ...[
          if (index > 0)
            Text(
              separator,
              style: baseStyle?.copyWith(
                color: tokens?.onSurfaceMuted ?? colorScheme.onSurfaceVariant,
              ),
            ),
          _BreadcrumbSegment(
            item: items[index],
            isCurrent: index == items.length - 1,
            baseStyle: baseStyle,
          ),
        ],
      ],
    );
  }
}

class _BreadcrumbSegment extends StatelessWidget {
  final AppBreadcrumbItem item;
  final bool isCurrent;
  final TextStyle? baseStyle;

  const _BreadcrumbSegment({
    required this.item,
    required this.isCurrent,
    required this.baseStyle,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    if (item.onTap == null || isCurrent) {
      return Text(
        item.label,
        style: baseStyle?.copyWith(
          color: isCurrent
              ? colorScheme.onSurface
              : colorScheme.onSurfaceVariant,
        ),
      );
    }

    return Semantics(
      link: true,
      label: item.label,
      child: InkWell(
        onTap: item.onTap,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xs,
            vertical: 2,
          ),
          child: Text(
            item.label,
            style: baseStyle?.copyWith(
              color: colorScheme.onSurfaceVariant,
              decoration: TextDecoration.underline,
              decorationColor: colorScheme.outlineVariant,
            ),
          ),
        ),
      ),
    );
  }
}
