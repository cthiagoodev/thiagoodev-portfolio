import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/features/about/domain/entities/about.dart';

class AboutHero extends StatelessWidget {
  final About about;

  const AboutHero({super.key, required this.about});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isCompact = constraints.maxWidth < 600;
        final avatarSize = isCompact ? 96.0 : 128.0;

        final textBlock = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Olá, eu sou ${about.firstName}',
              style: theme.textTheme.displaySmall?.copyWith(
                fontWeight: FontWeight.w600,
                letterSpacing: -0.5,
                color: colorScheme.onSurface,
              ),
            ),
            if (about.description != null &&
                about.description!.trim().isNotEmpty) ...[
              const SizedBox(height: 8),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 600),
                child: Text(
                  about.description!,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: colorScheme.onSurface.withValues(alpha: 0.72),
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ],
        ).animate().fadeIn(duration: 300.ms).slideY(begin: 0.08, end: 0);

        final avatar = Semantics(
          label: about.name,
          child: Container(
            width: avatarSize,
            height: avatarSize,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colorScheme.secondary,
              border: Border.all(color: colorScheme.outline, width: 1.5),
            ),
            alignment: Alignment.center,
            child: Text(
              about.initials,
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: colorScheme.onSecondary,
              ),
            ),
          ),
        ).animate().fadeIn(duration: 300.ms);

        if (isCompact) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [avatar, const SizedBox(height: 24), textBlock],
          );
        }

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(child: textBlock),
            const SizedBox(width: 24),
            avatar,
          ],
        );
      },
    );
  }
}
