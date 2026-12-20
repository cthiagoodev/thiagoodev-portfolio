import 'package:equatable/equatable.dart';
import 'package:portfolio_web/features/social_contacts/domain/entities/social_contact.dart';

sealed class SocialContactsState extends Equatable {
  const SocialContactsState();

  @override
  List<Object?> get props => [];
}

final class SocialContactsInitial extends SocialContactsState {
  const SocialContactsInitial();
}

final class SocialContactsLoading extends SocialContactsState {
  const SocialContactsLoading();
}

final class SocialContactsLoaded extends SocialContactsState {
  final List<SocialContact> contacts;

  const SocialContactsLoaded(this.contacts);

  @override
  List<Object?> get props => [contacts];
}

final class SocialContactsError extends SocialContactsState {
  final String message;

  const SocialContactsError(this.message);

  @override
  List<Object?> get props => [message];
}
