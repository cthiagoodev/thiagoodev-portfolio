import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';
import 'package:portfolio_web/features/about/domain/entities/about.dart';

class AboutHero extends StatelessWidget {
  final About about;
  final VoidCallback? onAboutTap;
  final VoidCallback? onCareerTap;

  const AboutHero({
    super.key,
    required this.about,
    this.onAboutTap,
    this.onCareerTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final tokens = theme.extension<AppThemeExtension>();

    return LayoutBuilder(
      builder: (context, constraints) {
        final isCompact = constraints.maxWidth < 600;
        final avatarSize = isCompact ? 128.0 : 144.0;
        final baseTitleStyle =
            (isCompact
                ? theme.textTheme.headlineMedium
                : theme.textTheme.displaySmall) ??
            const TextStyle(fontSize: 30, fontWeight: FontWeight.w600);
        final monoFontFamily = tokens?.monoSm.fontFamily;
        final titleStyle = baseTitleStyle.copyWith(
          fontFamily: monoFontFamily,
          letterSpacing: -0.3,
        );

        final textBlock = ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 512),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: TextSpan(
                  style: titleStyle,
                  children: [
                    TextSpan(
                      text: 'thiagoodev',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: colorScheme.onSurface,
                      ),
                    ),
                    TextSpan(
                      text: '.com.br',
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    TextSpan(
                      text: '_',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: tokens?.accentAmber ?? colorScheme.tertiary,
                      ),
                    ),
                  ],
                ),
              ),
              if (about.description != null &&
                  about.description!.trim().isNotEmpty) ...[
                const SizedBox(height: AppSpacing.md),
                Text(
                  about.description!,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.lg),
              Wrap(
                spacing: AppSpacing.md,
                runSpacing: AppSpacing.sm,
                children: [
                  _HeroPrimaryButton(
                    label: 'Me conheça melhor',
                    onPressed: onAboutTap,
                  ),
                  _HeroSecondaryButton(
                    label: 'Minha carreira',
                    onPressed: onCareerTap,
                  ),
                ],
              ),
            ],
          ),
        ).animate().fadeIn(duration: 300.ms);

        final avatar = Semantics(
          label: about.name,
          child: Container(
            padding: const EdgeInsets.all(AppSpacing.sm),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainer,
              borderRadius: BorderRadius.circular(AppRadius.sm),
              border: Border.all(color: colorScheme.outlineVariant),
            ),
            child: Container(
              width: avatarSize,
              height: avatarSize,
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              alignment: Alignment.center,
              child: Text(
                about.initials,
                style: theme.textTheme.headlineMedium?.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
            ),
          ),
        ).animate().fadeIn(duration: 300.ms);

        if (isCompact) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              avatar,
              const SizedBox(height: AppSpacing.xl),
              textBlock,
            ],
          );
        }

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(child: textBlock),
            const SizedBox(width: AppSpacing.xl),
            avatar,
          ],
        );
      },
    );
  }
}

class _HeroPrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;

  const _HeroPrimaryButton({required this.label, this.onPressed});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.sm + 4,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
        textStyle: theme.textTheme.labelLarge,
      ),
      child: Text(label),
    );
  }
}

class _HeroSecondaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;

  const _HeroSecondaryButton({required this.label, this.onPressed});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        side: BorderSide(color: colorScheme.outlineVariant),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.sm + 4,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
        textStyle: theme.textTheme.labelLarge,
      ),
      child: Text(label),
    );
  }
}
