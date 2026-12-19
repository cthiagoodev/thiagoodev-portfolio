import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/features/projects/presentation/bloc/projects_cubit.dart';
import 'package:portfolio_web/features/projects/presentation/bloc/projects_state.dart';
import 'package:portfolio_web/features/projects/presentation/widgets/projects_section.dart';

class HomeProjectsSection extends StatelessWidget {
  const HomeProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProjectsCubit, ProjectsState>(
      builder: (context, state) {
        return ProjectsSection(
          projects: state is ProjectsLoaded ? state.projects : const [],
          maxItems: 5,
          onViewAllTap: () => GoRouter.maybeOf(context)?.go('/projetos'),
        );
      },
    );
  }
}
