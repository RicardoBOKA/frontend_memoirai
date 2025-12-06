import 'package:flutter/material.dart';

/// Palette de couleurs MemoirAI - Modern Gradient Theme
/// Supporte les modes Dark et Light
///
/// IMPORTANT: Pour obtenir des couleurs adaptatives au thème,
/// utilisez les extensions `context.xxx` dans `context_extensions.dart`
/// au lieu d'utiliser directement ces constantes.
abstract class AppColors {
  // ══════════════════════════════════════════════════════════════
  // PRIMARY GRADIENT COLORS (Shared across themes)
  // ══════════════════════════════════════════════════════════════
  
  /// Deep Purple - Primary gradient start
  static const Color primaryPurple = Color(0xFF6366F1);
  
  /// Electric Blue - Primary gradient end
  static const Color primaryBlue = Color(0xFF3B82F6);
  
  /// Vibrant Cyan - Secondary accent
  static const Color accentCyan = Color(0xFF06B6D4);
  
  /// Coral - CTA / Important actions
  static const Color accentCoral = Color(0xFFFF6B6B);
  
  /// Warm Orange - Secondary CTA
  static const Color accentOrange = Color(0xFFF97316);
  
  // ══════════════════════════════════════════════════════════════
  // DARK MODE COLORS
  // ══════════════════════════════════════════════════════════════
  
  /// Main dark background
  static const Color backgroundDark = Color(0xFF0F0F23);
  
  /// Slightly lighter background for cards (dark mode)
  static const Color backgroundElevatedDark = Color(0xFF1A1A2E);
  
  /// Surface color for interactive elements (dark mode)
  static const Color surfaceDark = Color(0xFF16213E);
  
  /// Glass effect base color (dark mode)
  static const Color glassWhiteDark = Color(0x0DFFFFFF); // 5% white
  static const Color glassBorderDark = Color(0x1AFFFFFF); // 10% white
  
  /// Text colors (dark mode)
  static const Color textPrimaryDark = Color(0xFFF8FAFC);
  static const Color textSecondaryDark = Color(0xFFCBD5E1);
  static const Color textTertiaryDark = Color(0xFF64748B);
  static const Color textDisabledDark = Color(0xFF475569);
  
  // ══════════════════════════════════════════════════════════════
  // LIGHT MODE COLORS
  // ══════════════════════════════════════════════════════════════
  
  /// Main light background
  static const Color backgroundLight = Color(0xFFF8FAFC);
  
  /// Slightly darker background for cards (light mode)
  static const Color backgroundElevatedLight = Color(0xFFFFFFFF);
  
  /// Surface color for interactive elements (light mode)
  static const Color surfaceLight = Color(0xFFF1F5F9);
  
  /// Glass effect base color (light mode)
  static const Color glassWhiteLight = Color(0x0D000000); // 5% black
  static const Color glassBorderLight = Color(0x1A000000); // 10% black
  
  /// Text colors (light mode)
  static const Color textPrimaryLight = Color(0xFF0F172A);
  static const Color textSecondaryLight = Color(0xFF475569);
  static const Color textTertiaryLight = Color(0xFF94A3B8);
  static const Color textDisabledLight = Color(0xFFCBD5E1);
  
  // ══════════════════════════════════════════════════════════════
  // SEMANTIC COLORS (shared across themes)
  // ══════════════════════════════════════════════════════════════
  
  /// Success state
  static const Color success = Color(0xFF22C55E);
  
  /// Warning state
  static const Color warning = Color(0xFFFBBF24);
  
  /// Error state
  static const Color error = Color(0xFFEF4444);
  
  /// Info state
  static const Color info = Color(0xFF3B82F6);
  
  // ══════════════════════════════════════════════════════════════
  // GRADIENTS (shared across themes)
  // ══════════════════════════════════════════════════════════════
  
  /// Primary gradient (purple to blue)
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryPurple, primaryBlue],
  );
  
  /// Background gradient (dark mode)
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF1A1A2E),
      backgroundDark,
      Color(0xFF0A0A1A),
    ],
    stops: [0.0, 0.5, 1.0],
  );
  
  /// Accent gradient (coral to orange)
  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [accentCoral, accentOrange],
  );
  
  /// Cyan gradient (for special elements)
  static const LinearGradient cyanGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [accentCyan, primaryBlue],
  );
  
  /// Shimmer/glow gradient for animations
  static const LinearGradient shimmerGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0x00FFFFFF),
      Color(0x1AFFFFFF),
      Color(0x00FFFFFF),
    ],
  );
  
  // ══════════════════════════════════════════════════════════════
  // LIGHT MODE GRADIENTS
  // ══════════════════════════════════════════════════════════════
  
  /// Background gradient (light mode)
  static const LinearGradient backgroundGradientLight = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFFFFFFFF),
      backgroundLight,
      Color(0xFFE2E8F0),
    ],
    stops: [0.0, 0.5, 1.0],
  );
  
  // ══════════════════════════════════════════════════════════════
  // GRADIENT BORDERS
  // ══════════════════════════════════════════════════════════════
  
  /// Returns a gradient border for glass cards (dark mode)
  static LinearGradient get glassBorderGradient => const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0x33FFFFFF), // 20% white
      Color(0x0DFFFFFF), // 5% white
    ],
  );
  
  /// Returns a gradient border for glass cards (light mode)
  static LinearGradient get glassBorderGradientLight => const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0x33000000), // 20% black
      Color(0x0D000000), // 5% black
    ],
  );
}
