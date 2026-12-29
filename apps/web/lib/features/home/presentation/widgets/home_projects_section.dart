import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';
import 'package:portfolio_web/core/widgets/app_widgets.dart';
import 'package:portfolio_web/features/projects/domain/entities/project.dart';
import 'package:portfolio_web/features/projects/projects.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomeProjectsSection extends StatelessWidget {
  const HomeProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProjectsCubit, ProjectsState>(
      builder: (context, state) {
        final isLoading = state is ProjectsInitial || state is ProjectsLoading;
        if (!isLoading &&
            (state is! ProjectsLoaded || state.projects.isEmpty)) {
          return const SizedBox.shrink();
        }

        final projects = isLoading
            ? List.generate(
                3,
                (index) => Project(
                  uuid: 'skeleton-project-$index',
                  name: BoneMock.words(2),
                  description: BoneMock.subtitle,
                  startDate: '2024-01-01',
                  skills: [
                    BoneMock.words(1),
                    BoneMock.words(1),
                    BoneMock.words(1),
                  ],
                ),
              )
            : (state as ProjectsLoaded).projects;

        return Padding(
          padding: const EdgeInsets.only(top: AppSpacing.section),
          child: AppSkeleton(
            enabled: isLoading,
            child: ProjectsSection(
              projects: projects,
              maxItems: 3,
              onViewAllTap: isLoading
                  ? null
                  : () => GoRouter.maybeOf(context)?.go('/projetos'),
            ),
          ),
        );
      },
    );
  }
}
