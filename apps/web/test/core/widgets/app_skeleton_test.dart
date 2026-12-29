import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/widgets/app_skeleton.dart';
import 'package:skeletonizer/skeletonizer.dart';

void main() {
  group('AppSkeleton', () {
    testWidgets(
      'activates Skeletonizer with ignoreContainers true by default',
      (tester) async {
        await tester.pumpWidget(
          const MaterialApp(
            home: Scaffold(
              body: AppSkeleton(
                enabled: true,
                child: Text('Conteúdo de teste'),
              ),
            ),
          ),
        );

        final scope = Skeletonizer.maybeOf(
          tester.element(find.text('Conteúdo de teste')),
        );
        expect(scope, isNotNull);
        expect(scope!.enabled, isTrue);
        expect(scope.config.ignoreContainers, isTrue);
        expect(find.text('Conteúdo de teste'), findsOneWidget);
      },
    );

    testWidgets('disables Skeletonizer when enabled is false', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: AppSkeleton(
              enabled: false,
              child: Text('Conteúdo carregado'),
            ),
          ),
        ),
      );
      await tester.pump();

      final scope = Skeletonizer.maybeOf(
        tester.element(find.text('Conteúdo carregado')),
      );
      expect(scope, isNotNull);
      expect(scope!.enabled, isFalse);
      expect(find.text('Conteúdo carregado'), findsOneWidget);
    });
  });
}
