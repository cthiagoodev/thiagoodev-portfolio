import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/features/talks_events/presentation/bloc/talks_events_cubit.dart';
import 'package:portfolio_web/features/talks_events/presentation/bloc/talks_events_state.dart';
import 'package:portfolio_web/features/talks_events/presentation/widgets/talks_events_section.dart';

class HomeTalksEventsSection extends StatelessWidget {
  const HomeTalksEventsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TalksEventsCubit, TalksEventsState>(
      builder: (context, state) {
        return TalksEventsSection(
          items: state is TalksEventsLoaded ? state.items : const [],
          compact: true,
          maxItems: 5,
          onViewAllTap: () => GoRouter.maybeOf(context)?.go('/eventos'),
        );
      },
    );
  }
}
