import 'package:bloc_test/bloc_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio_web/core/theme/theme_cubit.dart';

void main() {
  group('ThemeCubit', () {
    test('initial state is ThemeMode.light', () {
      final cubit = ThemeCubit();

      expect(cubit.state, ThemeMode.light);
    });

    blocTest<ThemeCubit, ThemeMode>(
      'emits ThemeMode.dark when toggleTheme is called from light',
      build: ThemeCubit.new,
      act: (cubit) => cubit.toggleTheme(),
      expect: () => [ThemeMode.dark],
    );

    blocTest<ThemeCubit, ThemeMode>(
      'emits ThemeMode.dark then ThemeMode.light when toggleTheme is called twice',
      build: ThemeCubit.new,
      act: (cubit) {
        cubit.toggleTheme();
        cubit.toggleTheme();
      },
      expect: () => [ThemeMode.dark, ThemeMode.light],
    );
  });
}
