import 'package:portfolio_web/features/social_contacts/domain/entities/social_contact.dart';

abstract interface class SocialContactsRepository {
  Future<List<SocialContact>> getSocialContacts();
}
