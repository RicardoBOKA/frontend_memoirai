import 'package:flutter/material.dart';

/// Configuration d'un item de navigation pour la bottom navbar
/// 
/// Cette classe permet de définir facilement les éléments de navigation
/// de manière centralisée et extensible.
/// 
/// Exemple pour ajouter une nouvelle page:
/// ```dart
/// NavItemConfig(
///   icon: LucideIcons.user,
///   label: 'Profile',
///   routeName: RouteNames.profile,
/// )
/// ```
class NavItemConfig {
  /// Icône affichée dans la navbar
  final IconData icon;
  
  /// Label de l'item (utilisé pour l'accessibilité)
  final String label;
  
  /// Nom de la route associée (doit correspondre à un nom dans RouteNames)
  final String routeName;
  
  const NavItemConfig({
    required this.icon,
    required this.label,
    required this.routeName,
  });
}

