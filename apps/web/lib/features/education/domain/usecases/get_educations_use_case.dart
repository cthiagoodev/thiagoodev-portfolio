import 'package:portfolio_web/features/education/domain/entities/education.dart';
import 'package:portfolio_web/features/education/domain/repositories/education_repository.dart';

class GetEducationsUseCase {
  final EducationRepository _repository;

  const GetEducationsUseCase(this._repository);

  Future<List<Education>> call() => _repository.getEducations();
}
