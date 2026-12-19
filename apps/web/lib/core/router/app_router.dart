import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/features/about/presentation/pages/about_page.dart';
import 'package:portfolio_web/features/home/presentation/pages/home_page.dart';
import 'package:portfolio_web/features/projects/presentation/pages/projects_page.dart';
import 'package:portfolio_web/features/talks_events/presentation/pages/talks_events_page.dart';
import 'package:portfolio_web/features/work_experience/presentation/pages/career_page.dart';

GoRouter createAppRouter() {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const HomePage()),
      GoRoute(path: '/sobre', builder: (context, state) => const AboutPage()),
      GoRoute(
        path: '/carreira',
        builder: (context, state) => const CareerPage(),
      ),
      GoRoute(
        path: '/projetos',
        builder: (context, state) => const ProjectsPage(),
      ),
      GoRoute(
        path: '/eventos',
        builder: (context, state) => const TalksEventsPage(),
      ),
    ],
    errorBuilder: (context, state) => const _NotFoundPage(),
  );
}

class _NotFoundPage extends StatelessWidget {
  const _NotFoundPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          '404 - Página não encontrada',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
    );
  }
}
