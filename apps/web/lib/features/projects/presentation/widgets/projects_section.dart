import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';
import 'package:portfolio_web/core/widgets/app_section_header.dart';
import 'package:portfolio_web/features/projects/domain/entities/project.dart';
import 'package:portfolio_web/features/projects/presentation/widgets/project_card.dart';

class ProjectsSection extends StatelessWidget {
  final String label;
  final String heading;
  final List<Project> projects;
  final int? maxItems;
  final VoidCallback? onViewAllTap;
  final Future<void> Function(Uri uri)? onOpenUrl;

  const ProjectsSection({
    super.key,
    this.label = '// projetos',
    this.heading = 'Projetos em destaque',
    required this.projects,
    this.maxItems,
    this.onViewAllTap,
    this.onOpenUrl,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final visibleProjects = maxItems != null && projects.length > maxItems!
        ? projects.take(maxItems!).toList()
        : projects;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppSectionHeader(
          label: label,
          heading: heading,
          actionLabel: onViewAllTap != null ? 'Ver todos →' : null,
          onActionTap: onViewAllTap,
        ),
        const SizedBox(height: AppSpacing.lg),
        if (visibleProjects.isEmpty)
          Text(
            'Não há projetos disponíveis no momento.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          )
        else
          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 640;

              if (!isWide) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (
                      var index = 0;
                      index < visibleProjects.length;
                      index++
                    ) ...[
                      if (index > 0) const SizedBox(height: AppSpacing.md),
                      ProjectCard(
                        project: visibleProjects[index],
                        isFeatured: index == 0,
                        onOpenUrl: onOpenUrl,
                      ).animate().fadeIn(duration: 280.ms),
                    ],
                  ],
                );
              }

              final rest = visibleProjects.sublist(1);

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ProjectCard(
                    project: visibleProjects.first,
                    isFeatured: true,
                    onOpenUrl: onOpenUrl,
                  ).animate().fadeIn(duration: 280.ms),
                  for (var i = 0; i < rest.length; i += 2) ...[
                    const SizedBox(height: AppSpacing.md),
                    _BentoPairRow(
                      first: ProjectCard(
                        project: rest[i],
                        onOpenUrl: onOpenUrl,
                      ).animate().fadeIn(duration: 280.ms),
                      second: i + 1 < rest.length
                          ? ProjectCard(
                              project: rest[i + 1],
                              onOpenUrl: onOpenUrl,
                            ).animate().fadeIn(duration: 280.ms)
                          : null,
                    ),
                  ],
                ],
              );
            },
          ),
      ],
    );
  }
}

class _BentoPairRow extends StatelessWidget {
  final Widget first;
  final Widget? second;

  const _BentoPairRow({required this.first, this.second});

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: first),
          const SizedBox(width: AppSpacing.md),
          Expanded(child: second ?? const SizedBox.shrink()),
        ],
      ),
    );
  }
}
