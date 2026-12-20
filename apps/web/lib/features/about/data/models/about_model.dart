import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:portfolio_web/features/about/domain/entities/about.dart';
import 'package:portfolio_web/features/about/domain/entities/about_interest.dart';

part 'about_model.freezed.dart';
part 'about_model.g.dart';

@freezed
abstract class AboutModel with _$AboutModel {
  const AboutModel._();

  const factory AboutModel({
    required String uuid,
    required String name,
    String? phone,
    String? description,
    String? text,
    String? avatar,
    String? profileImage,
  }) = _AboutModel;

  factory AboutModel.fromJson(Map<String, dynamic> json) =>
      _$AboutModelFromJson(json);

  About toEntity({List<AboutInterest> interests = const []}) {
    final trimmedAvatar = avatar?.trim();
    final trimmedProfileImage = profileImage?.trim();

    return About(
      uuid: uuid,
      name: name,
      phone: phone,
      description: description,
      text: text,
      avatar: trimmedAvatar == null || trimmedAvatar.isEmpty
          ? null
          : trimmedAvatar,
      profileImage: trimmedProfileImage == null || trimmedProfileImage.isEmpty
          ? null
          : trimmedProfileImage,
      interests: interests,
    );
  }
}
