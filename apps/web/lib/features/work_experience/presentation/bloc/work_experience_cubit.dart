import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:portfolio_web/features/work_experience/domain/usecases/get_work_experiences_use_case.dart';
import 'package:portfolio_web/features/work_experience/presentation/bloc/work_experience_state.dart';

class WorkExperienceCubit extends Cubit<WorkExperienceState> {
  final GetWorkExperiencesUseCase _getWorkExperiencesUseCase;

  WorkExperienceCubit(this._getWorkExperiencesUseCase)
    : super(const WorkExperienceInitial());

  Future<void> load() async {
    emit(const WorkExperienceLoading());
    try {
      final groups = await _getWorkExperiencesUseCase();
      emit(WorkExperienceLoaded(groups));
    } catch (e) {
      emit(WorkExperienceError(e.toString()));
    }
  }
}
