import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';
import 'package:portfolio_web/core/widgets/app_widgets.dart';
import 'package:portfolio_web/features/talks_events/domain/entities/talk_event.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:url_launcher/url_launcher.dart';

class TalkEventCard extends StatelessWidget {
  final TalkEvent item;
  final String period;
  final Future<void> Function(Uri uri)? onOpenUrl;

  const TalkEventCard({
    super.key,
    required this.item,
    required this.period,
    this.onOpenUrl,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final tokens = theme.extension<AppThemeExtension>();
    final hasImage = item.imageUrl != null && item.imageUrl!.trim().isNotEmpty;
    final hasLocation =
        item.location != null && item.location!.trim().isNotEmpty;
    final hasDescription =
        item.description != null && item.description!.trim().isNotEmpty;

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.xs,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              period,
              style: (tokens?.monoXs ?? theme.textTheme.labelSmall)?.copyWith(
                color: tokens?.onSurfaceMuted ?? colorScheme.onSurfaceVariant,
              ),
            ),
            if (hasLocation) AppChip(label: item.location!),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          item.title,
          style: theme.textTheme.titleMedium?.copyWith(
            color: colorScheme.onSurface,
          ),
        ),
        if (hasDescription) ...[
          const SizedBox(height: AppSpacing.xs),
          Text(
            item.description!,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );

    final links = item.links.isEmpty
        ? null
        : Wrap(
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.xs,
            children: [
              for (final link in item.links)
                AppLink(
                  label: link.label,
                  showExternalArrow: true,
                  emphasized: true,
                  onTap: () => _handleOpenUrl(link.url),
                ),
            ],
          );

    return AppCard(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 600;

          if (isWide) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (hasImage) ...[
                  _EventThumbnail(
                    imageUrl: item.imageUrl!,
                    width: 112,
                    height: 80,
                  ),
                  const SizedBox(width: AppSpacing.md),
                ],
                Expanded(child: content),
                if (links != null) ...[
                  const SizedBox(width: AppSpacing.md),
                  links,
                ],
              ],
            );
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (hasImage) ...[
                _EventThumbnail(
                  imageUrl: item.imageUrl!,
                  width: double.infinity,
                  height: 96,
                ),
                const SizedBox(height: AppSpacing.md),
              ],
              content,
              if (links != null) ...[
                const SizedBox(height: AppSpacing.sm),
                links,
              ],
            ],
          );
        },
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

class _EventThumbnail extends StatelessWidget {
  final String imageUrl;
  final double width;
  final double height;

  const _EventThumbnail({
    required this.imageUrl,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.sm),
        child: Skeleton.replace(
          width: width,
          height: height,
          child: Image.network(
            imageUrl,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => const SizedBox.shrink(),
          ),
        ),
      ),
    );
  }
}
