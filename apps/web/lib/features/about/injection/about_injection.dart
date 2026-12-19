import 'package:get_it/get_it.dart';
import 'package:portfolio_web/core/di/helpers/register_if_absent_extension.dart';
import 'package:portfolio_web/core/network/http_client.dart';
import 'package:portfolio_web/features/about/data/datasources/about_remote_datasource.dart';
import 'package:portfolio_web/features/about/data/repositories/about_repository_impl.dart';
import 'package:portfolio_web/features/about/domain/repositories/about_repository.dart';
import 'package:portfolio_web/features/about/domain/usecases/get_about_use_case.dart';

void registerAboutModule(GetIt injection) {
  injection
    ..registerLazySingletonIfAbsent<AboutRemoteDatasource>(
      () => AboutRemoteDatasource(injection<HttpClient>()),
    )
    ..registerLazySingletonIfAbsent<AboutRepository>(
      () => AboutRepositoryImpl(injection<AboutRemoteDatasource>()),
    )
    ..registerLazySingletonIfAbsent<GetAboutUseCase>(
      () => GetAboutUseCase(injection<AboutRepository>()),
    );
}
