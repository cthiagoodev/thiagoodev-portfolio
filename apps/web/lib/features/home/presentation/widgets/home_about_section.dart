import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/widgets/app_widgets.dart';
import 'package:portfolio_web/features/about/about.dart';
import 'package:portfolio_web/features/about/domain/entities/about.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomeAboutSection extends StatelessWidget {
  final VoidCallback? onAboutTap;
  final VoidCallback? onCareerTap;

  const HomeAboutSection({super.key, this.onAboutTap, this.onCareerTap});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AboutCubit, AboutState>(
      builder: (context, state) {
        final isLoading = state is AboutInitial || state is AboutLoading;
        if (!isLoading && state is! AboutLoaded) {
          return const SizedBox.shrink();
        }

        final about = isLoading
            ? About(
                uuid: 'skeleton-about',
                name: BoneMock.fullName,
                description: BoneMock.paragraph,
              )
            : (state as AboutLoaded).about;

        return AppSkeleton(
          enabled: isLoading,
          child: AboutHero(
            about: about,
            onAboutTap: isLoading ? null : onAboutTap,
            onCareerTap: isLoading ? null : onCareerTap,
          ),
        );
      },
    );
  }
}
