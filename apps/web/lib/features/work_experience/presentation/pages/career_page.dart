import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';
import 'package:portfolio_web/core/widgets/app_widgets.dart';
import 'package:portfolio_web/features/education/education.dart';
import 'package:portfolio_web/features/home/home.dart';
import 'package:portfolio_web/features/skills/skills.dart';
import 'package:portfolio_web/features/social_contacts/social_contacts.dart';
import 'package:portfolio_web/features/work_experience/presentation/bloc/work_experience_cubit.dart';
import 'package:portfolio_web/features/work_experience/presentation/bloc/work_experience_state.dart';
import 'package:portfolio_web/features/work_experience/presentation/widgets/work_experience_section.dart';
import 'package:url_launcher/url_launcher.dart';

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
          _CareerExperienceBlock(),
          _CareerLinkedInButton(),
          _CareerEducationBlock(),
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

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppEyebrowLabel('// carreira'),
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
    return BlocBuilder<WorkExperienceCubit, WorkExperienceState>(
      builder: (context, state) {
        if (state is! WorkExperienceLoaded || state.groups.isEmpty) {
          return const SizedBox.shrink();
        }

        return Padding(
          padding: const EdgeInsets.only(top: AppSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const AppEyebrowLabel('// experiência'),
              const SizedBox(height: AppSpacing.md),
              WorkExperienceSection(items: state.groups, presentLabel: 'Atual'),
            ],
          ),
        );
      },
    );
  }
}

class _CareerEducationBlock extends StatelessWidget {
  const _CareerEducationBlock();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EducationCubit, EducationState>(
      builder: (context, state) {
        if (state is! EducationLoaded || state.items.isEmpty) {
          return const SizedBox.shrink();
        }

        return Padding(
          padding: const EdgeInsets.only(top: AppSpacing.xxl),
          child: EducationSection(heading: 'Formação', items: state.items),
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
        if (state is! SkillsLoaded || state.skills.isEmpty) {
          return const SizedBox.shrink();
        }

        return Padding(
          padding: const EdgeInsets.only(top: AppSpacing.xxl),
          child: SkillsSection(heading: 'Habilidades', skills: state.skills),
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

class _CareerLinkedInButton extends StatelessWidget {
  const _CareerLinkedInButton();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SocialContactsCubit, SocialContactsState>(
      builder: (context, state) {
        if (state is! SocialContactsLoaded) {
          return const SizedBox.shrink();
        }

        final linkedIn = state.contacts
            .where((contact) => contact.icon == SocialIcon.linkedin)
            .firstOrNull;
        if (linkedIn == null) {
          return const SizedBox.shrink();
        }

        return Padding(
          padding: const EdgeInsets.only(top: AppSpacing.lg),
          child: Align(
            alignment: Alignment.centerLeft,
            child: AppButton(
              label: 'Histórico completo no LinkedIn ↗',
              variant: AppButtonVariant.primary,
              onPressed: () => _openUrl(linkedIn.url),
            ),
          ),
        );
      },
    );
  }

  Future<void> _openUrl(String rawUrl) async {
    final uri = Uri.tryParse(rawUrl);
    if (uri == null) {
      return;
    }

    await launchUrl(uri, mode: LaunchMode.platformDefault);
  }
}
