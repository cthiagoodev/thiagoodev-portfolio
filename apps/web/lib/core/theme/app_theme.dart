import 'package:material_ui/material_ui.dart';

abstract final class AppTheme {
  static ThemeData get light {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xFF18181B),
      onPrimary: Color(0xFFFAFAFA),
      secondary: Color(0xFFF4F4F5),
      onSecondary: Color(0xFF18181B),
      error: Color(0xFFDC2626),
      onError: Color(0xFFFFFFFF),
      surface: Color(0xFFFFFFFF),
      onSurface: Color(0xFF09090B),
      outline: Color(0xFFE4E4E7),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
    );
  }

  static ThemeData get dark {
    const colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xFFFAFAFA),
      onPrimary: Color(0xFF18181B),
      secondary: Color(0xFF27272A),
      onSecondary: Color(0xFFFAFAFA),
      error: Color(0xFFEF4444),
      onError: Color(0xFFFFFFFF),
      surface: Color(0xFF09090B),
      onSurface: Color(0xFFFAFAFA),
      outline: Color(0xFF27272A),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
    );
  }
}
