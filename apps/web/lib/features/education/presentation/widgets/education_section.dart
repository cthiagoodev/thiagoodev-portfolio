import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';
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
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          heading,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: colorScheme.onSurface,
          ),
        ).animate().fadeIn(duration: 280.ms),
        const SizedBox(height: 20),
        if (items.isEmpty)
          Text(
            'Não há informações de formação disponíveis no momento.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurface.withValues(alpha: 0.72),
            ),
          )
        else
          Column(
            children: [
              for (var index = 0; index < items.length; index++) ...[
                if (index > 0) const SizedBox(height: 24),
                _buildEducationRow(context, items[index]),
              ],
            ],
          ),
      ],
    );
  }

  Widget _buildEducationRow(BuildContext context, Education item) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _InstitutionAvatar(initials: item.institutionInitials),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.educationalInstitution,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                item.course,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurface.withValues(alpha: 0.72),
                ),
              ),
              if (item.description.trim().isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(
                  item.description,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurface.withValues(alpha: 0.72),
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(width: 12),
        Text(
          _formatPeriod(item.startDate, item.endDate),
          style: theme.textTheme.bodySmall?.copyWith(
            color: colorScheme.onSurface.withValues(alpha: 0.65),
          ),
        ),
      ],
    ).animate().fadeIn(duration: 300.ms);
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

class _InstitutionAvatar extends StatelessWidget {
  final String initials;

  const _InstitutionAvatar({required this.initials});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: colorScheme.secondary,
        border: Border.all(color: colorScheme.outline),
      ),
      alignment: Alignment.center,
      child: Text(
        initials,
        style: theme.textTheme.labelMedium?.copyWith(
          fontWeight: FontWeight.w600,
          color: colorScheme.onSecondary,
        ),
      ),
    );
  }
}
