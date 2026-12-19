import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:portfolio_web/features/about/domain/usecases/get_about_use_case.dart';
import 'package:portfolio_web/features/about/presentation/bloc/about_state.dart';

class AboutCubit extends Cubit<AboutState> {
  final GetAboutUseCase _getAboutUseCase;

  AboutCubit(this._getAboutUseCase) : super(const AboutInitial());

  Future<void> load() async {
    emit(const AboutLoading());
    try {
      final about = await _getAboutUseCase();
      if (about == null) {
        emit(const AboutEmpty());
        return;
      }
      emit(AboutLoaded(about));
    } catch (e) {
      emit(AboutError(e.toString()));
    }
  }
}
