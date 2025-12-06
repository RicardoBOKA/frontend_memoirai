import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import '../constants/app_constants.dart';

/// Extensions utiles sur BuildContext
extension ContextExtensions on BuildContext {
  // ══════════════════════════════════════════════════════════════
  // THEME MODE HELPERS
  // ══════════════════════════════════════════════════════════════
  
  /// Est-ce en dark mode ?
  bool get isDarkMode => theme.brightness == Brightness.dark;
  
  /// Est-ce en light mode ?
  bool get isLightMode => theme.brightness == Brightness.light;
  
  // ══════════════════════════════════════════════════════════════
  // THEME SHORTCUTS
  // ══════════════════════════════════════════════════════════════
  
  /// Accès rapide au ThemeData
  ThemeData get theme => Theme.of(this);
  
  /// Accès rapide au ColorScheme
  ColorScheme get colorScheme => theme.colorScheme;
  
  /// Accès rapide au TextTheme
  TextTheme get textTheme => theme.textTheme;
  
  // ══════════════════════════════════════════════════════════════
  // MEDIA QUERY SHORTCUTS
  // ══════════════════════════════════════════════════════════════
  
  /// Accès rapide au MediaQueryData
  MediaQueryData get mediaQuery => MediaQuery.of(this);
  
  /// Taille de l'écran
  Size get screenSize => mediaQuery.size;
  
  /// Largeur de l'écran
  double get screenWidth => screenSize.width;
  
  /// Hauteur de l'écran
  double get screenHeight => screenSize.height;
  
  /// Padding safe area
  EdgeInsets get safePadding => mediaQuery.padding;
  
  /// Bottom padding (pour bottom nav, etc.)
  double get bottomPadding => safePadding.bottom;
  
  /// Top padding (pour status bar)
  double get topPadding => safePadding.top;
  
  // ══════════════════════════════════════════════════════════════
  // RESPONSIVE HELPERS
  // ══════════════════════════════════════════════════════════════
  
  /// Est-ce un petit écran (mobile)
  bool get isSmallScreen => screenWidth < 600;
  
  /// Est-ce un écran moyen (tablette)
  bool get isMediumScreen => screenWidth >= 600 && screenWidth < 1200;
  
  /// Est-ce un grand écran (desktop)
  bool get isLargeScreen => screenWidth >= 1200;
  
  /// Est-ce en mode paysage
  bool get isLandscape => screenWidth > screenHeight;
  
  /// Est-ce en mode portrait
  bool get isPortrait => screenHeight > screenWidth;
  
  // ══════════════════════════════════════════════════════════════
  // NAVIGATION SHORTCUTS
  // ══════════════════════════════════════════════════════════════
  
  /// Ferme le clavier
  void hideKeyboard() {
    FocusScope.of(this).unfocus();
  }
  
  // NOTE: Use context.pop() from go_router for navigation
  // Removed custom pop to avoid conflict with GoRouterHelper.pop
  
  // ══════════════════════════════════════════════════════════════
  // SNACKBAR / FEEDBACK
  // ══════════════════════════════════════════════════════════════
  
  /// Affiche un snackbar
  void showSnackBar(String message, {Duration? duration, Color? backgroundColor}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: duration ?? const Duration(seconds: 3),
        backgroundColor: backgroundColor,
      ),
    );
  }
  
  /// Affiche un snackbar d'erreur
  void showErrorSnackBar(String message) {
    showSnackBar(message, backgroundColor: colorScheme.error);
  }
  
  /// Affiche un snackbar de succès
  void showSuccessSnackBar(String message) {
    showSnackBar(message, backgroundColor: AppColors.success);
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// ADAPTIVE COLORS EXTENSION
// ══════════════════════════════════════════════════════════════════════════════

/// Extension pour obtenir les couleurs adaptatives selon le thème
extension AdaptiveColors on BuildContext {
  // ══════════════════════════════════════════════════════════════
  // BACKGROUND COLORS
  // ══════════════════════════════════════════════════════════════
  
  /// Couleur de fond principale
  Color get backgroundColor => isDarkMode 
      ? AppColors.backgroundDark 
      : AppColors.backgroundLight;
  
  /// Couleur de fond élevée (cartes, etc.)
  Color get backgroundElevated => isDarkMode 
      ? AppColors.backgroundElevatedDark 
      : AppColors.backgroundElevatedLight;
  
  /// Couleur de surface (éléments interactifs)
  Color get surface => isDarkMode 
      ? AppColors.surfaceDark 
      : AppColors.surfaceLight;
  
  // ══════════════════════════════════════════════════════════════
  // TEXT COLORS
  // ══════════════════════════════════════════════════════════════
  
  /// Texte primaire (haute emphase)
  Color get textPrimary => isDarkMode 
      ? AppColors.textPrimaryDark 
      : AppColors.textPrimaryLight;
  
  /// Texte secondaire (emphase moyenne)
  Color get textSecondary => isDarkMode 
      ? AppColors.textSecondaryDark 
      : AppColors.textSecondaryLight;
  
  /// Texte tertiaire (basse emphase)
  Color get textTertiary => isDarkMode 
      ? AppColors.textTertiaryDark 
      : AppColors.textTertiaryLight;
  
  /// Texte désactivé
  Color get textDisabled => isDarkMode 
      ? AppColors.textDisabledDark 
      : AppColors.textDisabledLight;
  
  /// Texte sur gradient (toujours clair pour contraste)
  Color get textOnGradient => AppColors.textPrimaryDark;
  
  // ══════════════════════════════════════════════════════════════
  // GLASS EFFECT COLORS
  // ══════════════════════════════════════════════════════════════
  
  /// Couleur de base pour effet glass
  Color get glassWhite => isDarkMode 
      ? AppColors.glassWhiteDark 
      : AppColors.glassWhiteLight;
  
  /// Couleur de bordure glass
  Color get glassBorder => isDarkMode 
      ? AppColors.glassBorderDark 
      : AppColors.glassBorderLight;
  
  // ══════════════════════════════════════════════════════════════
  // PRIMARY & ACCENT COLORS (shared across themes)
  // ══════════════════════════════════════════════════════════════
  
  /// Couleur primaire purple
  Color get primaryPurple => AppColors.primaryPurple;
  
  /// Couleur primaire blue
  Color get primaryBlue => AppColors.primaryBlue;
  
  /// Accent cyan
  Color get accentCyan => AppColors.accentCyan;
  
  /// Accent coral
  Color get accentCoral => AppColors.accentCoral;
  
  /// Accent orange
  Color get accentOrange => AppColors.accentOrange;
  
  // ══════════════════════════════════════════════════════════════
  // SEMANTIC COLORS
  // ══════════════════════════════════════════════════════════════
  
  /// Couleur de succès
  Color get success => AppColors.success;
  
  /// Couleur d'avertissement
  Color get warning => AppColors.warning;
  
  /// Couleur d'erreur
  Color get error => AppColors.error;
  
  /// Couleur d'information
  Color get info => AppColors.info;
  
  // ══════════════════════════════════════════════════════════════
  // GRADIENTS
  // ══════════════════════════════════════════════════════════════
  
  /// Gradient de fond
  LinearGradient get backgroundGradient => isDarkMode 
      ? AppColors.backgroundGradient 
      : AppColors.backgroundGradientLight;
  
  /// Gradient primaire (purple to blue)
  LinearGradient get primaryGradient => AppColors.primaryGradient;
  
  /// Gradient accent (coral to orange)
  LinearGradient get accentGradient => AppColors.accentGradient;
  
  /// Gradient cyan
  LinearGradient get cyanGradient => AppColors.cyanGradient;
  
  /// Gradient de bordure glass
  LinearGradient get glassBorderGradient => isDarkMode
      ? AppColors.glassBorderGradient
      : AppColors.glassBorderGradientLight;
}

// ══════════════════════════════════════════════════════════════════════════════
// ADAPTIVE TYPOGRAPHY EXTENSION
// ══════════════════════════════════════════════════════════════════════════════

/// Extension pour obtenir les styles de texte adaptatifs selon le thème
extension AdaptiveTypography on BuildContext {
  // ══════════════════════════════════════════════════════════════
  // DISPLAY STYLES (Très grands titres)
  // ══════════════════════════════════════════════════════════════
  
  TextStyle get displayLarge => GoogleFonts.spaceGrotesk(
    fontSize: 48,
    fontWeight: FontWeight.bold,
    color: textPrimary,
    letterSpacing: -1.5,
    height: 1.1,
  );
  
  TextStyle get displayMedium => GoogleFonts.spaceGrotesk(
    fontSize: 36,
    fontWeight: FontWeight.bold,
    color: textPrimary,
    letterSpacing: -1.0,
    height: 1.2,
  );
  
  TextStyle get displaySmall => GoogleFonts.spaceGrotesk(
    fontSize: 28,
    fontWeight: FontWeight.w600,
    color: textPrimary,
    letterSpacing: -0.5,
    height: 1.2,
  );
  
  // ══════════════════════════════════════════════════════════════
  // HEADLINE STYLES (Titres de sections)
  // ══════════════════════════════════════════════════════════════
  
  TextStyle get headlineLarge => GoogleFonts.spaceGrotesk(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    color: textPrimary,
    letterSpacing: -0.3,
    height: 1.3,
  );
  
  TextStyle get headlineMedium => GoogleFonts.spaceGrotesk(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: textPrimary,
    letterSpacing: -0.2,
    height: 1.3,
  );
  
  TextStyle get headlineSmall => GoogleFonts.spaceGrotesk(
    fontSize: 18,
    fontWeight: FontWeight.w500,
    color: textPrimary,
    height: 1.4,
  );
  
  // ══════════════════════════════════════════════════════════════
  // TITLE STYLES (Titres d'éléments)
  // ══════════════════════════════════════════════════════════════
  
  TextStyle get titleLarge => GoogleFonts.inter(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: textPrimary,
    height: 1.4,
  );
  
  TextStyle get titleMedium => GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: textPrimary,
    height: 1.4,
  );
  
  TextStyle get titleSmall => GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: textPrimary,
    height: 1.4,
  );
  
  // ══════════════════════════════════════════════════════════════
  // BODY STYLES (Corps de texte)
  // ══════════════════════════════════════════════════════════════
  
  TextStyle get bodyLarge => GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: textSecondary,
    height: 1.6,
  );
  
  TextStyle get bodyMedium => GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: textSecondary,
    height: 1.5,
  );
  
  TextStyle get bodySmall => GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: textTertiary,
    height: 1.5,
  );
  
  // ══════════════════════════════════════════════════════════════
  // LABEL STYLES (Labels, boutons)
  // ══════════════════════════════════════════════════════════════
  
  TextStyle get labelLarge => GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: textPrimary,
    letterSpacing: 0.5,
    height: 1.4,
  );
  
  TextStyle get labelMedium => GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: textPrimary,
    letterSpacing: 0.5,
    height: 1.4,
  );
  
  TextStyle get labelSmall => GoogleFonts.inter(
    fontSize: 10,
    fontWeight: FontWeight.w600,
    color: textTertiary,
    letterSpacing: 0.5,
    height: 1.4,
  );
  
  // ══════════════════════════════════════════════════════════════
  // STORY STYLES (Pour le rendu des histoires générées)
  // ══════════════════════════════════════════════════════════════
  
  TextStyle get storyTitle => GoogleFonts.sourceSerif4(
    fontSize: 28,
    fontWeight: FontWeight.w600,
    color: textPrimary,
    height: 1.3,
  );
  
  TextStyle get storyBody => GoogleFonts.sourceSerif4(
    fontSize: 18,
    fontWeight: FontWeight.w400,
    color: textSecondary,
    height: 1.8,
    letterSpacing: 0.2,
  );
  
  TextStyle get storyCaption => GoogleFonts.sourceSerif4(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    fontStyle: FontStyle.italic,
    color: textTertiary,
    height: 1.6,
  );
}

// ══════════════════════════════════════════════════════════════════════════════
// ADAPTIVE DECORATIONS EXTENSION
// ══════════════════════════════════════════════════════════════════════════════

/// Extension pour obtenir les décorations adaptatives selon le thème
extension AdaptiveDecorations on BuildContext {
  // ══════════════════════════════════════════════════════════════
  // GLASS CARD DECORATIONS
  // ══════════════════════════════════════════════════════════════
  
  /// Décoration de base pour les cartes glass
  BoxDecoration get glassCardDecoration => BoxDecoration(
    color: glassWhite,
    borderRadius: AppRadius.largeBorderRadius,
    border: Border.all(
      color: glassBorder,
      width: 1,
    ),
  );
  
  /// Décoration glass avec plus d'opacité (élevée)
  BoxDecoration get glassCardElevatedDecoration => BoxDecoration(
    color: backgroundElevated.withValues(alpha: 0.7),
    borderRadius: AppRadius.largeBorderRadius,
    border: Border.all(
      color: glassBorder,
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
  BoxDecoration get primaryGradientDecoration => BoxDecoration(
    gradient: primaryGradient,
    borderRadius: AppRadius.largeBorderRadius,
    boxShadow: [
      BoxShadow(
        color: primaryPurple.withValues(alpha: 0.3),
        blurRadius: 20,
        offset: const Offset(0, 10),
      ),
    ],
  );
  
  /// Décoration avec gradient accent (coral)
  BoxDecoration get accentGradientDecoration => BoxDecoration(
    gradient: accentGradient,
    borderRadius: AppRadius.largeBorderRadius,
    boxShadow: [
      BoxShadow(
        color: accentCoral.withValues(alpha: 0.3),
        blurRadius: 20,
        offset: const Offset(0, 10),
      ),
    ],
  );
  
  // ══════════════════════════════════════════════════════════════
  // INPUT DECORATION
  // ══════════════════════════════════════════════════════════════
  
  /// Décoration pour les champs de texte
  InputDecoration inputDecoration({
    String? hintText,
    String? labelText,
    Widget? prefixIcon,
    Widget? suffixIcon,
  }) => InputDecoration(
    hintText: hintText,
    labelText: labelText,
    hintStyle: TextStyle(color: textTertiary),
    labelStyle: TextStyle(color: textSecondary),
    prefixIcon: prefixIcon,
    suffixIcon: suffixIcon,
    filled: true,
    fillColor: surface,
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
        color: glassBorder,
        width: 1,
      ),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: AppRadius.mediumBorderRadius,
      borderSide: BorderSide(
        color: primaryPurple,
        width: 2,
      ),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: AppRadius.mediumBorderRadius,
      borderSide: BorderSide(
        color: error,
        width: 1,
      ),
    ),
  );
  
  // ══════════════════════════════════════════════════════════════
  // SHADOWS
  // ══════════════════════════════════════════════════════════════
  
  /// Ombre légère
  List<BoxShadow> get lightShadow => [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.1),
      blurRadius: 10,
      offset: const Offset(0, 4),
    ),
  ];
  
  /// Ombre moyenne
  List<BoxShadow> get mediumShadow => [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.15),
      blurRadius: 20,
      offset: const Offset(0, 8),
    ),
  ];
  
  /// Ombre forte
  List<BoxShadow> get heavyShadow => [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.25),
      blurRadius: 30,
      offset: const Offset(0, 15),
    ),
  ];
  
  /// Ombre colorée (glow effect)
  List<BoxShadow> glowShadow(Color color) => [
    BoxShadow(
      color: color.withValues(alpha: 0.4),
      blurRadius: 20,
      spreadRadius: -5,
      offset: const Offset(0, 10),
    ),
  ];
}
