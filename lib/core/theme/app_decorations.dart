import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../extensions/context_extensions.dart';

/// Décorations réutilisables pour les widgets MemoirAI
/// 
/// Ces décorations requièrent un BuildContext pour s'adapter
/// automatiquement au thème actuel (dark/light).
abstract class AppDecorations {
  // ══════════════════════════════════════════════════════════════
  // GLASS CARD DECORATIONS
  // ══════════════════════════════════════════════════════════════
  
  /// Décoration de base pour les cartes glass
  static BoxDecoration glassCard(BuildContext context) => BoxDecoration(
    color: context.glassWhite,
    borderRadius: AppRadius.largeBorderRadius,
    border: Border.all(
      color: context.glassBorder,
      width: 1,
    ),
  );
  
  /// Décoration glass avec plus d'opacité
  static BoxDecoration glassCardElevated(BuildContext context) => BoxDecoration(
    color: context.backgroundElevated.withValues(alpha: 0.6),
    borderRadius: AppRadius.largeBorderRadius,
    border: Border.all(
      color: context.glassBorder,
      width: 1,
    ),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha: 0.2),
        blurRadius: 20,
        offset: const Offset(0, 10),
      ),
    ],
  );
  
  // ══════════════════════════════════════════════════════════════
  // GRADIENT DECORATIONS
  // ══════════════════════════════════════════════════════════════
  
  /// Décoration avec gradient primaire
  static BoxDecoration primaryGradientCard(BuildContext context) => BoxDecoration(
    gradient: context.primaryGradient,
    borderRadius: AppRadius.largeBorderRadius,
    boxShadow: [
      BoxShadow(
        color: context.primaryPurple.withValues(alpha: 0.3),
        blurRadius: 20,
        offset: const Offset(0, 10),
      ),
    ],
  );
  
  /// Décoration avec gradient accent (coral)
  static BoxDecoration accentGradientCard(BuildContext context) => BoxDecoration(
    gradient: context.accentGradient,
    borderRadius: AppRadius.largeBorderRadius,
    boxShadow: [
      BoxShadow(
        color: context.accentCoral.withValues(alpha: 0.3),
        blurRadius: 20,
        offset: const Offset(0, 10),
      ),
    ],
  );
  
  // ══════════════════════════════════════════════════════════════
  // INPUT DECORATIONS
  // ══════════════════════════════════════════════════════════════
  
  /// Décoration pour les champs de texte
  static InputDecoration textFieldDecoration(
    BuildContext context, {
    String? hintText,
    Widget? prefixIcon,
    Widget? suffixIcon,
  }) => InputDecoration(
    hintText: hintText,
    hintStyle: TextStyle(color: context.textTertiary),
    prefixIcon: prefixIcon,
    suffixIcon: suffixIcon,
    filled: true,
    fillColor: context.surface,
    contentPadding: const EdgeInsets.symmetric(
      horizontal: AppSpacing.md,
      vertical: AppSpacing.md,
    ),
    border: OutlineInputBorder(
      borderRadius: AppRadius.mediumBorderRadius,
      borderSide: BorderSide.none,
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: AppRadius.mediumBorderRadius,
      borderSide: BorderSide(
        color: context.glassBorder,
        width: 1,
      ),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: AppRadius.mediumBorderRadius,
      borderSide: BorderSide(
        color: context.primaryPurple,
        width: 2,
      ),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: AppRadius.mediumBorderRadius,
      borderSide: BorderSide(
        color: context.error,
        width: 1,
      ),
    ),
  );
  
  // ══════════════════════════════════════════════════════════════
  // SHADOWS (static, same for both themes)
  // ══════════════════════════════════════════════════════════════
  
  /// Ombre légère
  static List<BoxShadow> get lightShadow => [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.1),
      blurRadius: 10,
      offset: const Offset(0, 4),
    ),
  ];
  
  /// Ombre moyenne
  static List<BoxShadow> get mediumShadow => [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.15),
      blurRadius: 20,
      offset: const Offset(0, 8),
    ),
  ];
  
  /// Ombre forte
  static List<BoxShadow> get heavyShadow => [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.25),
      blurRadius: 30,
      offset: const Offset(0, 15),
    ),
  ];
  
  /// Ombre colorée (glow effect)
  static List<BoxShadow> glowShadow(Color color) => [
    BoxShadow(
      color: color.withValues(alpha: 0.4),
      blurRadius: 20,
      spreadRadius: -5,
      offset: const Offset(0, 10),
    ),
  ];
}
