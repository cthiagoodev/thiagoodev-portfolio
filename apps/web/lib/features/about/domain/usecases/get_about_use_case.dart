import 'package:portfolio_web/features/about/domain/entities/about.dart';
import 'package:portfolio_web/features/about/domain/repositories/about_repository.dart';

class GetAboutUseCase {
  final AboutRepository _repository;

  const GetAboutUseCase(this._repository);

  Future<About?> call() => _repository.getAbout();
}
