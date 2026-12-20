import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';
import 'package:portfolio_web/features/talks_events/talks_events.dart';

class HomeTalksEventsSection extends StatelessWidget {
  const HomeTalksEventsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TalksEventsCubit, TalksEventsState>(
      builder: (context, state) {
        if (state is! TalksEventsLoaded || state.items.isEmpty) {
          return const SizedBox.shrink();
        }

        return Padding(
          padding: const EdgeInsets.only(top: AppSpacing.section),
          child: TalksEventsSection(
            items: state.items,
            compact: true,
            maxItems: 5,
            onViewAllTap: () => GoRouter.maybeOf(context)?.go('/eventos'),
          ),
        );
      },
    );
  }
}
