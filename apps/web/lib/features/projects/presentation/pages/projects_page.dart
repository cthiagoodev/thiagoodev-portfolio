import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/widgets/app_widgets.dart';
import 'package:portfolio_web/features/home/home.dart';
import 'package:portfolio_web/features/projects/domain/entities/project.dart';
import 'package:portfolio_web/features/projects/presentation/bloc/projects_cubit.dart';
import 'package:portfolio_web/features/projects/presentation/bloc/projects_state.dart';
import 'package:portfolio_web/features/projects/presentation/widgets/projects_section.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ProjectsPage extends StatelessWidget {
  const ProjectsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ProjectsView();
  }
}

class ProjectsView extends StatelessWidget {
  const ProjectsView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppPageShell(
      header: const HomeHeader(),
      breadcrumb: AppBreadcrumb(
        items: [
          AppBreadcrumbItem(
            label: 'Início',
            onTap: () => GoRouter.maybeOf(context)?.go('/'),
          ),
          const AppBreadcrumbItem(label: 'Projetos'),
        ],
      ),
      footer: const HomeFooter(),
      child: BlocBuilder<ProjectsCubit, ProjectsState>(
        builder: (context, state) {
          final isLoading =
              state is ProjectsInitial || state is ProjectsLoading;
          final projects = isLoading
              ? List.generate(
                  4,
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
              : state is ProjectsLoaded
              ? state.projects
              : const <Project>[];

          return AppSkeleton(
            enabled: isLoading,
            child: ProjectsSection(
              heading: 'Todos os projetos',
              projects: projects,
            ),
          );
        },
      ),
    );
  }
}
