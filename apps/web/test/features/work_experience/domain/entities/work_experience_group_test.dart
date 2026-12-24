import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio_web/features/work_experience/domain/entities/work_experience_group.dart';
import 'package:portfolio_web/features/work_experience/domain/entities/work_experience_role.dart';

void main() {
  group('WorkExperienceGroup', () {
    test('companyInitials extracts first two uppercase initials', () {
      const group = WorkExperienceGroup(
        company: 'acme software labs',
        roles: [],
      );

      expect(group.companyInitials, 'AS');
    });

    test('companyInitials returns single initial for one-word company', () {
      const group = WorkExperienceGroup(company: 'google', roles: []);

      expect(group.companyInitials, 'G');
    });

    test('supports value equality for group and role', () {
      const roleA = WorkExperienceRole(
        uuid: '1',
        role: 'Engineer',
        description: 'Flutter',
        startDate: '2022-01-01',
      );
      const roleB = WorkExperienceRole(
        uuid: '1',
        role: 'Engineer',
        description: 'Flutter',
        startDate: '2022-01-01',
      );
      const groupA = WorkExperienceGroup(company: 'Acme', roles: [roleA]);
      const groupB = WorkExperienceGroup(company: 'Acme', roles: [roleB]);

      expect(roleA, roleB);
      expect(groupA, groupB);
    });
  });
}
