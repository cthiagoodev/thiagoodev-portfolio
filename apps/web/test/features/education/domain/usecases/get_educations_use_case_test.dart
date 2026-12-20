import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:portfolio_web/features/education/domain/entities/education.dart';
import 'package:portfolio_web/features/education/domain/repositories/education_repository.dart';
import 'package:portfolio_web/features/education/domain/usecases/get_educations_use_case.dart';

class MockEducationRepository extends Mock implements EducationRepository {}

void main() {
  late MockEducationRepository mockRepository;
  late GetEducationsUseCase useCase;

  setUp(() {
    mockRepository = MockEducationRepository();
    useCase = GetEducationsUseCase(mockRepository);
  });

  group('GetEducationsUseCase', () {
    test('call delegates to repository and returns educations', () async {
      const items = [
        Education(
          uuid: '1',
          course: 'Ciencia da Computacao',
          description: 'Bacharelado',
          educationalInstitution: 'USP',
          startDate: '2020-02-01',
        ),
      ];
      when(() => mockRepository.getEducations()).thenAnswer((_) async => items);

      final result = await useCase();

      expect(result, items);
      verify(() => mockRepository.getEducations()).called(1);
    });
  });
}
