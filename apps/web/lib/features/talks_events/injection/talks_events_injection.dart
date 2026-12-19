import 'package:get_it/get_it.dart';
import 'package:portfolio_web/core/di/helpers/register_if_absent_extension.dart';
import 'package:portfolio_web/features/talks_events/data/repositories/talks_events_repository_impl.dart';
import 'package:portfolio_web/features/talks_events/domain/repositories/talks_events_repository.dart';
import 'package:portfolio_web/features/talks_events/domain/usecases/get_talk_events_use_case.dart';

void registerTalksEventsModule(GetIt injection) {
  injection
    ..registerLazySingletonIfAbsent<TalksEventsRepository>(
      TalksEventsRepositoryImpl.new,
    )
    ..registerLazySingletonIfAbsent<GetTalkEventsUseCase>(
      () => GetTalkEventsUseCase(injection<TalksEventsRepository>()),
    );
}
