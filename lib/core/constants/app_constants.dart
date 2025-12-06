import 'package:flutter/material.dart';

/// Constantes de spacing utilisées dans toute l'application
abstract class AppSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;
  static const double xxxl = 64.0;
}

/// Constantes de border radius
abstract class AppRadius {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 24.0;
  static const double xxl = 32.0;
  static const double full = 999.0;

  // BorderRadius préconstruits
  static final BorderRadius smallBorderRadius = BorderRadius.circular(sm);
  static final BorderRadius mediumBorderRadius = BorderRadius.circular(md);
  static final BorderRadius largeBorderRadius = BorderRadius.circular(lg);
  static final BorderRadius xlBorderRadius = BorderRadius.circular(xl);
}

/// Constantes de durées d'animation
abstract class AppDurations {
  static const Duration instant = Duration(milliseconds: 100);
  static const Duration fast = Duration(milliseconds: 200);
  static const Duration normal = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 500);
  static const Duration slower = Duration(milliseconds: 800);
}

/// Constantes d'icônes sizes
abstract class AppIconSizes {
  static const double xs = 16.0;
  static const double sm = 20.0;
  static const double md = 24.0;
  static const double lg = 32.0;
  static const double xl = 48.0;
}

/// Constantes globales de l'application
abstract class AppConstants {
  static const String appName = 'MemoirAI';
  static const String appTagline = 'Your life, written by AI';
  
  // Limites
  static const int maxStorySpaceNameLength = 50;
  static const int maxMomentTitleLength = 100;
  static const int maxDescriptionLength = 500;
  
  // Assets paths (pour futur usage)
  static const String imagesPath = 'assets/images';
  static const String iconsPath = 'assets/icons';
}

