import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';
import 'package:portfolio_web/core/utils/date_formatter.dart';
import 'package:portfolio_web/core/widgets/app_widgets.dart';
import 'package:portfolio_web/features/work_experience/domain/entities/work_experience_group.dart';
import 'package:portfolio_web/features/work_experience/domain/entities/work_experience_role.dart';

class WorkExperienceCard extends StatelessWidget {
  final WorkExperienceGroup group;
  final String presentLabel;
  final bool isExpanded;
  final VoidCallback onToggle;

  const WorkExperienceCard({
    super.key,
    required this.group,
    required this.presentLabel,
    required this.isExpanded,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final latestRole = group.roles.first;
    final oldestRole = group.roles.last;
    final totalPeriod = DateFormatter.formatMonthYearPeriod(
      oldestRole.startDate,
      latestRole.endDate,
      presentLabel: presentLabel,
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
            _CardHeaderRow(
              company: group.company,
              period: totalPeriod,
              isCurrent: latestRole.endDate == null,
              presentLabel: presentLabel,
              isExpanded: isExpanded,
            ),
            if (isExpanded) ...[
              const SizedBox(height: AppSpacing.md),
              _ExpandedRolesList(
                roles: group.roles,
                presentLabel: presentLabel,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _CardHeaderRow extends StatelessWidget {
  final String company;
  final String period;
  final bool isCurrent;
  final String presentLabel;
  final bool isExpanded;

  const _CardHeaderRow({
    required this.company,
    required this.period,
    required this.isCurrent,
    required this.presentLabel,
    required this.isExpanded,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final tokens = theme.extension<AppThemeExtension>();
    final metaStyle = (tokens?.monoXs ?? theme.textTheme.labelSmall)?.copyWith(
      color: tokens?.onSurfaceMuted ?? colorScheme.onSurfaceVariant,
    );

    return Container(
      padding: isExpanded
          ? const EdgeInsets.only(bottom: AppSpacing.sm)
          : EdgeInsets.zero,
      decoration: isExpanded
          ? BoxDecoration(
              border: Border(
                bottom: BorderSide(color: colorScheme.outlineVariant),
              ),
            )
          : null,
      child: Row(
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
                  company,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
                if (isCurrent)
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
                    period,
                    style: metaStyle,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: AppSpacing.xs),
                Icon(
                  isExpanded ? Icons.keyboard_arrow_down : Icons.chevron_right,
                  size: 18,
                  color: colorScheme.onSurfaceVariant,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ExpandedRolesList extends StatelessWidget {
  final List<WorkExperienceRole> roles;
  final String presentLabel;

  const _ExpandedRolesList({required this.roles, required this.presentLabel});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var index = 0; index < roles.length; index++)
          _RoleTimelineItem(
            role: roles[index],
            period: DateFormatter.formatMonthYearPeriod(
              roles[index].startDate,
              roles[index].endDate,
              presentLabel: presentLabel,
            ),
            isFirst: index == 0,
            isLast: index == roles.length - 1,
          ),
      ],
    );
  }
}

class _RoleTimelineItem extends StatelessWidget {
  final WorkExperienceRole role;
  final String period;
  final bool isFirst;
  final bool isLast;

  const _RoleTimelineItem({
    required this.role,
    required this.period,
    required this.isFirst,
    required this.isLast,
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

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _TimelineRail(isFirst: isFirst, isLast: isLast),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Expanded(
                        child: Text(
                          role.role,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                            color: colorScheme.onSurface,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Text(
                        period,
                        style: (tokens?.monoXs ?? theme.textTheme.labelSmall)
                            ?.copyWith(
                              color:
                                  tokens?.onSurfaceMuted ??
                                  colorScheme.onSurfaceVariant,
                            ),
                      ),
                    ],
                  ),
                  if (paragraphs.isNotEmpty)
                    const SizedBox(height: AppSpacing.xs),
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
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TimelineRail extends StatelessWidget {
  final bool isFirst;
  final bool isLast;

  const _TimelineRail({required this.isFirst, required this.isLast});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final tokens = theme.extension<AppThemeExtension>();
    final dotColor = isFirst
        ? (tokens?.accentAmber ?? colorScheme.tertiary)
        : colorScheme.outline;

    return SizedBox(
      width: 12,
      child: Column(
        children: [
          const SizedBox(height: 7),
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
          ),
          if (!isLast)
            Expanded(
              child: Container(width: 1, color: colorScheme.outlineVariant),
            ),
        ],
      ),
    );
  }
}
