import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:portfolio_web/core/widgets/app_skeleton.dart';
import 'package:portfolio_web/features/about/domain/entities/about.dart';
import 'package:portfolio_web/features/about/presentation/bloc/about_cubit.dart';
import 'package:portfolio_web/features/about/presentation/bloc/about_state.dart';
import 'package:portfolio_web/features/about/presentation/widgets/about_section.dart';
import 'package:portfolio_web/features/home/presentation/pages/home_page.dart';
import 'package:portfolio_web/features/home/presentation/widgets/home_footer.dart';
import 'package:portfolio_web/features/home/presentation/widgets/home_header.dart';
import 'package:portfolio_web/features/projects/domain/entities/project.dart';
import 'package:portfolio_web/features/projects/presentation/bloc/projects_cubit.dart';
import 'package:portfolio_web/features/projects/presentation/bloc/projects_state.dart';
import 'package:portfolio_web/features/social_contacts/domain/entities/social_contact.dart';
import 'package:portfolio_web/features/social_contacts/domain/entities/social_icon.dart';
import 'package:portfolio_web/features/social_contacts/presentation/bloc/social_contacts_cubit.dart';
import 'package:portfolio_web/features/social_contacts/presentation/bloc/social_contacts_state.dart';
import 'package:portfolio_web/features/talks_events/domain/entities/talk_event.dart';
import 'package:portfolio_web/features/talks_events/presentation/bloc/talks_events_cubit.dart';
import 'package:portfolio_web/features/talks_events/presentation/bloc/talks_events_state.dart';

class MockAboutCubit extends MockCubit<AboutState> implements AboutCubit {}

class MockSocialContactsCubit extends MockCubit<SocialContactsState>
    implements SocialContactsCubit {}

class MockProjectsCubit extends MockCubit<ProjectsState>
    implements ProjectsCubit {}

class MockTalksEventsCubit extends MockCubit<TalksEventsState>
    implements TalksEventsCubit {}

void main() {
  testWidgets(
    'HomeView renders HomeHeader, AboutHero without AboutSection, Projects, TalksEvents, and HomeFooter when loaded',
    (tester) async {
      final aboutCubit = MockAboutCubit();
      final socialContactsCubit = MockSocialContactsCubit();
      final projectsCubit = MockProjectsCubit();
      final talksEventsCubit = MockTalksEventsCubit();
      const about = About(
        uuid: '1',
        name: 'Thiago Sousa',
        description: 'Engenheiro de Software',
        text: 'Texto longo de sobre mim.',
      );
      const emailContact = SocialContact(
        uuid: '2',
        name: 'Email',
        url: 'mailto:contato@thiagoodev.com.br',
        icon: SocialIcon.email,
      );
      const project = Project(
        uuid: '3',
        name: 'Portfolio Web',
        startDate: '2026-01-01',
      );
      const talkEvent = TalkEvent(
        uuid: '4',
        title: 'DevFest Fortaleza 2026',
        startDate: '2026-08-10',
      );

      when(() => aboutCubit.state).thenReturn(const AboutLoaded(about));
      when(() => socialContactsCubit.state)
          .thenReturn(const SocialContactsLoaded([emailContact]));
      when(() => projectsCubit.state)
          .thenReturn(const ProjectsLoaded([project]));
      when(() => talksEventsCubit.state)
          .thenReturn(const TalksEventsLoaded([talkEvent]));

      await tester.pumpWidget(
        MultiBlocProvider(
          providers: [
            BlocProvider<AboutCubit>.value(value: aboutCubit),
            BlocProvider<SocialContactsCubit>.value(value: socialContactsCubit),
            BlocProvider<ProjectsCubit>.value(value: projectsCubit),
            BlocProvider<TalksEventsCubit>.value(value: talksEventsCubit),
          ],
          child: const MaterialApp(home: HomeView()),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(HomeHeader), findsOneWidget);
      expect(find.text('contato@thiagoodev.com.br'), findsOneWidget);
      expect(
        find.text('thiagoodev.com.br_', findRichText: true),
        findsOneWidget,
      );
      expect(find.byType(AboutSection), findsNothing);
      expect(find.text('Projetos em destaque'), findsOneWidget);
      expect(find.text('Palestras e eventos'), findsOneWidget);
      expect(find.byType(HomeFooter), findsOneWidget);
    },
  );

  testWidgets(
    'HomeView hides Projects and TalksEvents sections when data is empty',
    (tester) async {
      final aboutCubit = MockAboutCubit();
      final socialContactsCubit = MockSocialContactsCubit();
      final projectsCubit = MockProjectsCubit();
      final talksEventsCubit = MockTalksEventsCubit();

      when(() => aboutCubit.state).thenReturn(const AboutInitial());
      when(() => socialContactsCubit.state)
          .thenReturn(const SocialContactsLoaded([]));
      when(() => projectsCubit.state).thenReturn(const ProjectsLoaded([]));
      when(() => talksEventsCubit.state)
          .thenReturn(const TalksEventsLoaded([]));

      await tester.pumpWidget(
        MultiBlocProvider(
          providers: [
            BlocProvider<AboutCubit>.value(value: aboutCubit),
            BlocProvider<SocialContactsCubit>.value(value: socialContactsCubit),
            BlocProvider<ProjectsCubit>.value(value: projectsCubit),
            BlocProvider<TalksEventsCubit>.value(value: talksEventsCubit),
          ],
          child: const MaterialApp(home: HomeView()),
        ),
      );
      await tester.pump(const Duration(seconds: 1));

      expect(find.byType(HomeHeader), findsOneWidget);
      expect(find.text('Projetos em destaque'), findsNothing);
      expect(find.text('Palestras e eventos'), findsNothing);
      expect(find.byType(HomeFooter), findsOneWidget);
    },
  );

  testWidgets('HomeView renders AppSkeleton while sections are loading', (
    tester,
  ) async {
    final aboutCubit = MockAboutCubit();
    final socialContactsCubit = MockSocialContactsCubit();
    final projectsCubit = MockProjectsCubit();
    final talksEventsCubit = MockTalksEventsCubit();

    when(() => aboutCubit.state).thenReturn(const AboutLoading());
    when(() => socialContactsCubit.state)
        .thenReturn(const SocialContactsLoading());
    when(() => projectsCubit.state).thenReturn(const ProjectsLoading());
    when(() => talksEventsCubit.state).thenReturn(const TalksEventsLoading());

    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider<AboutCubit>.value(value: aboutCubit),
          BlocProvider<SocialContactsCubit>.value(value: socialContactsCubit),
          BlocProvider<ProjectsCubit>.value(value: projectsCubit),
          BlocProvider<TalksEventsCubit>.value(value: talksEventsCubit),
        ],
        child: const MaterialApp(home: HomeView()),
      ),
    );
    await tester.pump(const Duration(seconds: 1));

    final skeletons = tester
        .widgetList<AppSkeleton>(find.byType(AppSkeleton))
        .toList();
    expect(skeletons, hasLength(5));
    expect(skeletons.every((s) => s.enabled), isTrue);
    expect(skeletons.every((s) => s.ignoreContainers), isTrue);
  });
}
