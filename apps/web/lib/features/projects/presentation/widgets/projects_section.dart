import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/features/projects/domain/entities/project.dart';
import 'package:portfolio_web/features/projects/presentation/widgets/project_card.dart';

class ProjectsSection extends StatelessWidget {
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

  final String label;
  final String heading;
  final String text;
  final List<Project> projects;
  final Future<void> Function(Uri uri)? onOpenUrl;

  const ProjectsSection({
    super.key,
    this.label = 'Meus Projetos',
    this.heading = 'Confira meus últimos trabalhos',
    this.text = '',
    required this.projects,
    this.onOpenUrl,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(child: Divider(color: colorScheme.outline)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: colorScheme.primary,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  label,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: colorScheme.onPrimary,
                  ),
                ),
              ),
            ),
            Expanded(child: Divider(color: colorScheme.outline)),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          heading,
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: colorScheme.onSurface,
          ),
        ),
        if (text.trim().isNotEmpty) ...[
          const SizedBox(height: 12),
          Text(
            text,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: colorScheme.onSurface.withValues(alpha: 0.72),
            ),
          ),
        ],
        const SizedBox(height: 28),
        if (projects.isEmpty)
          Text(
            'Não há projetos disponíveis no momento.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurface.withValues(alpha: 0.72),
            ),
          )
        else
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 640 ? 2 : 1;
              const spacing = 12.0;
              final itemWidth =
                  (constraints.maxWidth - (columns - 1) * spacing) / columns;

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: [
                  for (final project in projects)
                    SizedBox(
                      width: itemWidth,
                      child: ProjectCard(
                        project: project,
                        dates: _formatPeriod(
                          project.startDate,
                          project.endDate,
                        ),
                        onOpenUrl: onOpenUrl,
                      ).animate().fadeIn(duration: 300.ms),
                    ),
                ],
              );
            },
          ),
      ],
    );
  }

  String _formatPeriod(String startDate, String? endDate) {
    final end = endDate == null ? 'Atual' : _formatDate(endDate);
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
