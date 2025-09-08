// lib/shared/theme/component_themes.dart (continued - button themes)
import 'package:flutter/material.dart';
import 'color_scheme.dart';

class ComponentThemes {
  // Elevated Button Themes
  static ElevatedButtonThemeData lightElevatedButtonTheme =
      ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColorSchemes.lightColorScheme.primary,
      foregroundColor: AppColorSchemes.lightColorScheme.onPrimary,
      elevation: 2,
      shadowColor: AppColorSchemes.lightColorScheme.shadow.withValues(alpha: 0.3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      minimumSize: const Size(88, 48),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      textStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
      ),
    ).copyWith(
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return AppColorSchemes.lightColorScheme.onSurface.withValues(
            alpha: 0.12,
          );
        }
        if (states.contains(WidgetState.pressed)) {
          return AppColorSchemes.lightColorScheme.primary.withValues(alpha: 0.8);
        }
        return AppColorSchemes.lightColorScheme.primary;
      }),
      elevation: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) return 0;
        if (states.contains(WidgetState.pressed)) return 4;
        if (states.contains(WidgetState.hovered)) return 6;
        return 2;
      }),
    ),
  );

  static ElevatedButtonThemeData darkElevatedButtonTheme =
      ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColorSchemes.darkColorScheme.primary,
      foregroundColor: AppColorSchemes.darkColorScheme.onPrimary,
      elevation: 2,
      shadowColor: AppColorSchemes.darkColorScheme.shadow.withValues(alpha: 0.3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      minimumSize: const Size(88, 48),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      textStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
      ),
    ).copyWith(
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return AppColorSchemes.darkColorScheme.onSurface.withValues(
            alpha: 0.12,
          );
        }
        if (states.contains(WidgetState.pressed)) {
          return AppColorSchemes.darkColorScheme.primary.withValues(alpha: 0.8);
        }
        return AppColorSchemes.darkColorScheme.primary;
      }),
      elevation: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) return 0;
        if (states.contains(WidgetState.pressed)) return 4;
        if (states.contains(WidgetState.hovered)) return 6;
        return 2;
      }),
    ),
  );

  // Text Button Themes
  static TextButtonThemeData lightTextButtonTheme = TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: AppColorSchemes.lightColorScheme.primary,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      textStyle: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
      ),
    ).copyWith(
      foregroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return AppColorSchemes.lightColorScheme.onSurface.withValues(alpha: 0.38);
        }
        return AppColorSchemes.lightColorScheme.primary;
      }),
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.pressed)) {
          return AppColorSchemes.lightColorScheme.primary.withValues(alpha: 0.1);
        }
        if (states.contains(WidgetState.hovered)) {
          return AppColorSchemes.lightColorScheme.primary.withValues(alpha: 0.05);
        }
        return Colors.transparent;
      }),
    ),
  );

  static TextButtonThemeData darkTextButtonTheme = TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: AppColorSchemes.darkColorScheme.primary,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      textStyle: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
      ),
    ).copyWith(
      foregroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return AppColorSchemes.darkColorScheme.onSurface.withValues(alpha: 0.38);
        }
        return AppColorSchemes.darkColorScheme.primary;
      }),
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.pressed)) {
          return AppColorSchemes.darkColorScheme.primary.withValues(alpha: 0.1);
        }
        if (states.contains(WidgetState.hovered)) {
          return AppColorSchemes.darkColorScheme.primary.withValues(alpha: 0.05);
        }
        return Colors.transparent;
      }),
    ),
  );

  // Outlined Button Themes
  static OutlinedButtonThemeData lightOutlinedButtonTheme =
      OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: AppColorSchemes.lightColorScheme.primary,
      side: BorderSide(
        color: AppColorSchemes.lightColorScheme.outline,
        width: 1,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      minimumSize: const Size(88, 48),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      textStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
      ),
    ).copyWith(
      foregroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return AppColorSchemes.lightColorScheme.onSurface.withValues(alpha: 0.38);
        }
        return AppColorSchemes.lightColorScheme.primary;
      }),
      side: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return BorderSide(
            color: AppColorSchemes.lightColorScheme.onSurface.withValues(
              alpha: 0.12,
            ),
          );
        }
        if (states.contains(WidgetState.pressed)) {
          return BorderSide(
            color: AppColorSchemes.lightColorScheme.primary,
            width: 2,
          );
        }
        return BorderSide(color: AppColorSchemes.lightColorScheme.outline);
      }),
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.pressed)) {
          return AppColorSchemes.lightColorScheme.primary.withValues(alpha: 0.1);
        }
        if (states.contains(WidgetState.hovered)) {
          return AppColorSchemes.lightColorScheme.primary.withValues(alpha: 0.05);
        }
        return Colors.transparent;
      }),
    ),
  );

  static OutlinedButtonThemeData darkOutlinedButtonTheme =
      OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: AppColorSchemes.darkColorScheme.primary,
      side: BorderSide(
        color: AppColorSchemes.darkColorScheme.outline,
        width: 1,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      minimumSize: const Size(88, 48),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      textStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
      ),
    ).copyWith(
      foregroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return AppColorSchemes.darkColorScheme.onSurface.withValues(alpha: 0.38);
        }
        return AppColorSchemes.darkColorScheme.primary;
      }),
      side: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return BorderSide(
            color: AppColorSchemes.darkColorScheme.onSurface.withValues(
              alpha: 0.12,
            ),
          );
        }
        if (states.contains(WidgetState.pressed)) {
          return BorderSide(
            color: AppColorSchemes.darkColorScheme.primary,
            width: 2,
          );
        }
        return BorderSide(color: AppColorSchemes.darkColorScheme.outline);
      }),
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.pressed)) {
          return AppColorSchemes.darkColorScheme.primary.withValues(alpha: 0.1);
        }
        if (states.contains(WidgetState.hovered)) {
          return AppColorSchemes.darkColorScheme.primary.withValues(alpha: 0.05);
        }
        return Colors.transparent;
      }),
    ),
  );

  // Input Decoration Themes (continued from component_themes.dart in PDF)
  static InputDecorationTheme lightInputDecorationTheme = InputDecorationTheme(
    filled: true,
    fillColor: AppColorSchemes.lightColorScheme.surfaceContainerHighest
        .withValues(alpha: 0.3),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(
        color: AppColorSchemes.lightColorScheme.outline,
        width: 1,
      ),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(
        color: AppColorSchemes.lightColorScheme.outline,
        width: 1,
      ),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(
        color: AppColorSchemes.lightColorScheme.primary,
        width: 2,
      ),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(
        color: AppColorSchemes.lightColorScheme.error,
        width: 1,
      ),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(
        color: AppColorSchemes.lightColorScheme.error,
        width: 2,
      ),
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    hintStyle: TextStyle(
      color: AppColorSchemes.lightColorScheme.onSurfaceVariant,
      fontSize: 16,
      fontWeight: FontWeight.w400,
    ),
    labelStyle: TextStyle(
      color: AppColorSchemes.lightColorScheme.onSurface,
      fontSize: 16,
      fontWeight: FontWeight.w400,
    ),
    floatingLabelStyle: TextStyle(
      color: AppColorSchemes.lightColorScheme.primary,
      fontSize: 12,
      fontWeight: FontWeight.w500,
    ),
    prefixIconColor: AppColorSchemes.lightColorScheme.onSurfaceVariant,
    suffixIconColor: AppColorSchemes.lightColorScheme.onSurfaceVariant,
  );

  static InputDecorationTheme darkInputDecorationTheme = InputDecorationTheme(
    filled: true,
    fillColor: AppColorSchemes.darkColorScheme.surfaceContainerHighest
        .withValues(alpha: 0.3),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(
        color: AppColorSchemes.darkColorScheme.outline,
        width: 1,
      ),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(
        color: AppColorSchemes.darkColorScheme.outline,
        width: 1,
      ),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(
        color: AppColorSchemes.darkColorScheme.primary,
        width: 2,
      ),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(
        color: AppColorSchemes.darkColorScheme.error,
        width: 1,
      ),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(
        color: AppColorSchemes.darkColorScheme.error,
        width: 2,
      ),
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    hintStyle: TextStyle(
      color: AppColorSchemes.darkColorScheme.onSurfaceVariant,
      fontSize: 16,
      fontWeight: FontWeight.w400,
    ),
    labelStyle: TextStyle(
      color: AppColorSchemes.darkColorScheme.onSurface,
      fontSize: 16,
      fontWeight: FontWeight.w400,
    ),
    floatingLabelStyle: TextStyle(
      color: AppColorSchemes.darkColorScheme.primary,
      fontSize: 12,
      fontWeight: FontWeight.w500,
    ),
    prefixIconColor: AppColorSchemes.darkColorScheme.onSurfaceVariant,
    suffixIconColor: AppColorSchemes.darkColorScheme.onSurfaceVariant,
  );
}