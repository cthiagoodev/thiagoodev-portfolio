import 'package:get_it/get_it.dart';
import 'package:portfolio_web/core/di/helpers/register_if_absent_extension.dart';
import 'package:portfolio_web/core/network/http_client.dart';
import 'package:portfolio_web/features/social_contacts/data/datasources/social_contacts_remote_datasource.dart';
import 'package:portfolio_web/features/social_contacts/data/repositories/social_contacts_repository_impl.dart';
import 'package:portfolio_web/features/social_contacts/domain/repositories/social_contacts_repository.dart';
import 'package:portfolio_web/features/social_contacts/domain/usecases/get_social_contacts_use_case.dart';

void registerSocialContactsModule(GetIt injection) {
  injection
    ..registerLazySingletonIfAbsent<SocialContactsRemoteDatasource>(
      () => SocialContactsRemoteDatasource(injection<HttpClient>()),
    )
    ..registerLazySingletonIfAbsent<SocialContactsRepository>(
      () => SocialContactsRepositoryImpl(
        injection<SocialContactsRemoteDatasource>(),
      ),
    )
    ..registerLazySingletonIfAbsent<GetSocialContactsUseCase>(
      () => GetSocialContactsUseCase(injection<SocialContactsRepository>()),
    );
}
