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
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final tokens = theme.extension<AppThemeExtension>();

    return AppPageShell(
      header: const HomeHeader(),
      breadcrumb: AppBreadcrumb(
        items: [
          AppBreadcrumbItem(
            label: 'Início',
            onTap: () => GoRouter.maybeOf(context)?.go('/'),
          ),
          const AppBreadcrumbItem(label: 'Carreira'),
        ],
      ),
      footer: const HomeFooter(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            '// carreira',
            style: (tokens?.monoXs ?? theme.textTheme.labelSmall)?.copyWith(
              color: tokens?.accentAmber ?? colorScheme.tertiary,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Minha carreira',
            style: theme.textTheme.displaySmall?.copyWith(
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Engenheiro de Software · Fundador da Mobile Devs Ceará',
            style: theme.textTheme.titleMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 672),
            child: Text(
              'Construo aplicações escaláveis e bem arquitetadas com foco em Flutter/Dart e Java/Spring Boot — do backend e infraestrutura até a interface final.',
              style: theme.textTheme.bodyLarge?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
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
          const SizedBox(height: AppSpacing.xxl),
          BlocBuilder<EducationCubit, EducationState>(
            builder: (context, state) {
              return EducationSection(
                heading: 'Formação',
                items: state is EducationLoaded ? state.items : const [],
              );
            },
          ),
          const SizedBox(height: AppSpacing.xxl),
          BlocBuilder<SkillsCubit, SkillsState>(
            builder: (context, state) {
              return SkillsSection(
                heading: 'Habilidades',
                skills: state is SkillsLoaded ? state.skills : const [],
              );
            },
          ),
          const SizedBox(height: AppSpacing.xxl),
          AppCrossLinkBanner(
            message: 'Quer conhecer o lado pessoal?',
            actionLabel: 'Sobre mim →',
            onActionTap: () => GoRouter.maybeOf(context)?.go('/sobre'),
          ),
        ],
      ),
    );
  }
}
