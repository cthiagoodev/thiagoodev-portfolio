import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:portfolio_web/features/about/data/datasources/about_remote_datasource.dart';
import 'package:portfolio_web/features/about/data/models/about_model.dart';
import 'package:portfolio_web/features/about/data/repositories/about_repository_impl.dart';
import 'package:portfolio_web/features/about/domain/entities/about_interest.dart';

class MockAboutRemoteDatasource extends Mock implements AboutRemoteDatasource {}

void main() {
  late MockAboutRemoteDatasource mockDatasource;
  late AboutRepositoryImpl repository;

  setUp(() {
    mockDatasource = MockAboutRemoteDatasource();
    repository = AboutRepositoryImpl(mockDatasource);
  });

  group('AboutRepositoryImpl', () {
    test('getAbout maps AboutModel to About entity', () async {
      const model = AboutModel(
        uuid: '11111111-1111-1111-1111-111111111111',
        name: 'Thiago Sousa',
        description: 'Engenheiro de Software',
      );
      when(() => mockDatasource.getAbout()).thenAnswer((_) async => model);

      final result = await repository.getAbout();

      expect(result?.uuid, '11111111-1111-1111-1111-111111111111');
      expect(result?.name, 'Thiago Sousa');
      expect(result?.description, 'Engenheiro de Software');
      expect(result?.interests.map((item) => item.title).toList(), [
        'Universo',
        'Som & Rotina',
        'Escrita & Notas',
      ]);
      expect(result?.interests.map((item) => item.icon).toList(), [
        AboutInterestIcon.universe,
        AboutInterestIcon.music,
        AboutInterestIcon.writing,
      ]);
      verify(() => mockDatasource.getAbout()).called(1);
    });

    test('getAbout returns null when datasource returns null', () async {
      when(() => mockDatasource.getAbout()).thenAnswer((_) async => null);

      final result = await repository.getAbout();

      expect(result, isNull);
    });
  });
}
