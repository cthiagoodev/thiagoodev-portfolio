import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:portfolio_web/core/theme/app_theme.dart';
import 'package:portfolio_web/features/about/domain/entities/about.dart';
import 'package:portfolio_web/features/about/domain/entities/about_interest.dart';
import 'package:portfolio_web/features/about/presentation/bloc/about_cubit.dart';
import 'package:portfolio_web/features/about/presentation/bloc/about_state.dart';
import 'package:portfolio_web/features/about/presentation/pages/about_page.dart';
import 'package:portfolio_web/features/social_contacts/presentation/bloc/social_contacts_cubit.dart';
import 'package:portfolio_web/features/social_contacts/presentation/bloc/social_contacts_state.dart';

class MockAboutCubit extends MockCubit<AboutState> implements AboutCubit {}

class MockSocialContactsCubit extends MockCubit<SocialContactsState>
    implements SocialContactsCubit {}

void main() {
  testWidgets(
    'AboutView renders intro header, story paragraphs, interests, and career cross-link',
    (tester) async {
      final aboutCubit = MockAboutCubit();
      final socialContactsCubit = MockSocialContactsCubit();
      const about = About(
        uuid: '1',
        name: 'Thiago Sousa',
        description: 'Curioso por tecnologia, pelo universo e por viver bem.',
        text: 'Primeiro parágrafo.\n\nSegundo parágrafo.',
        interests: [
          AboutInterest(
            title: 'Universo',
            description: 'Astronomia e ciência.',
            icon: AboutInterestIcon.universe,
          ),
          AboutInterest(
            title: 'Som & Rotina',
            description: 'Violão e playlists lo-fi.',
            icon: AboutInterestIcon.music,
          ),
          AboutInterest(
            title: 'Escrita & Notas',
            description: 'Anotações técnicas.',
            icon: AboutInterestIcon.writing,
          ),
        ],
      );

      when(() => aboutCubit.state).thenReturn(const AboutLoaded(about));
      when(() => socialContactsCubit.state)
          .thenReturn(const SocialContactsLoaded([]));

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.dark,
          home: MultiBlocProvider(
            providers: [
              BlocProvider<AboutCubit>.value(value: aboutCubit),
              BlocProvider<SocialContactsCubit>.value(
                value: socialContactsCubit,
              ),
            ],
            child: const AboutView(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('// sobre mim'), findsOneWidget);
      expect(find.text('Thiago Sousa'), findsOneWidget);
      expect(
        find.text('Curioso por tecnologia, pelo universo e por viver bem.'),
        findsOneWidget,
      );
      expect(find.text('Primeiro parágrafo.'), findsOneWidget);
      expect(find.text('Segundo parágrafo.'), findsOneWidget);
      expect(find.text('// fora do código'), findsOneWidget);
      expect(find.text('Universo'), findsOneWidget);
      expect(find.text('Som & Rotina'), findsOneWidget);
      expect(find.text('Escrita & Notas'), findsOneWidget);
      expect(find.text('Procurando o lado profissional?'), findsOneWidget);
      expect(find.text('Minha carreira →'), findsOneWidget);
      expect(find.text('@thiagoodev · late evenings'), findsNothing);
    },
  );

  testWidgets(
    'AboutView renders portrait frame when profileImage is provided',
    (tester) async {
      final aboutCubit = MockAboutCubit();
      final socialContactsCubit = MockSocialContactsCubit();
      const about = About(
        uuid: '1',
        name: 'Thiago Sousa',
        description: 'Engenheiro de Software',
        profileImage: 'https://example.com/profile.jpg',
      );

      when(() => aboutCubit.state).thenReturn(const AboutLoaded(about));
      when(() => socialContactsCubit.state)
          .thenReturn(const SocialContactsLoaded([]));

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.dark,
          home: MultiBlocProvider(
            providers: [
              BlocProvider<AboutCubit>.value(value: aboutCubit),
              BlocProvider<SocialContactsCubit>.value(
                value: socialContactsCubit,
              ),
            ],
            child: const AboutView(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('@thiagoodev · late evenings'), findsOneWidget);
    },
  );
}
