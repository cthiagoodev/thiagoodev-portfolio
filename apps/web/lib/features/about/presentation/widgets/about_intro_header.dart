import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';
import 'package:portfolio_web/core/widgets/app_widgets.dart';
import 'package:portfolio_web/features/about/domain/entities/about.dart';

class AboutIntroHeader extends StatelessWidget {
  final About about;

  const AboutIntroHeader({super.key, required this.about});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final tokens = theme.extension<AppThemeExtension>();
    final hasDescription =
        about.description != null && about.description!.trim().isNotEmpty;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 640;
        final textBlock = ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 448),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '// sobre mim',
                style: (tokens?.monoXs ?? theme.textTheme.labelSmall)?.copyWith(
                  color: tokens?.accentAmber ?? colorScheme.tertiary,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                about.name,
                style:
                    (isWide
                            ? theme.textTheme.displaySmall
                            : theme.textTheme.headlineMedium)
                        ?.copyWith(color: colorScheme.onSurface),
              ),
              if (hasDescription) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(
                  about.description!,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ],
          ),
        );

        final frame = _PortraitFrame(initials: about.initials);

        if (isWide) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(child: textBlock),
              const SizedBox(width: AppSpacing.xl),
              frame,
            ],
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            textBlock,
            const SizedBox(height: AppSpacing.xl),
            frame,
          ],
        );
      },
    );
  }
}

class _PortraitFrame extends StatelessWidget {
  final String initials;

  const _PortraitFrame({required this.initials});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final tokens = theme.extension<AppThemeExtension>();

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 208,
            height: 208,
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(AppRadius.sm),
            ),
            alignment: Alignment.center,
            child: Text(
              initials,
              style: theme.textTheme.displaySmall?.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.xs,
              0,
              AppSpacing.xs,
              AppSpacing.xs,
            ),
            child: Text(
              '@thiagoodev · late evenings',
              style: (tokens?.monoXs ?? theme.textTheme.labelSmall)?.copyWith(
                color: tokens?.onSurfaceMuted ?? colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
