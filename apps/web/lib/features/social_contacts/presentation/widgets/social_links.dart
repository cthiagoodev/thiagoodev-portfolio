import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/features/social_contacts/domain/entities/social_contact.dart';
import 'package:portfolio_web/features/social_contacts/domain/entities/social_icon.dart';
import 'package:url_launcher/url_launcher.dart';

class SocialLinks extends StatelessWidget {
  final List<SocialContact> contacts;
  final Future<void> Function(Uri uri)? onOpenUrl;

  const SocialLinks({super.key, required this.contacts, this.onOpenUrl});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final visibleContacts = contacts
        .where((contact) => contact.navbar)
        .toList();

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final contact in visibleContacts)
          Tooltip(
            message: contact.name,
            child: Semantics(
              button: true,
              label: contact.name,
              child: IconButton(
                onPressed: () => _handleTap(contact.url),
                icon: Icon(_iconDataFor(contact.icon)),
                style: IconButton.styleFrom(
                  backgroundColor: colorScheme.surface,
                  foregroundColor: colorScheme.onSurface,
                  side: BorderSide(color: colorScheme.outline),
                ),
              ),
            ),
          ),
      ],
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

  IconData _iconDataFor(SocialIcon icon) {
    return switch (icon) {
      SocialIcon.github => Icons.code,
      SocialIcon.linkedin => Icons.work_outline,
      SocialIcon.x => Icons.alternate_email,
      SocialIcon.youtube => Icons.play_circle_outline,
      SocialIcon.email => Icons.mail_outline,
    };
  }
}
