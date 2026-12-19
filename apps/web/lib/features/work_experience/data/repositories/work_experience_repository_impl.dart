import 'package:portfolio_web/features/work_experience/data/datasources/work_experience_remote_datasource.dart';
import 'package:portfolio_web/features/work_experience/data/models/work_experience_model.dart';
import 'package:portfolio_web/features/work_experience/domain/entities/work_experience_group.dart';
import 'package:portfolio_web/features/work_experience/domain/entities/work_experience_role.dart';
import 'package:portfolio_web/features/work_experience/domain/repositories/work_experience_repository.dart';

class WorkExperienceRepositoryImpl implements WorkExperienceRepository {
  final WorkExperienceRemoteDatasource _remoteDatasource;

  const WorkExperienceRepositoryImpl(this._remoteDatasource);

  @override
  Future<List<WorkExperienceGroup>> getWorkExperiences() async {
    final models = await _remoteDatasource.getWorkExperiences();
    return _groupByCompany(models);
  }

  List<WorkExperienceGroup> _groupByCompany(List<WorkExperienceModel> rows) {
    final orderedRows = [...rows]
      ..sort((first, second) => second.startDate.compareTo(first.startDate));

    final groups = <String, List<WorkExperienceRole>>{};
    for (final row in orderedRows) {
      groups.putIfAbsent(row.company, () => []).add(row.toRoleEntity());
    }

    final result = groups.entries
        .map(
          (entry) =>
              WorkExperienceGroup(company: entry.key, roles: entry.value),
        )
        .toList();

    result.sort((first, second) {
      final firstIsCurrent = first.roles.any((role) => role.endDate == null);
      final secondIsCurrent = second.roles.any((role) => role.endDate == null);
      if (firstIsCurrent != secondIsCurrent) {
        return firstIsCurrent ? -1 : 1;
      }
      return second.roles.first.startDate.compareTo(
        first.roles.first.startDate,
      );
    });

    return result;
  }
}
