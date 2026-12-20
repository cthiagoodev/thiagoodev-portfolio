import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:portfolio_web/features/about/domain/entities/about.dart';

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
  }) = _AboutModel;

  factory AboutModel.fromJson(Map<String, dynamic> json) =>
      _$AboutModelFromJson(json);

  About toEntity() {
    return About(
      uuid: uuid,
      name: name,
      phone: phone,
      description: description,
      text: text,
    );
  }
}
