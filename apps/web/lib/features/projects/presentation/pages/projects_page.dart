import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/di/injection.dart';
import 'package:portfolio_web/core/widgets/app_breadcrumb.dart';
import 'package:portfolio_web/core/widgets/app_page_shell.dart';
import 'package:portfolio_web/features/home/presentation/widgets/home_footer.dart';
import 'package:portfolio_web/features/home/presentation/widgets/home_header.dart';
import 'package:portfolio_web/features/projects/domain/usecases/get_projects_use_case.dart';
import 'package:portfolio_web/features/projects/presentation/bloc/projects_cubit.dart';
import 'package:portfolio_web/features/projects/presentation/bloc/projects_state.dart';
import 'package:portfolio_web/features/projects/presentation/widgets/projects_section.dart';
import 'package:portfolio_web/features/social_contacts/domain/usecases/get_social_contacts_use_case.dart';
import 'package:portfolio_web/features/social_contacts/presentation/bloc/social_contacts_cubit.dart';

class ProjectsPage extends StatelessWidget {
  const ProjectsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ProjectsCubit>(
          create: (_) => ProjectsCubit(injection<GetProjectsUseCase>())..load(),
        ),
        BlocProvider<SocialContactsCubit>(
          create: (_) =>
              SocialContactsCubit(injection<GetSocialContactsUseCase>())
                ..load(),
        ),
      ],
      child: const ProjectsView(),
    );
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
          return ProjectsSection(
            heading: 'Todos os projetos',
            projects: state is ProjectsLoaded ? state.projects : const [],
          );
        },
      ),
    );
  }
}
