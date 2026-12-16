import 'package:material_ui/material_ui.dart';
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
          color: colorScheme.onSurface.withValues(alpha: 0.72),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var index = 0; index < widget.items.length; index++) ...[
          if (index > 0) const SizedBox(height: 20),
          _buildGroupItem(context, widget.items[index]),
        ],
      ],
    );
  }

  Widget _buildGroupItem(BuildContext context, WorkExperienceGroup group) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final latestRole = group.roles.first;
    final isExpanded = _expandedCompany == group.company;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          button: true,
          expanded: isExpanded,
          label: '${group.company} - ${latestRole.role}',
          child: InkWell(
            onTap: () {
              setState(() {
                _expandedCompany = isExpanded ? null : group.company;
              });
            },
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _CompanyAvatar(initials: group.companyInitials),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Flexible(
                              child: Text(
                                group.company,
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: colorScheme.onSurface,
                                ),
                              ),
                            ),
                            const SizedBox(width: 4),
                            Icon(
                              isExpanded
                                  ? Icons.keyboard_arrow_down
                                  : Icons.chevron_right,
                              size: 18,
                              color: colorScheme.onSurface.withValues(
                                alpha: 0.6,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          latestRole.role,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurface.withValues(
                              alpha: 0.72,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    _formatPeriod(latestRole.startDate, latestRole.endDate),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurface.withValues(alpha: 0.65),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (isExpanded) ...[
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.only(left: 52),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var index = 0; index < group.roles.length; index++) ...[
                  if (index > 0) const SizedBox(height: 16),
                  _buildRoleDetails(
                    context,
                    group.roles[index],
                    showTimeline: group.roles.length > 1,
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildRoleDetails(
    BuildContext context,
    WorkExperienceRole role, {
    required bool showTimeline,
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final paragraphs = role.description
        .split(RegExp(r'\n{2,}'))
        .map((paragraph) => paragraph.trim())
        .where((paragraph) => paragraph.isNotEmpty)
        .toList();

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          role.role,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w500,
            color: colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          _formatPeriod(role.startDate, role.endDate),
          style: theme.textTheme.bodySmall?.copyWith(
            color: colorScheme.onSurface.withValues(alpha: 0.65),
          ),
        ),
        if (paragraphs.isNotEmpty) const SizedBox(height: 8),
        for (var index = 0; index < paragraphs.length; index++) ...[
          if (index > 0) const SizedBox(height: 10),
          Text(
            paragraphs[index],
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurface.withValues(alpha: 0.78),
              height: 1.55,
            ),
          ),
        ],
      ],
    );

    if (!showTimeline) {
      return content;
    }

    return Container(
      decoration: BoxDecoration(
        border: Border(left: BorderSide(color: colorScheme.outline)),
      ),
      padding: const EdgeInsets.only(left: 14),
      child: content,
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

class _CompanyAvatar extends StatelessWidget {
  final String initials;

  const _CompanyAvatar({required this.initials});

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
