import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';
import 'package:portfolio_web/core/widgets/app_card.dart';
import 'package:portfolio_web/core/widgets/app_section_header.dart';
import 'package:portfolio_web/features/education/domain/entities/education.dart';

class EducationSection extends StatelessWidget {
  static const List<String> _months = [
    'Jan.',
    'Fev.',
    'Mar.',
    'Abr.',
    'Mai.',
    'Jun.',
    'Jul.',
    'Ago.',
    'Set.',
    'Out.',
    'Nov.',
    'Dez.',
  ];

  final String heading;
  final List<Education> items;

  const EducationSection({
    super.key,
    this.heading = 'Formação',
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppSectionHeader(label: '// formação', heading: heading),
        const SizedBox(height: AppSpacing.lg),
        if (items.isEmpty)
          Text(
            'Não há informações de formação disponíveis no momento.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          )
        else
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var index = 0; index < items.length; index++) ...[
                if (index > 0) const SizedBox(height: AppSpacing.md),
                _EducationCard(
                  item: items[index],
                  period: _formatPeriod(
                    items[index].startDate,
                    items[index].endDate,
                  ),
                ),
              ],
            ],
          ),
      ],
    );
  }

  String _formatPeriod(String startDate, String? endDate) {
    final end = endDate == null ? 'Atual' : _formatDate(endDate);
    return '${_formatDate(startDate)} - $end';
  }

  String _formatDate(String isoDate) {
    final parsed = DateTime.tryParse(isoDate);
    if (parsed == null) {
      return isoDate;
    }
    return '${_months[parsed.month - 1]} de ${parsed.year}';
  }
}

class _EducationCard extends StatelessWidget {
  final Education item;
  final String period;

  const _EducationCard({required this.item, required this.period});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final tokens = theme.extension<AppThemeExtension>();
    final metaStyle = (tokens?.monoXs ?? theme.textTheme.labelSmall)?.copyWith(
      color: tokens?.onSurfaceMuted ?? colorScheme.onSurfaceVariant,
    );

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(child: Text(period, style: metaStyle)),
              const SizedBox(width: AppSpacing.sm),
              Flexible(
                child: Text(
                  item.educationalInstitution,
                  style: metaStyle,
                  textAlign: TextAlign.end,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            item.course,
            style: theme.textTheme.titleMedium?.copyWith(
              color: colorScheme.onSurface,
            ),
          ),
          if (item.description.trim().isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              item.description,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
