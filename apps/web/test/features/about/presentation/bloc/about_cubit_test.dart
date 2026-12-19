import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:portfolio_web/features/about/domain/entities/about.dart';
import 'package:portfolio_web/features/about/domain/usecases/get_about_use_case.dart';
import 'package:portfolio_web/features/about/presentation/bloc/about_cubit.dart';
import 'package:portfolio_web/features/about/presentation/bloc/about_state.dart';

class MockGetAboutUseCase extends Mock implements GetAboutUseCase {}

void main() {
  late MockGetAboutUseCase mockUseCase;

  setUp(() {
    mockUseCase = MockGetAboutUseCase();
  });

  group('AboutCubit', () {
    const about = About(
      uuid: '11111111-1111-1111-1111-111111111111',
      name: 'Thiago Sousa',
    );

    test('initial state is AboutInitial', () {
      final cubit = AboutCubit(mockUseCase);

      expect(cubit.state, const AboutInitial());
    });

    blocTest<AboutCubit, AboutState>(
      'emits [AboutLoading, AboutLoaded] when load succeeds with data',
      build: () {
        when(() => mockUseCase()).thenAnswer((_) async => about);
        return AboutCubit(mockUseCase);
      },
      act: (cubit) => cubit.load(),
      expect: () => [const AboutLoading(), const AboutLoaded(about)],
    );

    blocTest<AboutCubit, AboutState>(
      'emits [AboutLoading, AboutEmpty] when load returns null',
      build: () {
        when(() => mockUseCase()).thenAnswer((_) async => null);
        return AboutCubit(mockUseCase);
      },
      act: (cubit) => cubit.load(),
      expect: () => [const AboutLoading(), const AboutEmpty()],
    );

    blocTest<AboutCubit, AboutState>(
      'emits [AboutLoading, AboutError] when load throws',
      build: () {
        when(() => mockUseCase()).thenThrow(Exception('API failure'));
        return AboutCubit(mockUseCase);
      },
      act: (cubit) => cubit.load(),
      expect: () => [
        const AboutLoading(),
        isA<AboutError>().having(
          (state) => state.message,
          'message',
          contains('API failure'),
        ),
      ],
    );
  });
}
