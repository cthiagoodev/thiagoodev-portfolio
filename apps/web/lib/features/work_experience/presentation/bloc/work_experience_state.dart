import 'package:equatable/equatable.dart';
import 'package:portfolio_web/features/work_experience/domain/entities/work_experience_group.dart';

sealed class WorkExperienceState extends Equatable {
  const WorkExperienceState();

  @override
  List<Object?> get props => [];
}

final class WorkExperienceInitial extends WorkExperienceState {
  const WorkExperienceInitial();
}

final class WorkExperienceLoading extends WorkExperienceState {
  const WorkExperienceLoading();
}

final class WorkExperienceLoaded extends WorkExperienceState {
  final List<WorkExperienceGroup> groups;

  const WorkExperienceLoaded(this.groups);

  @override
  List<Object?> get props => [groups];
}

final class WorkExperienceError extends WorkExperienceState {
  final String message;

  const WorkExperienceError(this.message);

  @override
  List<Object?> get props => [message];
}
