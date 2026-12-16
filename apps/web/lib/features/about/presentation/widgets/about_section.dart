import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';

class AboutSection extends StatelessWidget {
  final String heading;
  final String summary;

  const AboutSection({super.key, required this.heading, required this.summary});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          heading,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: colorScheme.onSurface,
          ),
        ).animate().fadeIn(duration: 300.ms, delay: 100.ms),
        const SizedBox(height: 16),
        Text(
          summary,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: colorScheme.onSurface.withValues(alpha: 0.72),
            height: 1.65,
          ),
        ).animate().fadeIn(duration: 300.ms, delay: 160.ms),
      ],
    );
  }
}
