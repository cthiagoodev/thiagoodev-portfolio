import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';
import 'package:portfolio_web/features/projects/projects.dart';

class HomeProjectsSection extends StatelessWidget {
  const HomeProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProjectsCubit, ProjectsState>(
      builder: (context, state) {
        if (state is! ProjectsLoaded || state.projects.isEmpty) {
          return const SizedBox.shrink();
        }

        return Padding(
          padding: const EdgeInsets.only(top: AppSpacing.section),
          child: ProjectsSection(
            projects: state.projects,
            maxItems: 3,
            onViewAllTap: () => GoRouter.maybeOf(context)?.go('/projetos'),
          ),
        );
      },
    );
  }
}
