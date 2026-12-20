import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/widgets/app_widgets.dart';
import 'package:portfolio_web/features/home/home.dart';
import 'package:portfolio_web/features/talks_events/presentation/bloc/talks_events_cubit.dart';
import 'package:portfolio_web/features/talks_events/presentation/bloc/talks_events_state.dart';
import 'package:portfolio_web/features/talks_events/presentation/widgets/talks_events_section.dart';

class TalksEventsPage extends StatelessWidget {
  const TalksEventsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const TalksEventsView();
  }
}

class TalksEventsView extends StatelessWidget {
  const TalksEventsView({super.key});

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
          const AppBreadcrumbItem(label: 'Eventos'),
        ],
      ),
      footer: const HomeFooter(),
      child: BlocBuilder<TalksEventsCubit, TalksEventsState>(
        builder: (context, state) {
          return TalksEventsSection(
            text: 'Talks, meetups presenciais e lives compartilhando aprendizado com a comunidade.',
            items: state is TalksEventsLoaded ? state.items : const [],
          );
        },
      ),
    );
  }
}
