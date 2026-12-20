import 'package:equatable/equatable.dart';
import 'package:portfolio_web/features/about/domain/entities/about_interest.dart';

class About extends Equatable {
  final String uuid;
  final String name;
  final String? phone;
  final String? description;
  final String? text;
  final String? avatar;
  final String? profileImage;
  final List<AboutInterest> interests;

  const About({
    required this.uuid,
    required this.name,
    this.phone,
    this.description,
    this.text,
    this.avatar,
    this.profileImage,
    this.interests = const [],
  });

  String get firstName {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty);
    return parts.isEmpty ? '' : parts.first;
  }

  String get initials {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .take(2);
    return parts.map((part) => part[0].toUpperCase()).join();
  }

  @override
  List<Object?> get props => [
    uuid,
    name,
    phone,
    description,
    text,
    avatar,
    profileImage,
    interests,
  ];
}
