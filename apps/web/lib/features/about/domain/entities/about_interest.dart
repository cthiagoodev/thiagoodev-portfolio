import 'package:equatable/equatable.dart';

enum AboutInterestIcon { universe, music, writing }

class AboutInterest extends Equatable {
  final String title;
  final String description;
  final AboutInterestIcon icon;

  const AboutInterest({
    required this.title,
    required this.description,
    required this.icon,
  });

  @override
  List<Object?> get props => [title, description, icon];
}
