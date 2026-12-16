import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';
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
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          heading,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: colorScheme.onSurface,
          ),
        ).animate().fadeIn(duration: 280.ms),
        const SizedBox(height: 16),
        if (skills.isEmpty)
          Text(
            'Não há habilidades disponíveis no momento.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurface.withValues(alpha: 0.72),
            ),
          )
        else
          Center(
            child: Wrap(
              alignment: WrapAlignment.center,
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final skill in skills)
                  _SkillBadge(skill: skill, onOpenUrl: onOpenUrl),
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

    final badgeContent = Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colorScheme.outline),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _SkillLeadingIcon(skill: skill),
          const SizedBox(width: 8),
          Text(
            skill.label,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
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
        borderRadius: BorderRadius.circular(12),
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
        errorBuilder: (_, _, _) => Icon(
          _fallbackIcon(skill.label),
          size: 16,
          color: colorScheme.onSurface,
        ),
      );
    }

    return Icon(
      _fallbackIcon(skill.label),
      size: 16,
      color: colorScheme.onSurface,
    );
  }

  IconData _fallbackIcon(String label) {
    return switch (label.trim().toLowerCase()) {
      'flutter' || 'dart' => Icons.flutter_dash,
      'docker' || 'kubernetes' => Icons.layers_outlined,
      'postgresql' || 'firebase' => Icons.storage_outlined,
      'aws' || 'gcp' => Icons.cloud_outlined,
      'linux' => Icons.terminal,
      _ => Icons.code,
    };
  }
}
