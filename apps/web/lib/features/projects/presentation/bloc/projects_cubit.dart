import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:portfolio_web/features/projects/domain/usecases/get_projects_use_case.dart';
import 'package:portfolio_web/features/projects/presentation/bloc/projects_state.dart';

class ProjectsCubit extends Cubit<ProjectsState> {
  final GetProjectsUseCase _getProjectsUseCase;

  ProjectsCubit(this._getProjectsUseCase) : super(const ProjectsInitial());

  Future<void> load() async {
    emit(const ProjectsLoading());
    try {
      final projects = await _getProjectsUseCase();
      emit(ProjectsLoaded(projects));
    } catch (e) {
      emit(ProjectsError(e.toString()));
    }
  }
}
