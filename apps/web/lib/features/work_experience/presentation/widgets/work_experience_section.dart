import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';
import 'package:portfolio_web/core/widgets/app_card.dart';
import 'package:portfolio_web/core/widgets/app_chip.dart';
import 'package:portfolio_web/features/work_experience/domain/entities/work_experience_group.dart';
import 'package:portfolio_web/features/work_experience/domain/entities/work_experience_role.dart';

class WorkExperienceSection extends StatefulWidget {
  final List<WorkExperienceGroup> items;
  final String presentLabel;

  const WorkExperienceSection({
    super.key,
    required this.items,
    this.presentLabel = 'Atual',
  });

  @override
  State<WorkExperienceSection> createState() => _WorkExperienceSectionState();
}

class _WorkExperienceSectionState extends State<WorkExperienceSection> {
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

  String? _expandedCompany;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    if (widget.items.isEmpty) {
      return Text(
        'Não há experiências profissionais disponíveis no momento.',
        style: theme.textTheme.bodyMedium?.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var index = 0; index < widget.items.length; index++) ...[
          if (index > 0) const SizedBox(height: AppSpacing.md),
          _WorkExperienceCard(
            group: widget.items[index],
            presentLabel: widget.presentLabel,
            isExpanded: _expandedCompany == widget.items[index].company,
            formatPeriod: _formatPeriod,
            onToggle: () {
              setState(() {
                final company = widget.items[index].company;
                _expandedCompany = _expandedCompany == company ? null : company;
              });
            },
          ),
        ],
      ],
    );
  }

  String _formatPeriod(String startDate, String? endDate) {
    final end = endDate == null ? widget.presentLabel : _formatDate(endDate);
    return '${_formatDate(startDate)} – $end';
  }

  String _formatDate(String isoDate) {
    final parsed = DateTime.tryParse(isoDate);
    if (parsed == null) {
      return isoDate;
    }
    return '${_months[parsed.month - 1]} de ${parsed.year}';
  }
}

class _WorkExperienceCard extends StatelessWidget {
  final WorkExperienceGroup group;
  final String presentLabel;
  final bool isExpanded;
  final String Function(String startDate, String? endDate) formatPeriod;
  final VoidCallback onToggle;

  const _WorkExperienceCard({
    required this.group,
    required this.presentLabel,
    required this.isExpanded,
    required this.formatPeriod,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final tokens = theme.extension<AppThemeExtension>();
    final latestRole = group.roles.first;
    final metaStyle = (tokens?.monoXs ?? theme.textTheme.labelSmall)?.copyWith(
      color: tokens?.onSurfaceMuted ?? colorScheme.onSurfaceVariant,
    );

    return Semantics(
      button: true,
      expanded: isExpanded,
      label: '${group.company} - ${latestRole.role}',
      child: AppCard(
        onTap: onToggle,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.xs,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        formatPeriod(latestRole.startDate, latestRole.endDate),
                        style: metaStyle,
                      ),
                      if (latestRole.endDate == null)
                        AppChip(label: presentLabel, tone: AppChipTone.accent),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Flexible(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Flexible(
                        child: Text(
                          group.company,
                          style: metaStyle,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Icon(
                        isExpanded
                            ? Icons.keyboard_arrow_down
                            : Icons.chevron_right,
                        size: 18,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              latestRole.role,
              style: theme.textTheme.titleMedium?.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
            if (isExpanded) ...[
              const SizedBox(height: AppSpacing.md),
              Container(
                padding: const EdgeInsets.only(top: AppSpacing.sm),
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(color: colorScheme.outlineVariant),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (
                      var index = 0;
                      index < group.roles.length;
                      index++
                    ) ...[
                      if (index > 0) const SizedBox(height: AppSpacing.md),
                      _RoleDetailItem(
                        role: group.roles[index],
                        period: formatPeriod(
                          group.roles[index].startDate,
                          group.roles[index].endDate,
                        ),
                        showRoleHeader: group.roles.length > 1,
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _RoleDetailItem extends StatelessWidget {
  final WorkExperienceRole role;
  final String period;
  final bool showRoleHeader;

  const _RoleDetailItem({
    required this.role,
    required this.period,
    required this.showRoleHeader,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final tokens = theme.extension<AppThemeExtension>();
    final paragraphs = role.description
        .split(RegExp(r'\n{2,}'))
        .map((paragraph) => paragraph.trim())
        .where((paragraph) => paragraph.isNotEmpty)
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showRoleHeader) ...[
          Text(
            role.role,
            style: theme.textTheme.titleSmall?.copyWith(
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            period,
            style: (tokens?.monoXs ?? theme.textTheme.labelSmall)?.copyWith(
              color: tokens?.onSurfaceMuted ?? colorScheme.onSurfaceVariant,
            ),
          ),
          if (paragraphs.isNotEmpty) const SizedBox(height: AppSpacing.sm),
        ],
        for (var index = 0; index < paragraphs.length; index++) ...[
          if (index > 0) const SizedBox(height: AppSpacing.sm),
          Text(
            paragraphs[index],
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );
  }
}
