import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:portfolio_web/core/di/helpers/register_if_absent_extension.dart';

void main() {
  late GetIt container;

  setUp(() {
    container = GetIt.asNewInstance();
  });

  group('RegisterIfAbsentExtension', () {
    test('registerLazySingletonIfAbsent registers once and ignores subsequent calls', () {
      var calls = 0;

      container.registerLazySingletonIfAbsent<String>(() {
        calls++;
        return 'first';
      });
      container.registerLazySingletonIfAbsent<String>(() {
        calls++;
        return 'second';
      });

      expect(container<String>(), 'first');
      expect(calls, 1);
    });

    test(
      'registerFactoryIfAbsent registers once and ignores subsequent calls',
      () {
        container.registerFactoryIfAbsent<String>(() => 'first');
        container.registerFactoryIfAbsent<String>(() => 'second');

        expect(container<String>(), 'first');
      },
    );
  });
}
