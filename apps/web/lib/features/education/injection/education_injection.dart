import 'package:get_it/get_it.dart';
import 'package:portfolio_web/core/di/helpers/register_if_absent_extension.dart';
import 'package:portfolio_web/core/network/http_client.dart';
import 'package:portfolio_web/features/education/data/datasources/education_remote_datasource.dart';
import 'package:portfolio_web/features/education/data/repositories/education_repository_impl.dart';
import 'package:portfolio_web/features/education/domain/repositories/education_repository.dart';
import 'package:portfolio_web/features/education/domain/usecases/get_educations_use_case.dart';

void registerEducationModule(GetIt injection) {
  injection
    ..registerLazySingletonIfAbsent<EducationRemoteDatasource>(
      () => EducationRemoteDatasource(injection<HttpClient>()),
    )
    ..registerLazySingletonIfAbsent<EducationRepository>(
      () => EducationRepositoryImpl(injection<EducationRemoteDatasource>()),
    )
    ..registerLazySingletonIfAbsent<GetEducationsUseCase>(
      () => GetEducationsUseCase(injection<EducationRepository>()),
    );
}
