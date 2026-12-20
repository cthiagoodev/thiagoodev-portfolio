import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:portfolio_web/features/social_contacts/domain/usecases/get_social_contacts_use_case.dart';
import 'package:portfolio_web/features/social_contacts/presentation/bloc/social_contacts_state.dart';

class SocialContactsCubit extends Cubit<SocialContactsState> {
  final GetSocialContactsUseCase _getSocialContactsUseCase;

  SocialContactsCubit(this._getSocialContactsUseCase)
    : super(const SocialContactsInitial());

  Future<void> load() async {
    emit(const SocialContactsLoading());
    try {
      final contacts = await _getSocialContactsUseCase();
      emit(SocialContactsLoaded(contacts));
    } catch (e) {
      emit(SocialContactsError(e.toString()));
    }
  }
}
