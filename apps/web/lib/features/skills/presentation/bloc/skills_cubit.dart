import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:portfolio_web/features/skills/domain/usecases/get_skills_use_case.dart';
import 'package:portfolio_web/features/skills/presentation/bloc/skills_state.dart';

class SkillsCubit extends Cubit<SkillsState> {
  final GetSkillsUseCase _getSkillsUseCase;

  SkillsCubit(this._getSkillsUseCase) : super(const SkillsInitial());

  Future<void> load() async {
    emit(const SkillsLoading());
    try {
      final skills = await _getSkillsUseCase();
      emit(SkillsLoaded(skills));
    } catch (e) {
      emit(SkillsError(e.toString()));
    }
  }
}
