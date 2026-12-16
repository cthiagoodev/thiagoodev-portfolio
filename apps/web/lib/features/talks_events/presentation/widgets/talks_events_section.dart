import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/features/talks_events/domain/entities/talk_event.dart';
import 'package:url_launcher/url_launcher.dart';

class TalksEventsSection extends StatelessWidget {
  static const List<String> _months = [
    'jan.',
    'fev.',
    'mar.',
    'abr.',
    'mai.',
    'jun.',
    'jul.',
    'ago.',
    'set.',
    'out.',
    'nov.',
    'dez.',
  ];

  final String label;
  final String heading;
  final String text;
  final List<TalkEvent> items;
  final Future<void> Function(Uri uri)? onOpenUrl;

  const TalksEventsSection({
    super.key,
    this.label = 'Palestras & Eventos',
    this.heading = 'Palestras e Eventos',
    this.text = '',
    required this.items,
    this.onOpenUrl,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final resolvedText = text.replaceAll('{count}', items.length.toString());

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(child: Divider(color: colorScheme.outline)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: colorScheme.primary,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  label,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: colorScheme.onPrimary,
                  ),
                ),
              ),
            ),
            Expanded(child: Divider(color: colorScheme.outline)),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          heading,
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: colorScheme.onSurface,
          ),
        ),
        if (resolvedText.trim().isNotEmpty) ...[
          const SizedBox(height: 12),
          Text(
            resolvedText,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: colorScheme.onSurface.withValues(alpha: 0.72),
            ),
          ),
        ],
        const SizedBox(height: 28),
        if (items.isEmpty)
          Text(
            'Não há palestras ou eventos disponíveis no momento.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurface.withValues(alpha: 0.72),
            ),
          )
        else
          Column(
            children: [
              for (var index = 0; index < items.length; index++)
                _TimelineRow(
                  item: items[index],
                  period: _formatPeriod(
                    items[index].startDate,
                    items[index].endDate,
                  ),
                  isLast: index == items.length - 1,
                  onOpenUrl: onOpenUrl,
                ),
            ],
          ),
      ],
    );
  }

  String _formatPeriod(String startDate, String? endDate) {
    if (endDate == null) {
      return _formatDate(startDate);
    }
    return '${_formatDate(startDate)} – ${_formatDate(endDate)}';
  }

  String _formatDate(String isoDate) {
    final parsed = DateTime.tryParse(isoDate);
    if (parsed == null) {
      return isoDate;
    }
    final day = parsed.day.toString().padLeft(2, '0');
    return '$day de ${_months[parsed.month - 1]} de ${parsed.year}';
  }
}

class _TimelineRow extends StatelessWidget {
  final TalkEvent item;
  final String period;
  final bool isLast;
  final Future<void> Function(Uri uri)? onOpenUrl;

  const _TimelineRow({
    required this.item,
    required this.period,
    required this.isLast,
    this.onOpenUrl,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 40,
            child: Column(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: colorScheme.surface,
                    border: Border.all(color: colorScheme.outline),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: item.imageUrl != null && item.imageUrl!.isNotEmpty
                      ? Image.network(
                          item.imageUrl!,
                          fit: BoxFit.contain,
                          errorBuilder: (_, _, _) => Icon(
                            Icons.mic_none,
                            size: 18,
                            color: colorScheme.onSurface,
                          ),
                        )
                      : Icon(
                          Icons.mic_none,
                          size: 18,
                          color: colorScheme.onSurface,
                        ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(width: 1, color: colorScheme.outline),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 24),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    period,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurface.withValues(alpha: 0.65),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    item.title,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  if (item.location != null &&
                      item.location!.trim().isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      item.location!,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurface.withValues(alpha: 0.72),
                      ),
                    ),
                  ],
                  if (item.description != null &&
                      item.description!.trim().isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      item.description!,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurface.withValues(alpha: 0.72),
                        height: 1.55,
                      ),
                    ),
                  ],
                  if (item.links.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final link in item.links)
                          Semantics(
                            link: true,
                            label: link.label,
                            child: ActionChip(
                              avatar: Icon(
                                Icons.north_east,
                                size: 14,
                                color: colorScheme.onPrimary,
                              ),
                              label: Text(
                                link.label,
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: colorScheme.onPrimary,
                                ),
                              ),
                              backgroundColor: colorScheme.primary,
                              side: BorderSide.none,
                              onPressed: () => _handleOpenUrl(link.url),
                            ),
                          ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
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
