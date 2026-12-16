import 'package:equatable/equatable.dart';
import 'package:portfolio_web/features/about/domain/entities/about.dart';

sealed class AboutState extends Equatable {
  const AboutState();

  @override
  List<Object?> get props => [];
}

final class AboutInitial extends AboutState {
  const AboutInitial();
}

final class AboutLoading extends AboutState {
  const AboutLoading();
}

final class AboutLoaded extends AboutState {
  final About about;

  const AboutLoaded(this.about);

  @override
  List<Object?> get props => [about];
}

final class AboutEmpty extends AboutState {
  const AboutEmpty();
}

final class AboutError extends AboutState {
  final String message;

  const AboutError(this.message);

  @override
  List<Object?> get props => [message];
}
