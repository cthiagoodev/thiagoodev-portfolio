import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:portfolio_web/core/di/injection.dart';
import 'package:portfolio_web/core/router/app_router.dart';
import 'package:portfolio_web/core/theme/app_theme.dart';
import 'package:portfolio_web/features/about/about.dart';
import 'package:portfolio_web/features/education/education.dart';
import 'package:portfolio_web/features/projects/projects.dart';
import 'package:portfolio_web/features/skills/skills.dart';
import 'package:portfolio_web/features/social_contacts/social_contacts.dart';
import 'package:portfolio_web/features/talks_events/talks_events.dart';
import 'package:portfolio_web/features/work_experience/work_experience.dart';

class PortfolioApp extends StatefulWidget {
  const PortfolioApp({super.key});

  @override
  State<PortfolioApp> createState() => _PortfolioAppState();
}

class _PortfolioAppState extends State<PortfolioApp> {
  late final GoRouter _router = createAppRouter();

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AboutCubit>(
          create: (_) => AboutCubit(injection())..load(),
        ),
        BlocProvider<SocialContactsCubit>(
          create: (_) => SocialContactsCubit(injection())..load(),
        ),
        BlocProvider<ProjectsCubit>(
          create: (_) => ProjectsCubit(injection())..load(),
        ),
        BlocProvider<TalksEventsCubit>(
          create: (_) => TalksEventsCubit(injection())..load(),
        ),
        BlocProvider<WorkExperienceCubit>(
          create: (_) => WorkExperienceCubit(injection())..load(),
        ),
        BlocProvider<EducationCubit>(
          create: (_) => EducationCubit(injection())..load(),
        ),
        BlocProvider<SkillsCubit>(
          create: (_) => SkillsCubit(injection())..load(),
        ),
      ],
      child: MaterialApp.router(
        title: 'Thiago Sousa',
        theme: AppTheme.dark,
        themeMode: ThemeMode.dark,
        routerConfig: _router,
        debugShowCheckedModeBanner: false,
        builder: (context, child) {
          final theme = Theme.of(context);
          final colorScheme = theme.colorScheme;
          return SkeletonizerConfig(
            data: SkeletonizerConfigData(
              ignoreContainers: true,
              brightness: theme.brightness,
              effectResolver: (_) => ShimmerEffect(
                baseColor: colorScheme.surfaceContainerHigh,
                highlightColor: colorScheme.surfaceContainerHighest,
                duration: const Duration(milliseconds: 1400),
              ),
            ),
            child: child ?? const SizedBox.shrink(),
          );
        },
      ),
    );
  }
}
