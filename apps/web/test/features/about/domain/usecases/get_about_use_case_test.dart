import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:portfolio_web/features/about/domain/entities/about.dart';
import 'package:portfolio_web/features/about/domain/repositories/about_repository.dart';
import 'package:portfolio_web/features/about/domain/usecases/get_about_use_case.dart';

class MockAboutRepository extends Mock implements AboutRepository {}

void main() {
  late MockAboutRepository mockRepository;
  late GetAboutUseCase useCase;

  setUp(() {
    mockRepository = MockAboutRepository();
    useCase = GetAboutUseCase(mockRepository);
  });

  group('GetAboutUseCase', () {
    test('call delegates to repository and returns About', () async {
      const about = About(
        uuid: '11111111-1111-1111-1111-111111111111',
        name: 'Thiago Sousa',
      );
      when(() => mockRepository.getAbout()).thenAnswer((_) async => about);

      final result = await useCase();

      expect(result, about);
      verify(() => mockRepository.getAbout()).called(1);
    });
  });
}
