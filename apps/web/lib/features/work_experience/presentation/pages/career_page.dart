import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';
import 'package:portfolio_web/core/widgets/app_widgets.dart';
import 'package:portfolio_web/features/education/education.dart';
import 'package:portfolio_web/features/home/home.dart';
import 'package:portfolio_web/features/skills/skills.dart';
import 'package:portfolio_web/features/work_experience/presentation/bloc/work_experience_cubit.dart';
import 'package:portfolio_web/features/work_experience/presentation/bloc/work_experience_state.dart';
import 'package:portfolio_web/features/work_experience/presentation/widgets/work_experience_section.dart';

class CareerPage extends StatelessWidget {
  const CareerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const CareerView();
  }
}

class CareerView extends StatelessWidget {
  const CareerView({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppPageShell(
      header: HomeHeader(),
      breadcrumb: _CareerBreadcrumb(),
      footer: HomeFooter(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _CareerHeader(),
          SizedBox(height: AppSpacing.xl),
          _CareerExperienceBlock(),
          SizedBox(height: AppSpacing.xxl),
          _CareerEducationBlock(),
          SizedBox(height: AppSpacing.xxl),
          _CareerSkillsBlock(),
          SizedBox(height: AppSpacing.xxl),
          _CareerAboutBanner(),
        ],
      ),
    );
  }
}

class _CareerBreadcrumb extends StatelessWidget {
  const _CareerBreadcrumb();

  @override
  Widget build(BuildContext context) {
    return AppBreadcrumb(
      items: [
        AppBreadcrumbItem(
          label: 'Início',
          onTap: () => GoRouter.maybeOf(context)?.go('/'),
        ),
        const AppBreadcrumbItem(label: 'Carreira'),
      ],
    );
  }
}

class _CareerHeader extends StatelessWidget {
  const _CareerHeader();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final tokens = theme.extension<AppThemeExtension>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '// carreira',
          style: (tokens?.monoXs ?? theme.textTheme.labelSmall)?.copyWith(
            color: tokens?.accentAmber ?? colorScheme.tertiary,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          'Minha carreira',
          style: theme.textTheme.displaySmall?.copyWith(
            color: colorScheme.onSurface,
          ),
        ),
      ],
    );
  }
}

class _CareerExperienceBlock extends StatelessWidget {
  const _CareerExperienceBlock();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final tokens = theme.extension<AppThemeExtension>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          '// experiência',
          style: (tokens?.monoXs ?? theme.textTheme.labelSmall)?.copyWith(
            color: tokens?.accentAmber ?? colorScheme.tertiary,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        BlocBuilder<WorkExperienceCubit, WorkExperienceState>(
          builder: (context, state) {
            return WorkExperienceSection(
              items: state is WorkExperienceLoaded ? state.groups : const [],
              presentLabel: 'Atual',
            );
          },
        ),
      ],
    );
  }
}

class _CareerEducationBlock extends StatelessWidget {
  const _CareerEducationBlock();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EducationCubit, EducationState>(
      builder: (context, state) {
        return EducationSection(
          heading: 'Formação',
          items: state is EducationLoaded ? state.items : const [],
        );
      },
    );
  }
}

class _CareerSkillsBlock extends StatelessWidget {
  const _CareerSkillsBlock();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SkillsCubit, SkillsState>(
      builder: (context, state) {
        return SkillsSection(
          heading: 'Habilidades',
          skills: state is SkillsLoaded ? state.skills : const [],
        );
      },
    );
  }
}

class _CareerAboutBanner extends StatelessWidget {
  const _CareerAboutBanner();

  @override
  Widget build(BuildContext context) {
    return AppCrossLinkBanner(
      message: 'Quer conhecer o lado pessoal?',
      actionLabel: 'Sobre mim →',
      onActionTap: () => GoRouter.maybeOf(context)?.go('/sobre'),
    );
  }
}
