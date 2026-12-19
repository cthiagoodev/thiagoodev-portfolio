import 'package:equatable/equatable.dart';

class Skill extends Equatable {
  final String uuid;
  final String label;
  final String? url;
  final String? imagePath;

  const Skill({
    required this.uuid,
    required this.label,
    this.url,
    this.imagePath,
  });

  @override
  List<Object?> get props => [uuid, label, url, imagePath];
}
