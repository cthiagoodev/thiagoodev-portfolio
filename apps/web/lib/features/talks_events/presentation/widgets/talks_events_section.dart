import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';
import 'package:portfolio_web/core/widgets/app_section_header.dart';
import 'package:portfolio_web/features/talks_events/domain/entities/talk_event.dart';
import 'package:portfolio_web/features/talks_events/presentation/widgets/talk_event_card.dart';

class TalksEventsSection extends StatelessWidget {
  static const List<String> _months = [
    'jan.',
    'fev.',
    'mar.',
    'abr.',
    'mai.',
    'jun.',
    'jul.',
    'ago.',
    'set.',
    'out.',
    'nov.',
    'dez.',
  ];

  final String label;
  final String heading;
  final String text;
  final List<TalkEvent> items;
  final int? maxItems;
  final bool compact;
  final VoidCallback? onViewAllTap;
  final Future<void> Function(Uri uri)? onOpenUrl;

  const TalksEventsSection({
    super.key,
    this.label = '// comunidade',
    this.heading = 'Palestras e eventos',
    this.text = '',
    required this.items,
    this.maxItems,
    this.compact = false,
    this.onViewAllTap,
    this.onOpenUrl,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final visibleItems = maxItems != null && items.length > maxItems!
        ? items.take(maxItems!).toList()
        : items;
    final resolvedText = text.replaceAll('{count}', items.length.toString());

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppSectionHeader(
          label: label,
          heading: heading,
          description: resolvedText.trim().isNotEmpty ? resolvedText : null,
          actionLabel: onViewAllTap != null ? 'Ver todos →' : null,
          onActionTap: onViewAllTap,
        ),
        const SizedBox(height: AppSpacing.lg),
        if (visibleItems.isEmpty)
          Text(
            'Não há palestras ou eventos disponíveis no momento.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          )
        else if (compact)
          Container(
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: colorScheme.outlineVariant),
              ),
            ),
            child: Column(
              children: [
                for (final item in visibleItems)
                  _EventCompactRow(
                    item: item,
                    year: _extractYear(item.startDate),
                  ),
              ],
            ),
          )
        else
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var index = 0; index < visibleItems.length; index++) ...[
                if (index > 0) const SizedBox(height: AppSpacing.md),
                TalkEventCard(
                  item: visibleItems[index],
                  period: _formatPeriod(
                    visibleItems[index].startDate,
                    visibleItems[index].endDate,
                  ),
                  onOpenUrl: onOpenUrl,
                ),
              ],
            ],
          ),
      ],
    );
  }

  String _extractYear(String isoDate) {
    final parsed = DateTime.tryParse(isoDate);
    if (parsed == null) {
      return isoDate;
    }
    return parsed.year.toString();
  }

  String _formatPeriod(String startDate, String? endDate) {
    if (endDate == null) {
      return _formatDate(startDate);
    }
    return '${_formatDate(startDate)} – ${_formatDate(endDate)}';
  }

  String _formatDate(String isoDate) {
    final parsed = DateTime.tryParse(isoDate);
    if (parsed == null) {
      return isoDate;
    }
    final day = parsed.day.toString().padLeft(2, '0');
    return '$day de ${_months[parsed.month - 1]} de ${parsed.year}';
  }
}

class _EventCompactRow extends StatelessWidget {
  final TalkEvent item;
  final String year;

  const _EventCompactRow({required this.item, required this.year});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final tokens = theme.extension<AppThemeExtension>();
    final yearStyle = (tokens?.monoXs ?? theme.textTheme.labelSmall)?.copyWith(
      color: tokens?.onSurfaceMuted ?? colorScheme.onSurfaceVariant,
    );

    return Container(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: colorScheme.outlineVariant)),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isCompact = constraints.maxWidth < 520;

          if (isCompact) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(year, style: yearStyle),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  item.title,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
              ],
            );
          }

          return Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              SizedBox(width: 80, child: Text(year, style: yearStyle)),
              const SizedBox(width: AppSpacing.lg),
              Expanded(
                child: Text(
                  item.title,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
