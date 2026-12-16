import 'package:get_it/get_it.dart';
import 'package:portfolio_web/core/di/helpers/register_if_absent_extension.dart';
import 'package:portfolio_web/core/network/http_client.dart';
import 'package:portfolio_web/features/skills/data/datasources/skills_remote_datasource.dart';
import 'package:portfolio_web/features/skills/data/repositories/skills_repository_impl.dart';
import 'package:portfolio_web/features/skills/domain/repositories/skills_repository.dart';
import 'package:portfolio_web/features/skills/domain/usecases/get_skills_use_case.dart';

void registerSkillsModule(GetIt injection) {
  injection
    ..registerLazySingletonIfAbsent<SkillsRemoteDatasource>(
      () => SkillsRemoteDatasource(injection<HttpClient>()),
    )
    ..registerLazySingletonIfAbsent<SkillsRepository>(
      () => SkillsRepositoryImpl(injection<SkillsRemoteDatasource>()),
    )
    ..registerLazySingletonIfAbsent<GetSkillsUseCase>(
      () => GetSkillsUseCase(injection<SkillsRepository>()),
    );
}
