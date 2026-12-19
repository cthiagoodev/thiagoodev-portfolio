import 'package:get_it/get_it.dart';
import 'package:portfolio_web/core/di/helpers/register_if_absent_extension.dart';
import 'package:portfolio_web/core/network/http_client.dart';
import 'package:portfolio_web/features/work_experience/data/datasources/work_experience_remote_datasource.dart';
import 'package:portfolio_web/features/work_experience/data/repositories/work_experience_repository_impl.dart';
import 'package:portfolio_web/features/work_experience/domain/repositories/work_experience_repository.dart';
import 'package:portfolio_web/features/work_experience/domain/usecases/get_work_experiences_use_case.dart';

void registerWorkExperienceModule(GetIt injection) {
  injection
    ..registerLazySingletonIfAbsent<WorkExperienceRemoteDatasource>(
      () => WorkExperienceRemoteDatasource(injection<HttpClient>()),
    )
    ..registerLazySingletonIfAbsent<WorkExperienceRepository>(
      () => WorkExperienceRepositoryImpl(
        injection<WorkExperienceRemoteDatasource>(),
      ),
    )
    ..registerLazySingletonIfAbsent<GetWorkExperiencesUseCase>(
      () => GetWorkExperiencesUseCase(injection<WorkExperienceRepository>()),
    );
}
