import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:portfolio_web/core/theme/theme_cubit.dart';
import 'package:portfolio_web/features/about/domain/entities/about.dart';
import 'package:portfolio_web/features/about/presentation/bloc/about_cubit.dart';
import 'package:portfolio_web/features/about/presentation/bloc/about_state.dart';
import 'package:portfolio_web/features/education/presentation/bloc/education_cubit.dart';
import 'package:portfolio_web/features/education/presentation/bloc/education_state.dart';
import 'package:portfolio_web/features/home/presentation/pages/home_page.dart';
import 'package:portfolio_web/features/navigation/presentation/widgets/floating_dock.dart';
import 'package:portfolio_web/features/projects/presentation/bloc/projects_cubit.dart';
import 'package:portfolio_web/features/projects/presentation/bloc/projects_state.dart';
import 'package:portfolio_web/features/skills/presentation/bloc/skills_cubit.dart';
import 'package:portfolio_web/features/skills/presentation/bloc/skills_state.dart';
import 'package:portfolio_web/features/social_contacts/presentation/bloc/social_contacts_cubit.dart';
import 'package:portfolio_web/features/social_contacts/presentation/bloc/social_contacts_state.dart';
import 'package:portfolio_web/features/talks_events/presentation/bloc/talks_events_cubit.dart';
import 'package:portfolio_web/features/talks_events/presentation/bloc/talks_events_state.dart';
import 'package:portfolio_web/features/work_experience/presentation/bloc/work_experience_cubit.dart';
import 'package:portfolio_web/features/work_experience/presentation/bloc/work_experience_state.dart';

class MockAboutCubit extends MockCubit<AboutState> implements AboutCubit {}

class MockSocialContactsCubit extends MockCubit<SocialContactsState>
    implements SocialContactsCubit {}

class MockWorkExperienceCubit extends MockCubit<WorkExperienceState>
    implements WorkExperienceCubit {}

class MockEducationCubit extends MockCubit<EducationState>
    implements EducationCubit {}

class MockSkillsCubit extends MockCubit<SkillsState> implements SkillsCubit {}

class MockProjectsCubit extends MockCubit<ProjectsState>
    implements ProjectsCubit {}

class MockTalksEventsCubit extends MockCubit<TalksEventsState>
    implements TalksEventsCubit {}

void main() {
  testWidgets('HomeView renders all portfolio sections and FloatingDock', (
    tester,
  ) async {
    final aboutCubit = MockAboutCubit();
    final socialContactsCubit = MockSocialContactsCubit();
    final workExperienceCubit = MockWorkExperienceCubit();
    final educationCubit = MockEducationCubit();
    final skillsCubit = MockSkillsCubit();
    final projectsCubit = MockProjectsCubit();
    final talksEventsCubit = MockTalksEventsCubit();
    const about = About(
      uuid: '1',
      name: 'Thiago Sousa',
      description: 'Engenheiro de Software',
      text: 'Construindo sistemas escaláveis.',
    );

    when(() => aboutCubit.state).thenReturn(const AboutLoaded(about));
    when(() => socialContactsCubit.state)
        .thenReturn(const SocialContactsLoaded([]));
    when(() => workExperienceCubit.state)
        .thenReturn(const WorkExperienceLoaded([]));
    when(() => educationCubit.state).thenReturn(const EducationLoaded([]));
    when(() => skillsCubit.state).thenReturn(const SkillsLoaded([]));
    when(() => projectsCubit.state).thenReturn(const ProjectsLoaded([]));
    when(() => talksEventsCubit.state).thenReturn(const TalksEventsLoaded([]));

    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider<ThemeCubit>(create: (_) => ThemeCubit()),
          BlocProvider<AboutCubit>.value(value: aboutCubit),
          BlocProvider<SocialContactsCubit>.value(value: socialContactsCubit),
          BlocProvider<WorkExperienceCubit>.value(value: workExperienceCubit),
          BlocProvider<EducationCubit>.value(value: educationCubit),
          BlocProvider<SkillsCubit>.value(value: skillsCubit),
          BlocProvider<ProjectsCubit>.value(value: projectsCubit),
          BlocProvider<TalksEventsCubit>.value(value: talksEventsCubit),
        ],
        child: const MaterialApp(home: HomeView()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Olá, eu sou Thiago'), findsOneWidget);
    expect(find.text('Sobre'), findsOneWidget);
    expect(find.text('Experiência Profissional'), findsOneWidget);
    expect(find.text('Formação'), findsOneWidget);
    expect(find.text('Habilidades'), findsOneWidget);
    expect(find.text('Projetos em destaque'), findsOneWidget);
    expect(find.text('Palestras e Eventos'), findsWidgets);
    expect(find.byType(FloatingDock), findsOneWidget);
  });
}
