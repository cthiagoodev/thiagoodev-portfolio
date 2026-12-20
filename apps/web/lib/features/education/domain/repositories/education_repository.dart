import 'package:portfolio_web/features/education/domain/entities/education.dart';

abstract interface class EducationRepository {
  Future<List<Education>> getEducations();
}
