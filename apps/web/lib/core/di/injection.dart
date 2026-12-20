import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:portfolio_web/core/di/helpers/register_if_absent_extension.dart';
import 'package:portfolio_web/core/network/get_dio.dart';
import 'package:portfolio_web/core/network/http_client.dart';
import 'package:portfolio_web/features/about/about.dart';
import 'package:portfolio_web/features/education/education.dart';
import 'package:portfolio_web/features/projects/projects.dart';
import 'package:portfolio_web/features/skills/skills.dart';
import 'package:portfolio_web/features/social_contacts/social_contacts.dart';
import 'package:portfolio_web/features/talks_events/talks_events.dart';
import 'package:portfolio_web/features/work_experience/work_experience.dart';

final GetIt injection = GetIt.instance;

void setupDependencies() {
  injection
    ..registerLazySingletonIfAbsent<Dio>(getDio)
    ..registerLazySingletonIfAbsent<HttpClient>(() => HttpClient(injection()));

  registerAboutModule(injection);
  registerEducationModule(injection);
  registerProjectsModule(injection);
  registerSkillsModule(injection);
  registerSocialContactsModule(injection);
  registerTalksEventsModule(injection);
  registerWorkExperienceModule(injection);
}
