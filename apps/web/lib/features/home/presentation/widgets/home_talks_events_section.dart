import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';
import 'package:portfolio_web/core/widgets/app_widgets.dart';
import 'package:portfolio_web/features/talks_events/domain/entities/talk_event.dart';
import 'package:portfolio_web/features/talks_events/talks_events.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomeTalksEventsSection extends StatelessWidget {
  const HomeTalksEventsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TalksEventsCubit, TalksEventsState>(
      builder: (context, state) {
        final isLoading =
            state is TalksEventsInitial || state is TalksEventsLoading;
        if (!isLoading &&
            (state is! TalksEventsLoaded || state.items.isEmpty)) {
          return const SizedBox.shrink();
        }

        final items = isLoading
            ? List.generate(
                5,
                (index) => TalkEvent(
                  uuid: 'skeleton-event-$index',
                  title: BoneMock.title,
                  description: BoneMock.subtitle,
                  location: BoneMock.city,
                  startDate: '2024-06-01',
                  imageUrl: 'skeleton',
                ),
              )
            : (state as TalksEventsLoaded).items;

        return Padding(
          padding: const EdgeInsets.only(top: AppSpacing.section),
          child: AppSkeleton(
            enabled: isLoading,
            child: TalksEventsSection(
              items: items,
              compact: true,
              maxItems: 5,
              onViewAllTap: isLoading
                  ? null
                  : () => GoRouter.maybeOf(context)?.go('/eventos'),
            ),
          ),
        );
      },
    );
  }
}
