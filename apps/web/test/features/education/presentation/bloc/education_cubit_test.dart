import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:portfolio_web/features/education/domain/entities/education.dart';
import 'package:portfolio_web/features/education/domain/usecases/get_educations_use_case.dart';
import 'package:portfolio_web/features/education/presentation/bloc/education_cubit.dart';
import 'package:portfolio_web/features/education/presentation/bloc/education_state.dart';

class MockGetEducationsUseCase extends Mock implements GetEducationsUseCase {}

void main() {
  late MockGetEducationsUseCase mockUseCase;

  setUp(() {
    mockUseCase = MockGetEducationsUseCase();
  });

  group('EducationCubit', () {
    const items = [
      Education(
        uuid: '1',
        course: 'Ciencia da Computacao',
        description: 'Bacharelado',
        educationalInstitution: 'USP',
        startDate: '2020-02-01',
      ),
    ];

    test('initial state is EducationInitial', () {
      final cubit = EducationCubit(mockUseCase);

      expect(cubit.state, const EducationInitial());
    });

    blocTest<EducationCubit, EducationState>(
      'emits [EducationLoading, EducationLoaded] when load succeeds',
      build: () {
        when(() => mockUseCase()).thenAnswer((_) async => items);
        return EducationCubit(mockUseCase);
      },
      act: (cubit) => cubit.load(),
      expect: () => [const EducationLoading(), const EducationLoaded(items)],
    );

    blocTest<EducationCubit, EducationState>(
      'emits [EducationLoading, EducationError] when load throws',
      build: () {
        when(() => mockUseCase()).thenThrow(Exception('API failure'));
        return EducationCubit(mockUseCase);
      },
      act: (cubit) => cubit.load(),
      expect: () => [
        const EducationLoading(),
        isA<EducationError>().having(
          (state) => state.message,
          'message',
          contains('API failure'),
        ),
      ],
    );
  });
}
