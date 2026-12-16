import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:portfolio_web/features/education/domain/usecases/get_educations_use_case.dart';
import 'package:portfolio_web/features/education/presentation/bloc/education_state.dart';

class EducationCubit extends Cubit<EducationState> {
  final GetEducationsUseCase _getEducationsUseCase;

  EducationCubit(this._getEducationsUseCase) : super(const EducationInitial());

  Future<void> load() async {
    emit(const EducationLoading());
    try {
      final items = await _getEducationsUseCase();
      emit(EducationLoaded(items));
    } catch (e) {
      emit(EducationError(e.toString()));
    }
  }
}
