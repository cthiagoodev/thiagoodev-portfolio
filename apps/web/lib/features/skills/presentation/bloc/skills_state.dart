import 'package:equatable/equatable.dart';
import 'package:portfolio_web/features/skills/domain/entities/skill.dart';

sealed class SkillsState extends Equatable {
  const SkillsState();

  @override
  List<Object?> get props => [];
}

final class SkillsInitial extends SkillsState {
  const SkillsInitial();
}

final class SkillsLoading extends SkillsState {
  const SkillsLoading();
}

final class SkillsLoaded extends SkillsState {
  final List<Skill> skills;

  const SkillsLoaded(this.skills);

  @override
  List<Object?> get props => [skills];
}

final class SkillsError extends SkillsState {
  final String message;

  const SkillsError(this.message);

  @override
  List<Object?> get props => [message];
}
