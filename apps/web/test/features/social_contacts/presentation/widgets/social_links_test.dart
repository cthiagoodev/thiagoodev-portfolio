import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/features/social_contacts/domain/entities/social_contact.dart';
import 'package:portfolio_web/features/social_contacts/domain/entities/social_icon.dart';
import 'package:portfolio_web/features/social_contacts/presentation/widgets/social_links.dart';

void main() {
  testWidgets('SocialLinks renders navbar contacts and opens tapped url', (
    tester,
  ) async {
    final openedUris = <Uri>[];
    const contacts = [
      SocialContact(
        uuid: '1',
        name: 'GitHub',
        url: 'https://github.com/thiagoodev',
        icon: SocialIcon.github,
      ),
      SocialContact(
        uuid: '2',
        name: 'Hidden',
        url: 'https://hidden.example.com',
        icon: SocialIcon.x,
        navbar: false,
      ),
    ];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SocialLinks(
            contacts: contacts,
            onOpenUrl: (uri) async => openedUris.add(uri),
          ),
        ),
      ),
    );
    await tester.tap(find.byType(IconButton));
    await tester.pump();

    expect(find.byType(IconButton), findsOneWidget);
    expect(openedUris, [Uri.parse('https://github.com/thiagoodev')]);
  });
}
