import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:portfolio_web/features/skills/domain/entities/skill.dart';
import 'package:portfolio_web/features/skills/domain/usecases/get_skills_use_case.dart';
import 'package:portfolio_web/features/skills/presentation/bloc/skills_cubit.dart';
import 'package:portfolio_web/features/skills/presentation/bloc/skills_state.dart';

class MockGetSkillsUseCase extends Mock implements GetSkillsUseCase {}

void main() {
  late MockGetSkillsUseCase mockUseCase;

  setUp(() {
    mockUseCase = MockGetSkillsUseCase();
  });

  group('SkillsCubit', () {
    const skills = [Skill(uuid: '1', label: 'Flutter')];

    test('initial state is SkillsInitial', () {
      final cubit = SkillsCubit(mockUseCase);

      expect(cubit.state, const SkillsInitial());
    });

    blocTest<SkillsCubit, SkillsState>(
      'emits [SkillsLoading, SkillsLoaded] when load succeeds',
      build: () {
        when(() => mockUseCase()).thenAnswer((_) async => skills);
        return SkillsCubit(mockUseCase);
      },
      act: (cubit) => cubit.load(),
      expect: () => [const SkillsLoading(), const SkillsLoaded(skills)],
    );

    blocTest<SkillsCubit, SkillsState>(
      'emits [SkillsLoading, SkillsError] when load throws',
      build: () {
        when(() => mockUseCase()).thenThrow(Exception('API failure'));
        return SkillsCubit(mockUseCase);
      },
      act: (cubit) => cubit.load(),
      expect: () => [
        const SkillsLoading(),
        isA<SkillsError>().having(
          (state) => state.message,
          'message',
          contains('API failure'),
        ),
      ],
    );
  });
}
