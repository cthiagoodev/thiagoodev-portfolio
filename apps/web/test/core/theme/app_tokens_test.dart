import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';

void main() {
  group('AppThemeExtension', () {
    const baseExtension = AppThemeExtension(
      accentAmber: Color(0xFFFFB300),
      onSurfaceMuted: Color(0xFF888888),
      success: Color(0xFF00C853),
      monoSm: TextStyle(fontSize: 12),
      monoXs: TextStyle(fontSize: 10),
    );

    test('copyWith updates provided fields and keeps others', () {
      const updatedAmber = Color(0xFFFFD54F);
      const updatedMonoSm = TextStyle(fontSize: 14);

      final result = baseExtension.copyWith(
        accentAmber: updatedAmber,
        monoSm: updatedMonoSm,
      );

      expect(result.accentAmber, updatedAmber);
      expect(result.onSurfaceMuted, baseExtension.onSurfaceMuted);
      expect(result.success, baseExtension.success);
      expect(result.monoSm, updatedMonoSm);
      expect(result.monoXs, baseExtension.monoXs);
    });

    test('lerp returns this when other is null or different type', () {
      final resultNull = baseExtension.lerp(null, 0.5);

      expect(identical(resultNull, baseExtension), isTrue);
    });

    test('lerp interpolates colors and text styles with another instance', () {
      const targetExtension = AppThemeExtension(
        accentAmber: Color(0xFF000000),
        onSurfaceMuted: Color(0xFFFFFFFF),
        success: Color(0xFF000000),
        monoSm: TextStyle(fontSize: 16),
        monoXs: TextStyle(fontSize: 14),
      );

      final result = baseExtension.lerp(targetExtension, 0.5);

      expect(
        result.accentAmber,
        Color.lerp(baseExtension.accentAmber, targetExtension.accentAmber, 0.5),
      );
      expect(result.monoSm.fontSize, 14);
      expect(result.monoXs.fontSize, 12);
    });
  });
}
