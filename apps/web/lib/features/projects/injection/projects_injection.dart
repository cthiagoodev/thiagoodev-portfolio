import 'package:get_it/get_it.dart';
import 'package:portfolio_web/core/di/helpers/register_if_absent_extension.dart';
import 'package:portfolio_web/features/projects/data/datasources/projects_remote_datasource.dart';
import 'package:portfolio_web/features/projects/data/repositories/projects_repository_impl.dart';
import 'package:portfolio_web/features/projects/domain/repositories/projects_repository.dart';
import 'package:portfolio_web/features/projects/domain/usecases/get_projects_use_case.dart';

void registerProjectsModule(GetIt injection) {
  injection
    ..registerLazySingletonIfAbsent<ProjectsRemoteDatasource>(
      () => ProjectsRemoteDatasource(injection()),
    )
    ..registerLazySingletonIfAbsent<ProjectsRepository>(
      () => ProjectsRepositoryImpl(injection()),
    )
    ..registerLazySingletonIfAbsent<GetProjectsUseCase>(
      () => GetProjectsUseCase(injection()),
    );
}
