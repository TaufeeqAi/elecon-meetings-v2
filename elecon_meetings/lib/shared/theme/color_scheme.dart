// lib/shared/theme/color_schemes.dart

import 'package:flutter/material.dart';

class AppColorSchemes {
  // Elecon Brand Colors
  static const Color _brandPrimary = Color(0xFF1E3A8A); // Deep Blue
  static const Color _brandSecondary = Color(0xFF059669); // Emerald
  static const Color _brandAccent = Color(0xFFF59E0B); // Amber
  static const Color _brandError = Color(0xFFDC2626); // Red

  static const ColorScheme lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: _brandPrimary,
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFDBE2FF),
    onPrimaryContainer: Color(0xFF001847),
    secondary: _brandSecondary,
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFB8F5D1),
    onSecondaryContainer: Color(0xFF002114),
    tertiary: _brandAccent,
    onTertiary: Color(0xFFFFFFFF),
    tertiaryContainer: Color(0xFFFFE5A8),
    onTertiaryContainer: Color(0xFF261900),
    error: _brandError,
    onError: Color(0xFFFFFFFF),
    errorContainer: Color(0xFFFFDAD6),
    onErrorContainer: Color(0xFF410002),
    outline: Color(0xFF757780),
    surface: Color(0xFFFEFBFF),
    onSurface: Color(0xFF1B1B1F),
    surfaceContainerHighest: Color(0xFFE4E1EC),
    onSurfaceVariant: Color(0xFF46464F),
    inverseSurface: Color(0xFF313033),
    onInverseSurface: Color(0xFFF3F0F4),
    inversePrimary: Color(0xFFB4C5FF),
    shadow: Color(0xFF000000),
    surfaceTint: _brandPrimary,
    outlineVariant: Color(0xFFC7C5D0),
    scrim: Color(0xFF000000),
  );

  static const ColorScheme darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFFB4C5FF),
    onPrimary: Color(0xFF001847),
    primaryContainer: Color(0xFF0B2E66),
    onPrimaryContainer: Color(0xFFDBE2FF),
    secondary: Color(0xFF9CD9B6),
    onSecondary: Color(0xFF003826),
    secondaryContainer: Color(0xFF00513A),
    onSecondaryContainer: Color(0xFFB8F5D1),
    tertiary: Color(0xFFE5C16F),
    onTertiary: Color(0xFF3F2E00),
    tertiaryContainer: Color(0xFF5A4300),
    onTertiaryContainer: Color(0xFFFFE5A8),
    error: Color(0xFFFFB4AB),
    onError: Color(0xFF690005),
    errorContainer: Color(0xFF93000A),
    onErrorContainer: Color(0xFFFFDAD6),
    outline: Color(0xFF918F99),
    surface: Color(0xFF101014),
    onSurface: Color(0xFFE6E0E9),
    surfaceContainerHighest: Color(0xFF46464F),
    onSurfaceVariant: Color(0xFFC7C5D0),
    inverseSurface: Color(0xFFE6E0E9),
    onInverseSurface: Color(0xFF313033),
    inversePrimary: _brandPrimary,
    shadow: Color(0xFF000000),
    surfaceTint: Color(0xFFB4C5FF),
    outlineVariant: Color(0xFF46464F),
    scrim: Color(0xFF000000),
  );

  static ColorScheme get lightColorScheme => lightScheme;
  static ColorScheme get darkColorScheme => darkScheme;

  // Glass effect colors
  static Color glassBackground(bool isDark) => isDark
      ? const Color(0xFF1A1A1A).withValues(alpha: 0.8)
      : const Color(0xFFFFFFFF).withValues(alpha: 0.8);

  static Color glassBorder(bool isDark) =>
      isDark ? Colors.white.withValues(alpha: 0.1) : Colors.black.withValues(alpha: 0.1);

  // Gradient colors for special effects
  static const List<Color> primaryGradient = [
    Color(0xFF1E3A8A),
    Color(0xFF3B82F6),
  ];

  static const List<Color> secondaryGradient = [
    Color(0xFF059669),
    Color(0xFF10B981),
  ];

  static const List<Color> accentGradient = [
    Color(0xFFF59E0B),
    Color(0xFFFBBF24),
  ];

  // Status colors
  static const Color statusSuccess = Color(0xFF10B981);
  static const Color statusWarning = Color(0xFFF59E0B);
  static const Color statusError = Color(0xFFEF4444);
  static const Color statusInfo = Color(0xFF3B82F6);

  // Meeting status colors
  static const Color meetingScheduled = Color(0xFF6B7280);
  static const Color meetingInProgress = Color(0xFF10B981);
  static const Color meetingCompleted = Color(0xFF3B82F6);
  static const Color meetingCancelled = Color(0xFFEF4444);

  // Chart colors
  static const List<Color> chartColors = [
    Color(0xFF3B82F6), // Blue
    Color(0xFF10B981), // Emerald
    Color(0xFFF59E0B), // Amber
    Color(0xFFEF4444), // Red
    Color(0xFF8B5CF6), // Purple
    Color(0xFFEC4899), // Pink
    Color(0xFF06B6D4), // Cyan
    Color(0xFF84CC16), // Lime
  ];
}
