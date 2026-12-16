import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/theme_cubit.dart';
import 'package:portfolio_web/features/navigation/presentation/widgets/floating_dock.dart';
import 'package:portfolio_web/features/social_contacts/domain/entities/social_contact.dart';
import 'package:portfolio_web/features/social_contacts/domain/entities/social_icon.dart';

void main() {
  group('FloatingDock', () {
    testWidgets('triggers home tap, renders social links, and toggles theme', (
      tester,
    ) async {
      var homeTapped = false;
      final themeCubit = ThemeCubit();
      const contacts = [
        SocialContact(
          uuid: '1',
          name: 'GitHub',
          url: 'https://github.com/thiagoodev',
          icon: SocialIcon.github,
        ),
      ];

      await tester.pumpWidget(
        BlocProvider<ThemeCubit>.value(
          value: themeCubit,
          child: MaterialApp(
            home: Scaffold(
              body: FloatingDock(
                socialContacts: contacts,
                onHomeTap: () => homeTapped = true,
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.byIcon(Icons.home_outlined));
      await tester.tap(find.byIcon(Icons.dark_mode_outlined));
      await tester.pump();

      expect(homeTapped, isTrue);
      expect(find.byIcon(Icons.code), findsOneWidget);
      expect(themeCubit.state, ThemeMode.dark);
      expect(find.byIcon(Icons.light_mode_outlined), findsOneWidget);
    });
  });
}
