import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/features/about/about.dart';
import 'package:portfolio_web/features/home/home.dart';
import 'package:portfolio_web/features/projects/projects.dart';
import 'package:portfolio_web/features/talks_events/talks_events.dart';
import 'package:portfolio_web/features/work_experience/work_experience.dart';

GoRouter createAppRouter() {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        pageBuilder: (context, state) =>
            _buildWebPage(state: state, child: const HomePage()),
      ),
      GoRoute(
        path: '/sobre',
        pageBuilder: (context, state) =>
            _buildWebPage(state: state, child: const AboutPage()),
      ),
      GoRoute(
        path: '/carreira',
        pageBuilder: (context, state) =>
            _buildWebPage(state: state, child: const CareerPage()),
      ),
      GoRoute(
        path: '/projetos',
        pageBuilder: (context, state) =>
            _buildWebPage(state: state, child: const ProjectsPage()),
      ),
      GoRoute(
        path: '/eventos',
        pageBuilder: (context, state) =>
            _buildWebPage(state: state, child: const TalksEventsPage()),
      ),
    ],
    errorPageBuilder: (context, state) =>
        _buildWebPage(state: state, child: const _NotFoundPage()),
  );
}

CustomTransitionPage<void> _buildWebPage({
  required GoRouterState state,
  required Widget child,
}) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 150),
    reverseTransitionDuration: const Duration(milliseconds: 150),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
        child: child,
      );
    },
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
