import 'package:get_it/get_it.dart';
import 'package:portfolio_web/core/di/helpers/register_if_absent_extension.dart';
import 'package:portfolio_web/features/education/data/datasources/education_remote_datasource.dart';
import 'package:portfolio_web/features/education/data/repositories/education_repository_impl.dart';
import 'package:portfolio_web/features/education/domain/repositories/education_repository.dart';
import 'package:portfolio_web/features/education/domain/usecases/get_educations_use_case.dart';

void registerEducationModule(GetIt injection) {
  injection
    ..registerLazySingletonIfAbsent<EducationRemoteDatasource>(
      () => EducationRemoteDatasource(injection()),
    )
    ..registerLazySingletonIfAbsent<EducationRepository>(
      () => EducationRepositoryImpl(injection()),
    )
    ..registerLazySingletonIfAbsent<GetEducationsUseCase>(
      () => GetEducationsUseCase(injection()),
    );
}
