import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/features/about/presentation/bloc/about_cubit.dart';
import 'package:portfolio_web/features/about/presentation/bloc/about_state.dart';
import 'package:portfolio_web/features/about/presentation/widgets/about_hero.dart';

class HomeAboutSection extends StatelessWidget {
  final VoidCallback? onAboutTap;
  final VoidCallback? onCareerTap;

  const HomeAboutSection({super.key, this.onAboutTap, this.onCareerTap});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AboutCubit, AboutState>(
      builder: (context, state) {
        if (state is! AboutLoaded) {
          return const SizedBox.shrink();
        }

        return AboutHero(
          about: state.about,
          onAboutTap: onAboutTap,
          onCareerTap: onCareerTap,
        );
      },
    );
  }
}
