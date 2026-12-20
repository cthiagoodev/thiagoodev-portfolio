import 'package:material_ui/material_ui.dart';

abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;
  static const double section = 72;
  static const double dockClearance = 64;
}

abstract final class AppRadius {
  static const double sm = 3;
  static const double md = 4;
  static const double lg = 6;
  static const double xl = 8;
}

class AppThemeExtension extends ThemeExtension<AppThemeExtension> {
  final Color accentAmber;
  final Color onSurfaceMuted;
  final Color success;
  final TextStyle monoSm;
  final TextStyle monoXs;

  const AppThemeExtension({
    required this.accentAmber,
    required this.onSurfaceMuted,
    required this.success,
    required this.monoSm,
    required this.monoXs,
  });

  @override
  AppThemeExtension copyWith({
    Color? accentAmber,
    Color? onSurfaceMuted,
    Color? success,
    TextStyle? monoSm,
    TextStyle? monoXs,
  }) {
    return AppThemeExtension(
      accentAmber: accentAmber ?? this.accentAmber,
      onSurfaceMuted: onSurfaceMuted ?? this.onSurfaceMuted,
      success: success ?? this.success,
      monoSm: monoSm ?? this.monoSm,
      monoXs: monoXs ?? this.monoXs,
    );
  }

  @override
  AppThemeExtension lerp(
    covariant ThemeExtension<AppThemeExtension>? other,
    double t,
  ) {
    if (other is! AppThemeExtension) {
      return this;
    }

    return AppThemeExtension(
      accentAmber: Color.lerp(accentAmber, other.accentAmber, t) ?? accentAmber,
      onSurfaceMuted:
          Color.lerp(onSurfaceMuted, other.onSurfaceMuted, t) ?? onSurfaceMuted,
      success: Color.lerp(success, other.success, t) ?? success,
      monoSm: TextStyle.lerp(monoSm, other.monoSm, t) ?? monoSm,
      monoXs: TextStyle.lerp(monoXs, other.monoXs, t) ?? monoXs,
    );
  }
}
