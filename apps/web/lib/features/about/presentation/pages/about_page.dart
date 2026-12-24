import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';
import 'package:portfolio_web/core/widgets/app_widgets.dart';
import 'package:portfolio_web/features/about/domain/entities/about.dart';
import 'package:portfolio_web/features/about/domain/entities/about_interest.dart';
import 'package:portfolio_web/features/about/presentation/bloc/about_cubit.dart';
import 'package:portfolio_web/features/about/presentation/bloc/about_state.dart';
import 'package:portfolio_web/features/about/presentation/widgets/about_interests_section.dart';
import 'package:portfolio_web/features/about/presentation/widgets/about_intro_header.dart';
import 'package:portfolio_web/features/about/presentation/widgets/about_section.dart';
import 'package:portfolio_web/features/home/home.dart';
import 'package:skeletonizer/skeletonizer.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const AboutView();
  }
}

class AboutView extends StatelessWidget {
  const AboutView({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppPageShell(
      header: HomeHeader(),
      breadcrumb: _AboutBreadcrumb(),
      footer: HomeFooter(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _AboutStoryBlock(),
          SizedBox(height: AppSpacing.xxl),
          _AboutCareerBanner(),
        ],
      ),
    );
  }
}

class _AboutBreadcrumb extends StatelessWidget {
  const _AboutBreadcrumb();

  @override
  Widget build(BuildContext context) {
    return AppBreadcrumb(
      items: [
        AppBreadcrumbItem(
          label: 'Início',
          onTap: () => GoRouter.maybeOf(context)?.go('/'),
        ),
        const AppBreadcrumbItem(label: 'Sobre'),
      ],
    );
  }
}

class _AboutStoryBlock extends StatelessWidget {
  const _AboutStoryBlock();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AboutCubit, AboutState>(
      builder: (context, state) {
        final isLoading = state is AboutInitial || state is AboutLoading;
        if (!isLoading && state is! AboutLoaded) {
          return const SizedBox.shrink();
        }

        final about = isLoading
            ? About(
                uuid: 'skeleton-about',
                name: BoneMock.fullName,
                description: BoneMock.paragraph,
                text: '${BoneMock.paragraph}\n\n${BoneMock.paragraph}',
                profileImage: 'skeleton',
                interests: [
                  AboutInterest(
                    title: BoneMock.words(2),
                    description: BoneMock.subtitle,
                    icon: AboutInterestIcon.universe,
                  ),
                  AboutInterest(
                    title: BoneMock.words(2),
                    description: BoneMock.subtitle,
                    icon: AboutInterestIcon.music,
                  ),
                  AboutInterest(
                    title: BoneMock.words(2),
                    description: BoneMock.subtitle,
                    icon: AboutInterestIcon.writing,
                  ),
                ],
              )
            : (state as AboutLoaded).about;

        final summary = about.text?.trim();

        return AppSkeleton(
          enabled: isLoading,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AboutIntroHeader(about: about),
              if (summary != null && summary.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.xxl),
                AboutSection(summary: summary),
              ],
              if (about.interests.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.xxl),
                AboutInterestsSection(interests: about.interests),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _AboutCareerBanner extends StatelessWidget {
  const _AboutCareerBanner();

  @override
  Widget build(BuildContext context) {
    return AppCrossLinkBanner(
      message: 'Procurando o lado profissional?',
      actionLabel: 'Minha carreira →',
      onActionTap: () => GoRouter.maybeOf(context)?.go('/carreira'),
    );
  }
}
