import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:portfolio_web/features/home/presentation/widgets/home_footer.dart';
import 'package:portfolio_web/features/social_contacts/domain/entities/social_contact.dart';
import 'package:portfolio_web/features/social_contacts/domain/entities/social_icon.dart';
import 'package:portfolio_web/features/social_contacts/presentation/bloc/social_contacts_cubit.dart';
import 'package:portfolio_web/features/social_contacts/presentation/bloc/social_contacts_state.dart';

class MockSocialContactsCubit extends MockCubit<SocialContactsState>
    implements SocialContactsCubit {}

void main() {
  testWidgets(
    'HomeFooter renders copyright, non-email contacts, playlist link, and opens urls',
    (tester) async {
      final cubit = MockSocialContactsCubit();
      final openedUris = <Uri>[];
      const contacts = [
        SocialContact(
          uuid: '1',
          name: 'GitHub',
          url: 'https://github.com/cthiagoodev',
          icon: SocialIcon.github,
        ),
        SocialContact(
          uuid: '2',
          name: 'LinkedIn',
          url: 'https://linkedin.com/in/thiagoodev',
          icon: SocialIcon.linkedin,
        ),
        SocialContact(
          uuid: '3',
          name: 'Email',
          url: 'mailto:contato@thiagoodev.com.br',
          icon: SocialIcon.email,
        ),
      ];

      when(() => cubit.state).thenReturn(const SocialContactsLoaded(contacts));

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: BlocProvider<SocialContactsCubit>.value(
              value: cubit,
              child: HomeFooter(onOpenUrl: (uri) async => openedUris.add(uri)),
            ),
          ),
        ),
      );
      await tester.tap(find.text('GitHub'));
      await tester.tap(find.text('late evenings'));
      await tester.pump();

      expect(
        find.text('© ${DateTime.now().year} Thiago Sousa'),
        findsOneWidget,
      );
      expect(find.text('GitHub'), findsOneWidget);
      expect(find.text('LinkedIn'), findsOneWidget);
      expect(find.text('late evenings'), findsOneWidget);
      expect(find.text('Email'), findsNothing);
      expect(openedUris, [
        Uri.parse('https://github.com/cthiagoodev'),
        Uri.parse('https://www.youtube.com/watch?v=jfKfPfyJRdk'),
      ]);
    },
  );
}
