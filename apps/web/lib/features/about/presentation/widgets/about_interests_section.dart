import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';
import 'package:portfolio_web/core/widgets/app_widgets.dart';
import 'package:portfolio_web/features/about/domain/entities/about_interest.dart';

class AboutInterestsSection extends StatelessWidget {
  final List<AboutInterest> interests;

  const AboutInterestsSection({super.key, required this.interests});

  @override
  Widget build(BuildContext context) {
    if (interests.isEmpty) {
      return const SizedBox.shrink();
    }

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final tokens = theme.extension<AppThemeExtension>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          '// fora do código',
          style: (tokens?.monoXs ?? theme.textTheme.labelSmall)?.copyWith(
            color: tokens?.accentAmber ?? colorScheme.tertiary,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 640;

            if (!isWide) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var index = 0; index < interests.length; index++) ...[
                    if (index > 0) const SizedBox(height: AppSpacing.md),
                    _InterestCard(interest: interests[index]),
                  ],
                ],
              );
            }

            return IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var index = 0; index < interests.length; index++) ...[
                    if (index > 0) const SizedBox(width: AppSpacing.md),
                    Expanded(child: _InterestCard(interest: interests[index])),
                  ],
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}

class _InterestCard extends StatelessWidget {
  final AboutInterest interest;

  const _InterestCard({required this.interest});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final tokens = theme.extension<AppThemeExtension>();

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                _resolveIcon(interest.icon),
                size: 18,
                color: tokens?.accentAmber ?? colorScheme.tertiary,
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  interest.title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            interest.description,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  IconData _resolveIcon(AboutInterestIcon icon) {
    return switch (icon) {
      AboutInterestIcon.universe => Icons.dark_mode,
      AboutInterestIcon.music => Icons.music_note,
      AboutInterestIcon.writing => Icons.menu_book,
    };
  }
}
