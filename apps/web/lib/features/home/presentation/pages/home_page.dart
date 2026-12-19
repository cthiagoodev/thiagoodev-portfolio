import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/di/injection.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';
import 'package:portfolio_web/features/about/domain/usecases/get_about_use_case.dart';
import 'package:portfolio_web/features/about/presentation/bloc/about_cubit.dart';
import 'package:portfolio_web/features/home/presentation/widgets/home_about_section.dart';
import 'package:portfolio_web/features/home/presentation/widgets/home_footer.dart';
import 'package:portfolio_web/features/home/presentation/widgets/home_header.dart';
import 'package:portfolio_web/features/home/presentation/widgets/home_projects_section.dart';
import 'package:portfolio_web/features/home/presentation/widgets/home_talks_events_section.dart';
import 'package:portfolio_web/features/projects/domain/usecases/get_projects_use_case.dart';
import 'package:portfolio_web/features/projects/presentation/bloc/projects_cubit.dart';
import 'package:portfolio_web/features/social_contacts/domain/usecases/get_social_contacts_use_case.dart';
import 'package:portfolio_web/features/social_contacts/presentation/bloc/social_contacts_cubit.dart';
import 'package:portfolio_web/features/talks_events/domain/usecases/get_talk_events_use_case.dart';
import 'package:portfolio_web/features/talks_events/presentation/bloc/talks_events_cubit.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AboutCubit>(
          create: (_) => AboutCubit(injection<GetAboutUseCase>())..load(),
        ),
        BlocProvider<SocialContactsCubit>(
          create: (_) =>
              SocialContactsCubit(injection<GetSocialContactsUseCase>())
                ..load(),
        ),
        BlocProvider<ProjectsCubit>(
          create: (_) => ProjectsCubit(injection<GetProjectsUseCase>())..load(),
        ),
        BlocProvider<TalksEventsCubit>(
          create: (_) =>
              TalksEventsCubit(injection<GetTalkEventsUseCase>())..load(),
        ),
      ],
      child: const HomeView(),
    );
  }
}

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final horizontalPadding = constraints.maxWidth < 600
              ? 20.0
              : AppSpacing.lg;

          return SingleChildScrollView(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 800),
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    horizontalPadding,
                    0,
                    horizontalPadding,
                    AppSpacing.xxl,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const HomeHeader(),
                      const SizedBox(height: AppSpacing.xxl),
                      HomeAboutSection(
                        onAboutTap: () =>
                            GoRouter.maybeOf(context)?.go('/sobre'),
                        onCareerTap: () =>
                            GoRouter.maybeOf(context)?.go('/carreira'),
                      ),
                      const SizedBox(height: AppSpacing.section),
                      const HomeProjectsSection(),
                      const SizedBox(height: AppSpacing.section),
                      const HomeTalksEventsSection(),
                      const SizedBox(height: AppSpacing.section),
                      const HomeFooter(),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
