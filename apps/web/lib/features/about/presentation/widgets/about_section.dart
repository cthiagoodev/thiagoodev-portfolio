import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';

class AboutSection extends StatelessWidget {
  final String? heading;
  final String summary;

  const AboutSection({super.key, this.heading, required this.summary});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final paragraphs = summary
        .split(RegExp(r'\n\s*\n'))
        .map((paragraph) => paragraph.trim())
        .where((paragraph) => paragraph.isNotEmpty)
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (heading != null && heading!.trim().isNotEmpty) ...[
          Text(
            heading!,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: colorScheme.onSurface,
            ),
          ).animate().fadeIn(duration: 300.ms, delay: 100.ms),
          const SizedBox(height: AppSpacing.md),
        ],
        for (var index = 0; index < paragraphs.length; index++) ...[
          if (index > 0) const SizedBox(height: AppSpacing.lg),
          Text(
            paragraphs[index],
            style: theme.textTheme.bodyLarge?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ).animate().fadeIn(duration: 300.ms, delay: 160.ms),
        ],
      ],
    );
  }
}
