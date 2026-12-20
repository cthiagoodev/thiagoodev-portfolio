import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:portfolio_web/features/social_contacts/domain/entities/social_contact.dart';
import 'package:portfolio_web/features/social_contacts/domain/entities/social_icon.dart';
import 'package:portfolio_web/features/social_contacts/domain/usecases/get_social_contacts_use_case.dart';
import 'package:portfolio_web/features/social_contacts/presentation/bloc/social_contacts_cubit.dart';
import 'package:portfolio_web/features/social_contacts/presentation/bloc/social_contacts_state.dart';

class MockGetSocialContactsUseCase extends Mock
    implements GetSocialContactsUseCase {}

void main() {
  late MockGetSocialContactsUseCase mockUseCase;

  setUp(() {
    mockUseCase = MockGetSocialContactsUseCase();
  });

  group('SocialContactsCubit', () {
    const contacts = [
      SocialContact(
        uuid: '1',
        name: 'GitHub',
        url: 'https://github.com/thiagoodev',
        icon: SocialIcon.github,
      ),
    ];

    test('initial state is SocialContactsInitial', () {
      final cubit = SocialContactsCubit(mockUseCase);

      expect(cubit.state, const SocialContactsInitial());
    });

    blocTest<SocialContactsCubit, SocialContactsState>(
      'emits [SocialContactsLoading, SocialContactsLoaded] when load succeeds',
      build: () {
        when(() => mockUseCase()).thenAnswer((_) async => contacts);
        return SocialContactsCubit(mockUseCase);
      },
      act: (cubit) => cubit.load(),
      expect: () => [
        const SocialContactsLoading(),
        const SocialContactsLoaded(contacts),
      ],
    );

    blocTest<SocialContactsCubit, SocialContactsState>(
      'emits [SocialContactsLoading, SocialContactsError] when load throws',
      build: () {
        when(() => mockUseCase()).thenThrow(Exception('API failure'));
        return SocialContactsCubit(mockUseCase);
      },
      act: (cubit) => cubit.load(),
      expect: () => [
        const SocialContactsLoading(),
        isA<SocialContactsError>().having(
          (state) => state.message,
          'message',
          contains('API failure'),
        ),
      ],
    );
  });
}
