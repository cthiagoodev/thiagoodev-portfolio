import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_web/core/theme/app_tokens.dart';

abstract final class AppTheme {
  static const Color _accentAmber = Color(0xFFD96B3A);

  static ThemeData get dark {
    const colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xFFEAE4D7),
      onPrimary: Color(0xFF12100E),
      secondary: Color(0xFF221E1A),
      onSecondary: Color(0xFFEAE4D7),
      tertiary: _accentAmber,
      onTertiary: Color(0xFF12100E),
      error: Color(0xFFFCA5A5),
      onError: Color(0xFF12100E),
      surface: Color(0xFF12100E),
      surfaceContainerLow: Color(0xFF15120F),
      surfaceContainer: Color(0xFF1A1714),
      surfaceContainerHigh: Color(0xFF221E1A),
      onSurface: Color(0xFFEAE4D7),
      onSurfaceVariant: Color(0xFF9C9284),
      outline: Color(0xFF463E36),
      outlineVariant: Color(0xFF2C2722),
    );

    final textTheme = _buildTextTheme(colorScheme);
    final extension = AppThemeExtension(
      accentAmber: _accentAmber,
      onSurfaceMuted: const Color(0xFF91887C),
      success: const Color(0xFF6EE7B7),
      monoSm: GoogleFonts.ibmPlexMono(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        height: 18 / 13,
        letterSpacing: 0,
        color: colorScheme.onSurfaceVariant,
      ),
      monoXs: GoogleFonts.ibmPlexMono(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        height: 16 / 12,
        letterSpacing: 0.2,
        color: const Color(0xFF91887C),
      ),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      textTheme: textTheme,
      dividerTheme: DividerThemeData(
        color: colorScheme.outlineVariant,
        thickness: 1,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.sm),
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: colorScheme.surfaceContainer,
          foregroundColor: colorScheme.onSurface,
          side: BorderSide(color: colorScheme.outlineVariant),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.sm),
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colorScheme.onSurfaceVariant,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.sm),
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: colorScheme.onSurfaceVariant,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.sm),
          ),
        ),
      ),
      cardTheme: CardThemeData(
        color: colorScheme.surfaceContainer,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),
      extensions: [extension],
    );
  }

  static TextTheme _buildTextTheme(ColorScheme colorScheme) {
    return TextTheme(
      displaySmall: GoogleFonts.lora(
        fontSize: 40,
        fontWeight: FontWeight.w600,
        height: 48 / 40,
        letterSpacing: -0.5,
        color: colorScheme.onSurface,
      ),
      headlineMedium: GoogleFonts.lora(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        height: 36 / 28,
        letterSpacing: -0.3,
        color: colorScheme.onSurface,
      ),
      titleLarge: GoogleFonts.lora(
        fontSize: 21,
        fontWeight: FontWeight.w600,
        height: 28 / 21,
        letterSpacing: -0.2,
        color: colorScheme.onSurface,
      ),
      titleMedium: GoogleFonts.dmSans(
        fontSize: 17,
        fontWeight: FontWeight.w500,
        height: 24 / 17,
        letterSpacing: 0,
        color: colorScheme.onSurface,
      ),
      titleSmall: GoogleFonts.dmSans(
        fontSize: 15,
        fontWeight: FontWeight.w500,
        height: 22 / 15,
        letterSpacing: 0,
        color: colorScheme.onSurface,
      ),
      bodyLarge: GoogleFonts.dmSans(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 26 / 16,
        letterSpacing: 0,
        color: colorScheme.onSurface,
      ),
      bodyMedium: GoogleFonts.dmSans(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        height: 24 / 15,
        letterSpacing: 0,
        color: colorScheme.onSurface,
      ),
      bodySmall: GoogleFonts.dmSans(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 21 / 14,
        letterSpacing: 0,
        color: colorScheme.onSurfaceVariant,
      ),
      labelLarge: GoogleFonts.dmSans(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        height: 18 / 13,
        letterSpacing: 0,
        color: colorScheme.onSurface,
      ),
      labelMedium: GoogleFonts.dmSans(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        height: 16 / 12,
        letterSpacing: 0.2,
        color: colorScheme.onSurface,
      ),
      labelSmall: GoogleFonts.ibmPlexMono(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        height: 16 / 12,
        letterSpacing: 0.2,
        color: colorScheme.onSurfaceVariant,
      ),
    );
  }
}
