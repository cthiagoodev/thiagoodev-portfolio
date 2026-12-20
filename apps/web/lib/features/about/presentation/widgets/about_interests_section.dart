import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';
import 'package:portfolio_web/core/widgets/app_widgets.dart';

class AboutInterestsSection extends StatelessWidget {
  const AboutInterestsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final tokens = theme.extension<AppThemeExtension>();

    const cards = [
      _InterestCard(
        icon: Icons.dark_mode,
        title: 'Universo',
        description: 'Acompanhando astronomia, espaço e como as coisas funcionam em grande escala.',
      ),
      _InterestCard(
        icon: Icons.music_note,
        title: 'Som & Rotina',
        description: 'Violão, vida saudável e playlists lo-fi no fim do dia.',
      ),
      _InterestCard(
        icon: Icons.menu_book,
        title: 'Escrita & Notas',
        description: 'Documentando aprendizados e reflexões sem pressa.',
      ),
    ];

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
                  for (var index = 0; index < cards.length; index++) ...[
                    if (index > 0) const SizedBox(height: AppSpacing.md),
                    cards[index],
                  ],
                ],
              );
            }

            return IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var index = 0; index < cards.length; index++) ...[
                    if (index > 0) const SizedBox(width: AppSpacing.md),
                    Expanded(child: cards[index]),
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
  final IconData icon;
  final String title;
  final String description;

  const _InterestCard({
    required this.icon,
    required this.title,
    required this.description,
  });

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
                icon,
                size: 18,
                color: tokens?.accentAmber ?? colorScheme.tertiary,
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            description,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
