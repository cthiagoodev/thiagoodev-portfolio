import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';
import 'package:portfolio_web/core/widgets/app_widgets.dart';
import 'package:portfolio_web/features/skills/domain/entities/skill.dart';
import 'package:url_launcher/url_launcher.dart';

class SkillsSection extends StatelessWidget {
  final String heading;
  final List<Skill> skills;
  final Future<void> Function(Uri uri)? onOpenUrl;

  const SkillsSection({
    super.key,
    this.heading = 'Habilidades',
    required this.skills,
    this.onOpenUrl,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppSectionHeader(
          label: '// ferramentas e ecossistema',
          heading: heading,
        ),
        const SizedBox(height: AppSpacing.lg),
        if (skills.isEmpty)
          Text(
            'Não há habilidades disponíveis no momento.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          )
        else
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tecnologias que fazem parte do meu dia a dia e dos meus estudos contínuos de engenharia:',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Wrap(
                  spacing: AppSpacing.xs,
                  runSpacing: AppSpacing.xs,
                  children: [
                    for (final skill in skills)
                      AppChip(
                        label: skill.label,
                        onTap: skill.url != null && skill.url!.trim().isNotEmpty
                            ? () => _handleOpenUrl(skill.url!)
                            : null,
                      ),
                  ],
                ),
              ],
            ),
          ),
      ],
    );
  }

  Future<void> _handleOpenUrl(String rawUrl) async {
    final uri = Uri.tryParse(rawUrl);
    if (uri == null) {
      return;
    }

    final opener = onOpenUrl ?? _launchExternalUrl;
    await opener(uri);
  }

  static Future<void> _launchExternalUrl(Uri uri) async {
    await launchUrl(uri, mode: LaunchMode.platformDefault);
  }
}
