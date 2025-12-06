import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Typographie MemoirAI - Styles de texte cohérents
abstract class AppTypography {
  // ══════════════════════════════════════════════════════════════
  // BASE FONT FAMILIES
  // ══════════════════════════════════════════════════════════════
  
  /// Font principale pour les titres - Moderne et distinctive
  static String get headingFontFamily => GoogleFonts.spaceGrotesk().fontFamily!;
  
  /// Font pour le corps de texte - Lisible et élégante
  static String get bodyFontFamily => GoogleFonts.inter().fontFamily!;
  
  /// Font pour le texte narratif/histoire - Serif élégant
  static String get storyFontFamily => GoogleFonts.sourceSerif4().fontFamily!;
  
  // ══════════════════════════════════════════════════════════════
  // DISPLAY STYLES (Très grands titres)
  // ══════════════════════════════════════════════════════════════
  
  static TextStyle get displayLarge => GoogleFonts.spaceGrotesk(
    fontSize: 48,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimaryDark,
    letterSpacing: -1.5,
    height: 1.1,
  );
  
  static TextStyle get displayMedium => GoogleFonts.spaceGrotesk(
    fontSize: 36,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimaryDark,
    letterSpacing: -1.0,
    height: 1.2,
  );
  
  static TextStyle get displaySmall => GoogleFonts.spaceGrotesk(
    fontSize: 28,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimaryDark,
    letterSpacing: -0.5,
    height: 1.2,
  );
  
  // ══════════════════════════════════════════════════════════════
  // HEADLINE STYLES (Titres de sections)
  // ══════════════════════════════════════════════════════════════
  
  static TextStyle get headlineLarge => GoogleFonts.spaceGrotesk(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimaryDark,
    letterSpacing: -0.3,
    height: 1.3,
  );
  
  static TextStyle get headlineMedium => GoogleFonts.spaceGrotesk(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimaryDark,
    letterSpacing: -0.2,
    height: 1.3,
  );
  
  static TextStyle get headlineSmall => GoogleFonts.spaceGrotesk(
    fontSize: 18,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimaryDark,
    height: 1.4,
  );
  
  // ══════════════════════════════════════════════════════════════
  // TITLE STYLES (Titres d'éléments)
  // ══════════════════════════════════════════════════════════════
  
  static TextStyle get titleLarge => GoogleFonts.inter(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimaryDark,
    height: 1.4,
  );
  
  static TextStyle get titleMedium => GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimaryDark,
    height: 1.4,
  );
  
  static TextStyle get titleSmall => GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimaryDark,
    height: 1.4,
  );
  
  // ══════════════════════════════════════════════════════════════
  // BODY STYLES (Corps de texte)
  // ══════════════════════════════════════════════════════════════
  
  static TextStyle get bodyLarge => GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondaryDark,
    height: 1.6,
  );
  
  static TextStyle get bodyMedium => GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondaryDark,
    height: 1.5,
  );
  
  static TextStyle get bodySmall => GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textTertiaryDark,
    height: 1.5,
  );
  
  // ══════════════════════════════════════════════════════════════
  // LABEL STYLES (Labels, boutons)
  // ══════════════════════════════════════════════════════════════
  
  static TextStyle get labelLarge => GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimaryDark,
    letterSpacing: 0.5,
    height: 1.4,
  );
  
  static TextStyle get labelMedium => GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimaryDark,
    letterSpacing: 0.5,
    height: 1.4,
  );
  
  static TextStyle get labelSmall => GoogleFonts.inter(
    fontSize: 10,
    fontWeight: FontWeight.w600,
    color: AppColors.textTertiaryDark,
    letterSpacing: 0.5,
    height: 1.4,
  );
  
  // ══════════════════════════════════════════════════════════════
  // STORY STYLES (Pour le rendu des histoires générées)
  // ══════════════════════════════════════════════════════════════
  
  static TextStyle get storyTitle => GoogleFonts.sourceSerif4(
    fontSize: 28,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimaryDark,
    height: 1.3,
  );
  
  static TextStyle get storyBody => GoogleFonts.sourceSerif4(
    fontSize: 18,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondaryDark,
    height: 1.8,
    letterSpacing: 0.2,
  );
  
  static TextStyle get storyCaption => GoogleFonts.sourceSerif4(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    fontStyle: FontStyle.italic,
    color: AppColors.textTertiaryDark,
    height: 1.6,
  );
  
  // ══════════════════════════════════════════════════════════════
  // TEXT THEME FOR MATERIAL (Dark Mode)
  // ══════════════════════════════════════════════════════════════
  
  static TextTheme get textTheme => TextTheme(
    displayLarge: displayLarge,
    displayMedium: displayMedium,
    displaySmall: displaySmall,
    headlineLarge: headlineLarge,
    headlineMedium: headlineMedium,
    headlineSmall: headlineSmall,
    titleLarge: titleLarge,
    titleMedium: titleMedium,
    titleSmall: titleSmall,
    bodyLarge: bodyLarge,
    bodyMedium: bodyMedium,
    bodySmall: bodySmall,
    labelLarge: labelLarge,
    labelMedium: labelMedium,
    labelSmall: labelSmall,
  );
  
  // ══════════════════════════════════════════════════════════════
  // TEXT THEME FOR MATERIAL (Light Mode)
  // ══════════════════════════════════════════════════════════════
  
  static TextTheme get textThemeLight => TextTheme(
    displayLarge: displayLarge.copyWith(color: AppColors.textPrimaryLight),
    displayMedium: displayMedium.copyWith(color: AppColors.textPrimaryLight),
    displaySmall: displaySmall.copyWith(color: AppColors.textPrimaryLight),
    headlineLarge: headlineLarge.copyWith(color: AppColors.textPrimaryLight),
    headlineMedium: headlineMedium.copyWith(color: AppColors.textPrimaryLight),
    headlineSmall: headlineSmall.copyWith(color: AppColors.textPrimaryLight),
    titleLarge: titleLarge.copyWith(color: AppColors.textPrimaryLight),
    titleMedium: titleMedium.copyWith(color: AppColors.textPrimaryLight),
    titleSmall: titleSmall.copyWith(color: AppColors.textPrimaryLight),
    bodyLarge: bodyLarge.copyWith(color: AppColors.textSecondaryLight),
    bodyMedium: bodyMedium.copyWith(color: AppColors.textSecondaryLight),
    bodySmall: bodySmall.copyWith(color: AppColors.textTertiaryLight),
    labelLarge: labelLarge.copyWith(color: AppColors.textPrimaryLight),
    labelMedium: labelMedium.copyWith(color: AppColors.textPrimaryLight),
    labelSmall: labelSmall.copyWith(color: AppColors.textTertiaryLight),
  );
}
