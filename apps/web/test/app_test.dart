import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:portfolio_web/app.dart';
import 'package:portfolio_web/core/di/injection.dart';
import 'package:portfolio_web/features/about/domain/usecases/get_about_use_case.dart';
import 'package:portfolio_web/features/education/domain/usecases/get_educations_use_case.dart';
import 'package:portfolio_web/features/navigation/presentation/widgets/floating_dock.dart';
import 'package:portfolio_web/features/projects/domain/usecases/get_projects_use_case.dart';
import 'package:portfolio_web/features/skills/domain/usecases/get_skills_use_case.dart';
import 'package:portfolio_web/features/social_contacts/domain/usecases/get_social_contacts_use_case.dart';
import 'package:portfolio_web/features/talks_events/domain/usecases/get_talk_events_use_case.dart';
import 'package:portfolio_web/features/work_experience/domain/usecases/get_work_experiences_use_case.dart';

class MockGetAboutUseCase extends Mock implements GetAboutUseCase {}

class MockGetSocialContactsUseCase extends Mock
    implements GetSocialContactsUseCase {}

class MockGetWorkExperiencesUseCase extends Mock
    implements GetWorkExperiencesUseCase {}

class MockGetEducationsUseCase extends Mock implements GetEducationsUseCase {}

class MockGetSkillsUseCase extends Mock implements GetSkillsUseCase {}

class MockGetProjectsUseCase extends Mock implements GetProjectsUseCase {}

class MockGetTalkEventsUseCase extends Mock implements GetTalkEventsUseCase {}

void main() {
  late MockGetAboutUseCase getAbout;
  late MockGetSocialContactsUseCase getSocialContacts;
  late MockGetWorkExperiencesUseCase getWorkExperiences;
  late MockGetEducationsUseCase getEducations;
  late MockGetSkillsUseCase getSkills;
  late MockGetProjectsUseCase getProjects;
  late MockGetTalkEventsUseCase getTalkEvents;

  setUp(() async {
    await injection.reset();
    getAbout = MockGetAboutUseCase();
    getSocialContacts = MockGetSocialContactsUseCase();
    getWorkExperiences = MockGetWorkExperiencesUseCase();
    getEducations = MockGetEducationsUseCase();
    getSkills = MockGetSkillsUseCase();
    getProjects = MockGetProjectsUseCase();
    getTalkEvents = MockGetTalkEventsUseCase();

    when(() => getAbout()).thenAnswer((_) async => null);
    when(() => getSocialContacts()).thenAnswer((_) async => const []);
    when(() => getWorkExperiences()).thenAnswer((_) async => const []);
    when(() => getEducations()).thenAnswer((_) async => const []);
    when(() => getSkills()).thenAnswer((_) async => const []);
    when(() => getProjects()).thenAnswer((_) async => const []);
    when(() => getTalkEvents()).thenAnswer((_) async => const []);

    injection
      ..registerLazySingleton<GetAboutUseCase>(() => getAbout)
      ..registerLazySingleton<GetSocialContactsUseCase>(() => getSocialContacts)
      ..registerLazySingleton<GetWorkExperiencesUseCase>(
        () => getWorkExperiences,
      )
      ..registerLazySingleton<GetEducationsUseCase>(() => getEducations)
      ..registerLazySingleton<GetSkillsUseCase>(() => getSkills)
      ..registerLazySingleton<GetProjectsUseCase>(() => getProjects)
      ..registerLazySingleton<GetTalkEventsUseCase>(() => getTalkEvents);
  });

  testWidgets('PortfolioApp renders HomePage on root route', (tester) async {
    await tester.pumpWidget(const PortfolioApp());
    await tester.pumpAndSettle();

    expect(find.text('Experiência Profissional'), findsOneWidget);
    expect(find.byType(FloatingDock), findsOneWidget);
  });
}
