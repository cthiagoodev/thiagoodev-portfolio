import 'package:equatable/equatable.dart';
import 'package:portfolio_web/features/social_contacts/domain/entities/social_icon.dart';

class SocialContact extends Equatable {
  final String uuid;
  final String name;
  final String url;
  final SocialIcon icon;
  final bool navbar;
  final String? imagePath;

  const SocialContact({
    required this.uuid,
    required this.name,
    required this.url,
    required this.icon,
    this.navbar = true,
    this.imagePath,
  });

  @override
  List<Object?> get props => [uuid, name, url, icon, navbar, imagePath];
}
