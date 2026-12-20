import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:portfolio_web/app.dart';
import 'package:portfolio_web/core/di/injection.dart';
import 'package:portfolio_web/features/about/domain/usecases/get_about_use_case.dart';
import 'package:portfolio_web/features/home/presentation/widgets/home_footer.dart';
import 'package:portfolio_web/features/home/presentation/widgets/home_header.dart';
import 'package:portfolio_web/features/projects/domain/entities/project.dart';
import 'package:portfolio_web/features/projects/domain/usecases/get_projects_use_case.dart';
import 'package:portfolio_web/features/social_contacts/domain/usecases/get_social_contacts_use_case.dart';
import 'package:portfolio_web/features/talks_events/domain/usecases/get_talk_events_use_case.dart';

class MockGetAboutUseCase extends Mock implements GetAboutUseCase {}

class MockGetSocialContactsUseCase extends Mock
    implements GetSocialContactsUseCase {}

class MockGetProjectsUseCase extends Mock implements GetProjectsUseCase {}

class MockGetTalkEventsUseCase extends Mock implements GetTalkEventsUseCase {}

void main() {
  late MockGetAboutUseCase getAbout;
  late MockGetSocialContactsUseCase getSocialContacts;
  late MockGetProjectsUseCase getProjects;
  late MockGetTalkEventsUseCase getTalkEvents;

  setUp(() async {
    await injection.reset();
    getAbout = MockGetAboutUseCase();
    getSocialContacts = MockGetSocialContactsUseCase();
    getProjects = MockGetProjectsUseCase();
    getTalkEvents = MockGetTalkEventsUseCase();

    when(() => getAbout()).thenAnswer((_) async => null);
    when(() => getSocialContacts()).thenAnswer((_) async => const []);
    when(() => getProjects()).thenAnswer(
      (_) async => const [
        Project(uuid: '1', name: 'Portfolio Web', startDate: '2026-01-01'),
      ],
    );
    when(() => getTalkEvents()).thenAnswer((_) async => const []);

    injection
      ..registerLazySingleton<GetAboutUseCase>(() => getAbout)
      ..registerLazySingleton<GetSocialContactsUseCase>(() => getSocialContacts)
      ..registerLazySingleton<GetProjectsUseCase>(() => getProjects)
      ..registerLazySingleton<GetTalkEventsUseCase>(() => getTalkEvents);
  });

  testWidgets('PortfolioApp renders HomePage on root route', (tester) async {
    await tester.pumpWidget(const PortfolioApp());
    await tester.pumpAndSettle();

    expect(find.byType(HomeHeader), findsOneWidget);
    expect(find.text('Projetos em destaque'), findsOneWidget);
    expect(find.byType(HomeFooter), findsOneWidget);
  });
}
