import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';
import 'package:portfolio_web/core/widgets/app_widgets.dart';
import 'package:portfolio_web/features/about/presentation/bloc/about_cubit.dart';
import 'package:portfolio_web/features/about/presentation/bloc/about_state.dart';
import 'package:portfolio_web/features/about/presentation/widgets/about_interests_section.dart';
import 'package:portfolio_web/features/about/presentation/widgets/about_intro_header.dart';
import 'package:portfolio_web/features/about/presentation/widgets/about_section.dart';
import 'package:portfolio_web/features/home/home.dart';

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
    return AppPageShell(
      header: const HomeHeader(),
      breadcrumb: AppBreadcrumb(
        items: [
          AppBreadcrumbItem(
            label: 'Início',
            onTap: () => GoRouter.maybeOf(context)?.go('/'),
          ),
          const AppBreadcrumbItem(label: 'Sobre'),
        ],
      ),
      footer: const HomeFooter(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BlocBuilder<AboutCubit, AboutState>(
            builder: (context, state) {
              if (state is! AboutLoaded) {
                return const SizedBox.shrink();
              }

              final summary = state.about.text?.trim();

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AboutIntroHeader(about: state.about),
                  if (summary != null && summary.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.xxl),
                    AboutSection(summary: summary),
                  ],
                ],
              );
            },
          ),
          const SizedBox(height: AppSpacing.xxl),
          const AboutInterestsSection(),
          const SizedBox(height: AppSpacing.xxl),
          AppCrossLinkBanner(
            message: 'Procurando o lado profissional?',
            actionLabel: 'Minha carreira →',
            onActionTap: () => GoRouter.maybeOf(context)?.go('/carreira'),
          ),
        ],
      ),
    );
  }
}
