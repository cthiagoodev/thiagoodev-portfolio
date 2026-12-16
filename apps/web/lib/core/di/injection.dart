import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:portfolio_web/core/di/helpers/register_if_absent_extension.dart';
import 'package:portfolio_web/core/network/get_dio.dart';
import 'package:portfolio_web/core/network/http_client.dart';
import 'package:portfolio_web/features/about/injection/about_injection.dart';
import 'package:portfolio_web/features/education/injection/education_injection.dart';
import 'package:portfolio_web/features/projects/injection/projects_injection.dart';
import 'package:portfolio_web/features/skills/injection/skills_injection.dart';
import 'package:portfolio_web/features/social_contacts/injection/social_contacts_injection.dart';
import 'package:portfolio_web/features/talks_events/injection/talks_events_injection.dart';
import 'package:portfolio_web/features/work_experience/injection/work_experience_injection.dart';

final GetIt injection = GetIt.instance;

void setupDependencies() {
  injection
    ..registerLazySingletonIfAbsent<Dio>(getDio)
    ..registerLazySingletonIfAbsent<HttpClient>(
      () => HttpClient(injection<Dio>()),
    );

  registerAboutModule(injection);
  registerEducationModule(injection);
  registerProjectsModule(injection);
  registerSkillsModule(injection);
  registerSocialContactsModule(injection);
  registerTalksEventsModule(injection);
  registerWorkExperienceModule(injection);
}
