import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_colors.dart';
import 'app_typography.dart';
import '../constants/app_constants.dart';

/// Configuration du thème MemoirAI
abstract class AppTheme {
  // ══════════════════════════════════════════════════════════════
  // DARK THEME (Principal)
  // ══════════════════════════════════════════════════════════════
  
  static ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    
    // Colors
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primaryPurple,
      secondary: AppColors.primaryBlue,
      tertiary: AppColors.accentCyan,
      surface: AppColors.surfaceDark,
      error: AppColors.error,
      onPrimary: AppColors.textPrimaryDark,
      onSecondary: AppColors.textPrimaryDark,
      onSurface: AppColors.textPrimaryDark,
      onError: AppColors.textPrimaryDark,
    ),
    
    // Scaffold
    scaffoldBackgroundColor: AppColors.backgroundDark,
    
    // Typography
    textTheme: AppTypography.textTheme,
    
    // AppBar
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      systemOverlayStyle: SystemUiOverlayStyle.light,
      titleTextStyle: AppTypography.headlineMedium,
      iconTheme: const IconThemeData(
        color: AppColors.textPrimaryDark,
        size: AppIconSizes.md,
      ),
    ),
    
    // Bottom Navigation Bar
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.backgroundElevatedDark,
      selectedItemColor: AppColors.primaryPurple,
      unselectedItemColor: AppColors.textTertiaryDark,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
      showSelectedLabels: true,
      showUnselectedLabels: true,
    ),
    
    // Navigation Bar (Material 3)
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.backgroundElevatedDark,
      indicatorColor: AppColors.primaryPurple.withValues(alpha: 0.2),
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppTypography.labelSmall.copyWith(
            color: AppColors.primaryPurple,
          );
        }
        return AppTypography.labelSmall.copyWith(
          color: AppColors.textTertiaryDark,
        );
      }),
      iconTheme: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const IconThemeData(
            color: AppColors.primaryPurple,
            size: AppIconSizes.md,
          );
        }
        return const IconThemeData(
          color: AppColors.textTertiaryDark,
          size: AppIconSizes.md,
        );
      }),
    ),
    
    // Cards
    cardTheme: CardThemeData(
      color: AppColors.backgroundElevatedDark,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.largeBorderRadius,
        side: const BorderSide(
          color: AppColors.glassBorderDark,
          width: 1,
        ),
      ),
    ),
    
    // Elevated Buttons
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryPurple,
        foregroundColor: AppColors.textPrimaryDark,
        elevation: 0,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.mediumBorderRadius,
        ),
        textStyle: AppTypography.labelLarge,
      ),
    ),
    
    // Text Buttons
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.primaryPurple,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        textStyle: AppTypography.labelLarge,
      ),
    ),
    
    // Outlined Buttons
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.textPrimaryDark,
        side: const BorderSide(
          color: AppColors.glassBorderDark,
          width: 1,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.mediumBorderRadius,
        ),
        textStyle: AppTypography.labelLarge,
      ),
    ),
    
    // Icon Buttons
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(
        foregroundColor: AppColors.textPrimaryDark,
      ),
    ),
    
    // Floating Action Button
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.accentCoral,
      foregroundColor: AppColors.textPrimaryDark,
      elevation: 4,
      shape: CircleBorder(),
    ),
    
    // Input Decoration
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surfaceDark,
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
        borderSide: const BorderSide(
          color: AppColors.glassBorderDark,
          width: 1,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: AppRadius.mediumBorderRadius,
        borderSide: const BorderSide(
          color: AppColors.primaryPurple,
          width: 2,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: AppRadius.mediumBorderRadius,
        borderSide: const BorderSide(
          color: AppColors.error,
          width: 1,
        ),
      ),
      hintStyle: const TextStyle(color: AppColors.textTertiaryDark),
    ),
    
    // Divider
    dividerTheme: const DividerThemeData(
      color: AppColors.glassBorderDark,
      thickness: 1,
      space: AppSpacing.md,
    ),
    
    // Chips
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.surfaceDark,
      labelStyle: AppTypography.labelMedium,
      side: const BorderSide(color: AppColors.glassBorderDark),
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.smallBorderRadius,
      ),
    ),
    
    // Bottom Sheet
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppColors.backgroundElevatedDark,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.xl),
        ),
      ),
    ),
    
    // Dialog
    dialogTheme: DialogThemeData(
      backgroundColor: AppColors.backgroundElevatedDark,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.xlBorderRadius,
      ),
      titleTextStyle: AppTypography.headlineMedium,
      contentTextStyle: AppTypography.bodyMedium,
    ),
    
    // Snackbar
    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppColors.surfaceDark,
      contentTextStyle: AppTypography.bodyMedium,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.mediumBorderRadius,
      ),
      behavior: SnackBarBehavior.floating,
    ),
    
    // Progress Indicator
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppColors.primaryPurple,
      linearTrackColor: AppColors.surfaceDark,
    ),
    
    // Slider
    sliderTheme: SliderThemeData(
      activeTrackColor: AppColors.primaryPurple,
      inactiveTrackColor: AppColors.surfaceDark,
      thumbColor: AppColors.primaryPurple,
      overlayColor: AppColors.primaryPurple.withValues(alpha: 0.2),
    ),
    
    // Switch
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.primaryPurple;
        }
        return AppColors.textTertiaryDark;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.primaryPurple.withValues(alpha: 0.3);
        }
        return AppColors.surfaceDark;
      }),
    ),
  );
  
  // ══════════════════════════════════════════════════════════════
  // LIGHT THEME
  // ══════════════════════════════════════════════════════════════
  
  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    
    // Colors
    colorScheme: const ColorScheme.light(
      primary: AppColors.primaryPurple,
      secondary: AppColors.primaryBlue,
      tertiary: AppColors.accentCyan,
      surface: AppColors.surfaceLight,
      error: AppColors.error,
      onPrimary: AppColors.textPrimaryDark, // White text on primary
      onSecondary: AppColors.textPrimaryDark,
      onSurface: AppColors.textPrimaryLight,
      onError: AppColors.textPrimaryDark,
    ),
    
    // Scaffold
    scaffoldBackgroundColor: AppColors.backgroundLight,
    
    // Typography
    textTheme: AppTypography.textThemeLight,
    
    // AppBar
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      systemOverlayStyle: SystemUiOverlayStyle.dark,
      titleTextStyle: AppTypography.headlineMedium.copyWith(
        color: AppColors.textPrimaryLight,
      ),
      iconTheme: const IconThemeData(
        color: AppColors.textPrimaryLight,
        size: AppIconSizes.md,
      ),
    ),
    
    // Bottom Navigation Bar
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.backgroundElevatedLight,
      selectedItemColor: AppColors.primaryPurple,
      unselectedItemColor: AppColors.textTertiaryLight,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
      showSelectedLabels: true,
      showUnselectedLabels: true,
    ),
    
    // Navigation Bar (Material 3)
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.backgroundElevatedLight,
      indicatorColor: AppColors.primaryPurple.withValues(alpha: 0.15),
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppTypography.labelSmall.copyWith(
            color: AppColors.primaryPurple,
          );
        }
        return AppTypography.labelSmall.copyWith(
          color: AppColors.textTertiaryLight,
        );
      }),
      iconTheme: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const IconThemeData(
            color: AppColors.primaryPurple,
            size: AppIconSizes.md,
          );
        }
        return const IconThemeData(
          color: AppColors.textTertiaryLight,
          size: AppIconSizes.md,
        );
      }),
    ),
    
    // Cards
    cardTheme: CardThemeData(
      color: AppColors.backgroundElevatedLight,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.largeBorderRadius,
        side: const BorderSide(
          color: AppColors.glassBorderLight,
          width: 1,
        ),
      ),
    ),
    
    // Elevated Buttons
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryPurple,
        foregroundColor: AppColors.textPrimaryDark,
        elevation: 0,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.mediumBorderRadius,
        ),
        textStyle: AppTypography.labelLarge,
      ),
    ),
    
    // Text Buttons
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.primaryPurple,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        textStyle: AppTypography.labelLarge,
      ),
    ),
    
    // Outlined Buttons
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.textPrimaryLight,
        side: const BorderSide(
          color: AppColors.glassBorderLight,
          width: 1,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.mediumBorderRadius,
        ),
        textStyle: AppTypography.labelLarge,
      ),
    ),
    
    // Icon Buttons
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(
        foregroundColor: AppColors.textPrimaryLight,
      ),
    ),
    
    // Floating Action Button
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.accentCoral,
      foregroundColor: AppColors.textPrimaryDark,
      elevation: 4,
      shape: CircleBorder(),
    ),
    
    // Input Decoration
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surfaceLight,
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
        borderSide: const BorderSide(
          color: AppColors.glassBorderLight,
          width: 1,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: AppRadius.mediumBorderRadius,
        borderSide: const BorderSide(
          color: AppColors.primaryPurple,
          width: 2,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: AppRadius.mediumBorderRadius,
        borderSide: const BorderSide(
          color: AppColors.error,
          width: 1,
        ),
      ),
      hintStyle: const TextStyle(color: AppColors.textTertiaryLight),
    ),
    
    // Divider
    dividerTheme: const DividerThemeData(
      color: AppColors.glassBorderLight,
      thickness: 1,
      space: AppSpacing.md,
    ),
    
    // Chips
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.surfaceLight,
      labelStyle: AppTypography.labelMedium.copyWith(
        color: AppColors.textPrimaryLight,
      ),
      side: const BorderSide(color: AppColors.glassBorderLight),
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.smallBorderRadius,
      ),
    ),
    
    // Bottom Sheet
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppColors.backgroundElevatedLight,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.xl),
        ),
      ),
    ),
    
    // Dialog
    dialogTheme: DialogThemeData(
      backgroundColor: AppColors.backgroundElevatedLight,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.xlBorderRadius,
      ),
      titleTextStyle: AppTypography.headlineMedium.copyWith(
        color: AppColors.textPrimaryLight,
      ),
      contentTextStyle: AppTypography.bodyMedium.copyWith(
        color: AppColors.textSecondaryLight,
      ),
    ),
    
    // Snackbar
    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppColors.surfaceLight,
      contentTextStyle: AppTypography.bodyMedium.copyWith(
        color: AppColors.textPrimaryLight,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.mediumBorderRadius,
      ),
      behavior: SnackBarBehavior.floating,
    ),
    
    // Progress Indicator
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppColors.primaryPurple,
      linearTrackColor: AppColors.surfaceLight,
    ),
    
    // Slider
    sliderTheme: SliderThemeData(
      activeTrackColor: AppColors.primaryPurple,
      inactiveTrackColor: AppColors.surfaceLight,
      thumbColor: AppColors.primaryPurple,
      overlayColor: AppColors.primaryPurple.withValues(alpha: 0.2),
    ),
    
    // Switch
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.primaryPurple;
        }
        return AppColors.textTertiaryLight;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.primaryPurple.withValues(alpha: 0.3);
        }
        return AppColors.surfaceLight;
      }),
    ),
  );
}
