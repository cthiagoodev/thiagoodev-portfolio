import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';
import 'package:portfolio_web/core/widgets/app_card.dart';
import 'package:portfolio_web/core/widgets/app_section_header.dart';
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
                      _SkillBadge(skill: skill, onOpenUrl: onOpenUrl),
                  ],
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _SkillBadge extends StatelessWidget {
  final Skill skill;
  final Future<void> Function(Uri uri)? onOpenUrl;

  const _SkillBadge({required this.skill, this.onOpenUrl});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final tokens = theme.extension<AppThemeExtension>();

    final badgeContent = Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _SkillLeadingIcon(skill: skill),
          const SizedBox(width: AppSpacing.sm),
          Text(
            skill.label,
            style: (tokens?.monoXs ?? theme.textTheme.labelSmall)?.copyWith(
              color: colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );

    final url = skill.url;
    if (url == null || url.trim().isEmpty) {
      return badgeContent;
    }

    return Semantics(
      link: true,
      label: skill.label,
      child: InkWell(
        onTap: () => _handleTap(url),
        borderRadius: BorderRadius.circular(AppRadius.sm),
        child: badgeContent,
      ),
    );
  }

  Future<void> _handleTap(String rawUrl) async {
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

class _SkillLeadingIcon extends StatelessWidget {
  static const Map<String, String> _assetByLabel = {
    'flutter': 'assets/icons/technologies/flutter.svg',
    'dart': 'assets/icons/technologies/dart.svg',
    'go': 'assets/icons/technologies/go.svg',
    'kotlin': 'assets/icons/technologies/kotlin.svg',
    'postgresql': 'assets/icons/technologies/postgresql.svg',
    'docker': 'assets/icons/technologies/docker.svg',
    'kubernetes': 'assets/icons/technologies/kubernetes.svg',
    'linux': 'assets/icons/technologies/linux.svg',
    'aws': 'assets/icons/technologies/aws.svg',
    'gcp': 'assets/icons/technologies/gcp.svg',
    'firebase': 'assets/icons/technologies/firebase.svg',
    'rust': 'assets/icons/technologies/rust.svg',
  };

  final Skill skill;

  const _SkillLeadingIcon({required this.skill});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final imagePath = skill.imagePath;

    if (imagePath != null && imagePath.isNotEmpty) {
      return Image.network(
        imagePath,
        width: 16,
        height: 16,
        fit: BoxFit.contain,
        errorBuilder: (_, _, _) => _buildLocalIcon(colorScheme),
      );
    }

    return _buildLocalIcon(colorScheme);
  }

  Widget _buildLocalIcon(ColorScheme colorScheme) {
    final assetPath = _assetByLabel[skill.label.trim().toLowerCase()];
    if (assetPath != null) {
      return SvgPicture.asset(
        assetPath,
        width: 16,
        height: 16,
        fit: BoxFit.contain,
      );
    }

    return Icon(Icons.code, size: 16, color: colorScheme.onSurface);
  }
}
