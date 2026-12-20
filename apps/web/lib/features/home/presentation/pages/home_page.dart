import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';
import 'package:portfolio_web/features/home/presentation/widgets/home_about_section.dart';
import 'package:portfolio_web/features/home/presentation/widgets/home_footer.dart';
import 'package:portfolio_web/features/home/presentation/widgets/home_header.dart';
import 'package:portfolio_web/features/home/presentation/widgets/home_projects_section.dart';
import 'package:portfolio_web/features/home/presentation/widgets/home_talks_events_section.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const HomeView();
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
                      const HomeProjectsSection(),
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
