import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Retro color palette
class RetroColors {
  static const cream = Color(0xFFFFF8F0);
  static const peach = Color(0xFFFFD4C4);
  static const mint = Color(0xFFC4E8D4);
  static const lavender = Color(0xFFE4D4F4);
  static const orange = Color(0xFFFF9B7C);
  static const blue = Color(0xFFC4D4F4);
  static const text = Color(0xFF2D2D2D);
  static const gray = Color(0xFF9B9B9B);
  static const surface = Color(0xFFFFFFFF);
}

// Retro theme configuration
class RetroTheme {
  static ThemeData get theme {
    return ThemeData(
      scaffoldBackgroundColor: RetroColors.cream,
      fontFamily: 'VT323',
      colorScheme: ColorScheme.light(
        primary: RetroColors.orange,
        secondary: RetroColors.mint,
        surface: RetroColors.surface,
        error: Colors.red,
      ),
      textTheme: TextTheme(
        // Headings - Press Start 2P
        displayLarge:
            GoogleFonts.pressStart2p(
              fontSize: 32,
              color: RetroColors.text,
              height: 1.2,
            ).copyWith(
              fontFamilyFallback: [
                'sans-serif',
                'Apple Color Emoji',
                'Segoe UI Emoji',
                'Segoe UI Symbol',
                'Noto Color Emoji',
              ],
            ),
        displayMedium:
            GoogleFonts.pressStart2p(
              fontSize: 24,
              color: RetroColors.text,
              height: 1.2,
            ).copyWith(
              fontFamilyFallback: [
                'sans-serif',
                'Apple Color Emoji',
                'Segoe UI Emoji',
                'Segoe UI Symbol',
                'Noto Color Emoji',
              ],
            ),
        displaySmall:
            GoogleFonts.pressStart2p(
              fontSize: 20,
              color: RetroColors.text,
              height: 1.2,
            ).copyWith(
              fontFamilyFallback: [
                'sans-serif',
                'Apple Color Emoji',
                'Segoe UI Emoji',
                'Segoe UI Symbol',
                'Noto Color Emoji',
              ],
            ),
        headlineLarge:
            GoogleFonts.pressStart2p(
              fontSize: 18,
              color: RetroColors.text,
              height: 1.2,
            ).copyWith(
              fontFamilyFallback: [
                'sans-serif',
                'Apple Color Emoji',
                'Segoe UI Emoji',
                'Segoe UI Symbol',
                'Noto Color Emoji',
              ],
            ),
        headlineMedium:
            GoogleFonts.pressStart2p(
              fontSize: 16,
              color: RetroColors.text,
              height: 1.2,
            ).copyWith(
              fontFamilyFallback: [
                'sans-serif',
                'Apple Color Emoji',
                'Segoe UI Emoji',
                'Segoe UI Symbol',
                'Noto Color Emoji',
              ],
            ),
        headlineSmall:
            GoogleFonts.pressStart2p(
              fontSize: 14,
              color: RetroColors.text,
              height: 1.2,
            ).copyWith(
              fontFamilyFallback: [
                'sans-serif',
                'Apple Color Emoji',
                'Segoe UI Emoji',
                'Segoe UI Symbol',
                'Noto Color Emoji',
              ],
            ),
        titleLarge:
            GoogleFonts.pressStart2p(
              fontSize: 12,
              color: RetroColors.text,
              height: 1.2,
            ).copyWith(
              fontFamilyFallback: [
                'sans-serif',
                'Apple Color Emoji',
                'Segoe UI Emoji',
                'Segoe UI Symbol',
                'Noto Color Emoji',
              ],
            ),
        titleMedium:
            GoogleFonts.pressStart2p(
              fontSize: 10,
              color: RetroColors.text,
              height: 1.2,
            ).copyWith(
              fontFamilyFallback: [
                'sans-serif',
                'Apple Color Emoji',
                'Segoe UI Emoji',
                'Segoe UI Symbol',
                'Noto Color Emoji',
              ],
            ),
        titleSmall:
            GoogleFonts.pressStart2p(
              fontSize: 8,
              color: RetroColors.text,
              height: 1.2,
            ).copyWith(
              fontFamilyFallback: [
                'sans-serif',
                'Apple Color Emoji',
                'Segoe UI Emoji',
                'Segoe UI Symbol',
                'Noto Color Emoji',
              ],
            ),
        // Body text - VT323
        bodyLarge:
            GoogleFonts.vt323(
              fontSize: 24,
              color: RetroColors.text,
              height: 1.2,
            ).copyWith(
              fontFamilyFallback: [
                'sans-serif',
                'Apple Color Emoji',
                'Segoe UI Emoji',
                'Segoe UI Symbol',
                'Noto Color Emoji',
              ],
            ),
        bodyMedium:
            GoogleFonts.vt323(
              fontSize: 20,
              color: RetroColors.text,
              height: 1.2,
            ).copyWith(
              fontFamilyFallback: [
                'sans-serif',
                'Apple Color Emoji',
                'Segoe UI Emoji',
                'Segoe UI Symbol',
                'Noto Color Emoji',
              ],
            ),
        bodySmall:
            GoogleFonts.vt323(
              fontSize: 18,
              color: RetroColors.text,
              height: 1.2,
            ).copyWith(
              fontFamilyFallback: [
                'sans-serif',
                'Apple Color Emoji',
                'Segoe UI Emoji',
                'Segoe UI Symbol',
                'Noto Color Emoji',
              ],
            ),
        labelLarge:
            GoogleFonts.vt323(
              fontSize: 16,
              color: RetroColors.text,
              height: 1.2,
            ).copyWith(
              fontFamilyFallback: [
                'sans-serif',
                'Apple Color Emoji',
                'Segoe UI Emoji',
                'Segoe UI Symbol',
                'Noto Color Emoji',
              ],
            ),
        labelMedium:
            GoogleFonts.vt323(
              fontSize: 14,
              color: RetroColors.text,
              height: 1.2,
            ).copyWith(
              fontFamilyFallback: [
                'sans-serif',
                'Apple Color Emoji',
                'Segoe UI Emoji',
                'Segoe UI Symbol',
                'Noto Color Emoji',
              ],
            ),
        labelSmall:
            GoogleFonts.vt323(
              fontSize: 12,
              color: RetroColors.text,
              height: 1.2,
            ).copyWith(
              fontFamilyFallback: [
                'sans-serif',
                'Apple Color Emoji',
                'Segoe UI Emoji',
                'Segoe UI Symbol',
                'Noto Color Emoji',
              ],
            ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.zero,
            side: BorderSide(color: Colors.black, width: 4),
          ),
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.zero,
          side: BorderSide(color: Colors.black, width: 4),
        ),
        color: RetroColors.surface,
      ),
    );
  }
}
