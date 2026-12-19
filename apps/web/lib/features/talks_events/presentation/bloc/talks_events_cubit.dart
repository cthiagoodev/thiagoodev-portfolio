import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:portfolio_web/features/talks_events/domain/usecases/get_talk_events_use_case.dart';
import 'package:portfolio_web/features/talks_events/presentation/bloc/talks_events_state.dart';

class TalksEventsCubit extends Cubit<TalksEventsState> {
  final GetTalkEventsUseCase _getTalkEventsUseCase;

  TalksEventsCubit(this._getTalkEventsUseCase)
    : super(const TalksEventsInitial());

  Future<void> load() async {
    emit(const TalksEventsLoading());
    try {
      final items = await _getTalkEventsUseCase();
      emit(TalksEventsLoaded(items));
    } catch (e) {
      emit(TalksEventsError(e.toString()));
    }
  }
}
