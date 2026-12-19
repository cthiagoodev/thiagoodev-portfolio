import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/di/injection.dart';
import 'package:portfolio_web/core/widgets/app_breadcrumb.dart';
import 'package:portfolio_web/core/widgets/app_page_shell.dart';
import 'package:portfolio_web/features/home/presentation/widgets/home_footer.dart';
import 'package:portfolio_web/features/home/presentation/widgets/home_header.dart';
import 'package:portfolio_web/features/social_contacts/domain/usecases/get_social_contacts_use_case.dart';
import 'package:portfolio_web/features/social_contacts/presentation/bloc/social_contacts_cubit.dart';
import 'package:portfolio_web/features/talks_events/domain/usecases/get_talk_events_use_case.dart';
import 'package:portfolio_web/features/talks_events/presentation/bloc/talks_events_cubit.dart';
import 'package:portfolio_web/features/talks_events/presentation/bloc/talks_events_state.dart';
import 'package:portfolio_web/features/talks_events/presentation/widgets/talks_events_section.dart';

class TalksEventsPage extends StatelessWidget {
  const TalksEventsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<TalksEventsCubit>(
          create: (_) =>
              TalksEventsCubit(injection<GetTalkEventsUseCase>())..load(),
        ),
        BlocProvider<SocialContactsCubit>(
          create: (_) =>
              SocialContactsCubit(injection<GetSocialContactsUseCase>())
                ..load(),
        ),
      ],
      child: const TalksEventsView(),
    );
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
