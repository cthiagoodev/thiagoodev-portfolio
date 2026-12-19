import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';
import 'package:portfolio_web/core/widgets/app_card.dart';
import 'package:portfolio_web/core/widgets/app_chip.dart';
import 'package:portfolio_web/core/widgets/app_link.dart';
import 'package:portfolio_web/features/projects/domain/entities/project.dart';
import 'package:url_launcher/url_launcher.dart';

class ProjectCard extends StatelessWidget {
  final Project project;
  final bool isFeatured;
  final Future<void> Function(Uri uri)? onOpenUrl;

  const ProjectCard({
    super.key,
    required this.project,
    this.isFeatured = false,
    this.onOpenUrl,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final hasUrl = project.url != null && project.url!.isNotEmpty;
    final hasRepoUrl = project.repoUrl != null && project.repoUrl!.isNotEmpty;
    final hasFooter = project.skills.isNotEmpty || hasUrl || hasRepoUrl;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.xs,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    project.name,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: colorScheme.onSurface,
                    ),
                  ),
                  if (isFeatured)
                    const AppChip(label: 'Destaque', tone: AppChipTone.accent),
                ],
              ),
              if (project.description != null &&
                  project.description!.trim().isNotEmpty) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(
                  project.description!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ],
          ),
          if (hasFooter) ...[
            const SizedBox(height: AppSpacing.md),
            Container(
              padding: const EdgeInsets.only(top: AppSpacing.sm),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: colorScheme.outlineVariant.withValues(alpha: 0.6),
                  ),
                ),
              ),
              child: SizedBox(
                width: double.infinity,
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  runAlignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: AppSpacing.md,
                  runSpacing: AppSpacing.sm,
                  children: [
                    if (project.skills.isNotEmpty)
                      Wrap(
                        spacing: AppSpacing.xs,
                        runSpacing: AppSpacing.xs,
                        children: [
                          for (final skill in project.skills)
                            AppChip(label: skill),
                        ],
                      ),
                    if (hasUrl || hasRepoUrl)
                      Wrap(
                        spacing: AppSpacing.md,
                        runSpacing: AppSpacing.xs,
                        children: [
                          if (hasUrl)
                            AppLink(
                              label: 'Site / App',
                              showExternalArrow: true,
                              emphasized: true,
                              onTap: () => _handleOpenUrl(project.url!),
                            ),
                          if (hasRepoUrl)
                            AppLink(
                              label: 'Repositório',
                              showExternalArrow: true,
                              onTap: () => _handleOpenUrl(project.repoUrl!),
                            ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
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
