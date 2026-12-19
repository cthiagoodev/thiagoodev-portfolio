import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/di/injection.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';
import 'package:portfolio_web/core/widgets/app_breadcrumb.dart';
import 'package:portfolio_web/core/widgets/app_cross_link_banner.dart';
import 'package:portfolio_web/core/widgets/app_page_shell.dart';
import 'package:portfolio_web/features/education/domain/usecases/get_educations_use_case.dart';
import 'package:portfolio_web/features/education/presentation/bloc/education_cubit.dart';
import 'package:portfolio_web/features/education/presentation/bloc/education_state.dart';
import 'package:portfolio_web/features/education/presentation/widgets/education_section.dart';
import 'package:portfolio_web/features/home/presentation/widgets/home_footer.dart';
import 'package:portfolio_web/features/home/presentation/widgets/home_header.dart';
import 'package:portfolio_web/features/skills/domain/usecases/get_skills_use_case.dart';
import 'package:portfolio_web/features/skills/presentation/bloc/skills_cubit.dart';
import 'package:portfolio_web/features/skills/presentation/bloc/skills_state.dart';
import 'package:portfolio_web/features/skills/presentation/widgets/skills_section.dart';
import 'package:portfolio_web/features/social_contacts/domain/usecases/get_social_contacts_use_case.dart';
import 'package:portfolio_web/features/social_contacts/presentation/bloc/social_contacts_cubit.dart';
import 'package:portfolio_web/features/work_experience/domain/usecases/get_work_experiences_use_case.dart';
import 'package:portfolio_web/features/work_experience/presentation/bloc/work_experience_cubit.dart';
import 'package:portfolio_web/features/work_experience/presentation/bloc/work_experience_state.dart';
import 'package:portfolio_web/features/work_experience/presentation/widgets/work_experience_section.dart';

class CareerPage extends StatelessWidget {
  const CareerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<WorkExperienceCubit>(
          create: (_) =>
              WorkExperienceCubit(injection<GetWorkExperiencesUseCase>())
                ..load(),
        ),
        BlocProvider<EducationCubit>(
          create: (_) =>
              EducationCubit(injection<GetEducationsUseCase>())..load(),
        ),
        BlocProvider<SkillsCubit>(
          create: (_) => SkillsCubit(injection<GetSkillsUseCase>())..load(),
        ),
        BlocProvider<SocialContactsCubit>(
          create: (_) =>
              SocialContactsCubit(injection<GetSocialContactsUseCase>())
                ..load(),
        ),
      ],
      child: const CareerView(),
    );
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
