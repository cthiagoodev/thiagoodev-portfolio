import 'package:portfolio_web/features/social_contacts/data/datasources/social_contacts_remote_datasource.dart';
import 'package:portfolio_web/features/social_contacts/domain/entities/social_contact.dart';
import 'package:portfolio_web/features/social_contacts/domain/repositories/social_contacts_repository.dart';

class SocialContactsRepositoryImpl implements SocialContactsRepository {
  final SocialContactsRemoteDatasource _remoteDatasource;

  const SocialContactsRepositoryImpl(this._remoteDatasource);

  @override
  Future<List<SocialContact>> getSocialContacts() async {
    final models = await _remoteDatasource.getSocialContacts();
    final contacts = models
        .map((model) => model.toEntity())
        .whereType<SocialContact>()
        .toList();

    contacts.sort(
      (first, second) => first.icon.index.compareTo(second.icon.index),
    );
    return contacts;
  }
}
