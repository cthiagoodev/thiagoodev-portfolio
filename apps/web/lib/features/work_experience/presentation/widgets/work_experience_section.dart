import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';
import 'package:portfolio_web/features/work_experience/domain/entities/work_experience_group.dart';
import 'package:portfolio_web/features/work_experience/presentation/widgets/work_experience_card.dart';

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
          WorkExperienceCard(
            group: widget.items[index],
            presentLabel: widget.presentLabel,
            isExpanded: _expandedCompany == widget.items[index].company,
            onToggle: () => _toggleCompany(widget.items[index].company),
          ),
        ],
      ],
    );
  }

  void _toggleCompany(String company) {
    setState(() {
      _expandedCompany = _expandedCompany == company ? null : company;
    });
  }
}
