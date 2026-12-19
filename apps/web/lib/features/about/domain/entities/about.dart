import 'package:equatable/equatable.dart';

class About extends Equatable {
  final String uuid;
  final String name;
  final String? phone;
  final String? description;
  final String? text;

  const About({
    required this.uuid,
    required this.name,
    this.phone,
    this.description,
    this.text,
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
  List<Object?> get props => [uuid, name, phone, description, text];
}
