import 'package:portfolio_web/features/education/data/datasources/education_remote_datasource.dart';
import 'package:portfolio_web/features/education/domain/entities/education.dart';
import 'package:portfolio_web/features/education/domain/repositories/education_repository.dart';

class EducationRepositoryImpl implements EducationRepository {
  final EducationRemoteDatasource _remoteDatasource;

  const EducationRepositoryImpl(this._remoteDatasource);

  @override
  Future<List<Education>> getEducations() async {
    final models = await _remoteDatasource.getEducations();
    final items = models.map((model) => model.toEntity()).toList();
    items.sort((first, second) => second.startDate.compareTo(first.startDate));
    return items;
  }
}
