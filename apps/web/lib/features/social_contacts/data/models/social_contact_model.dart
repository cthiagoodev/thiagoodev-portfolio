import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:portfolio_web/features/social_contacts/domain/entities/social_contact.dart';
import 'package:portfolio_web/features/social_contacts/domain/entities/social_icon.dart';

part 'social_contact_model.freezed.dart';
part 'social_contact_model.g.dart';

@freezed
abstract class SocialContactModel with _$SocialContactModel {
  const SocialContactModel._();

  const factory SocialContactModel({
    required String uuid,
    required String label,
    required String url,
    String? imagePath,
  }) = _SocialContactModel;

  factory SocialContactModel.fromJson(Map<String, dynamic> json) =>
      _$SocialContactModelFromJson(json);

  SocialContact? toEntity() {
    final trimmedLabel = label.trim();
    final trimmedUrl = url.trim();
    final icon = SocialIcon.fromLabel(trimmedLabel);

    if (icon == null || trimmedUrl.isEmpty) {
      return null;
    }

    return SocialContact(
      uuid: uuid,
      name: trimmedLabel,
      url: trimmedUrl,
      icon: icon,
      navbar: true,
      imagePath: imagePath,
    );
  }
}
