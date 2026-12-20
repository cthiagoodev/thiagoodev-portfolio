import 'package:portfolio_web/features/social_contacts/domain/entities/social_contact.dart';
import 'package:portfolio_web/features/social_contacts/domain/repositories/social_contacts_repository.dart';

class GetSocialContactsUseCase {
  final SocialContactsRepository _repository;

  const GetSocialContactsUseCase(this._repository);

  Future<List<SocialContact>> call() => _repository.getSocialContacts();
}
