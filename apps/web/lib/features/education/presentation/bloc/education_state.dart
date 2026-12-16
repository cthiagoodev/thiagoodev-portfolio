import 'package:equatable/equatable.dart';
import 'package:portfolio_web/features/education/domain/entities/education.dart';

sealed class EducationState extends Equatable {
  const EducationState();

  @override
  List<Object?> get props => [];
}

final class EducationInitial extends EducationState {
  const EducationInitial();
}

final class EducationLoading extends EducationState {
  const EducationLoading();
}

final class EducationLoaded extends EducationState {
  final List<Education> items;

  const EducationLoaded(this.items);

  @override
  List<Object?> get props => [items];
}

final class EducationError extends EducationState {
  final String message;

  const EducationError(this.message);

  @override
  List<Object?> get props => [message];
}
