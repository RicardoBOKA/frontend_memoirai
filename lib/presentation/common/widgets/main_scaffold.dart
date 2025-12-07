import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../routing/route_names.dart';
import 'gradient_background.dart';
import 'nav_item_config.dart';

/// Scaffold principal avec la Bottom Navigation Bar courbée
/// 
/// Utilise [CurvedNavigationBar] pour une expérience moderne.
/// Les items de navigation sont configurables via [_navItems].
class MainScaffold extends StatelessWidget {
  final Widget child;
  
  const MainScaffold({
    super.key,
    required this.child,
  });
  
  /// Liste configurable des items de navigation
  /// 
  /// Pour ajouter une nouvelle page, il suffit d'ajouter un [NavItemConfig] ici
  /// et de créer la route correspondante dans [app_router.dart].
  /// 
  /// Exemple pour ajouter une page Profile:
  /// ```dart
  /// NavItemConfig(
  ///   icon: LucideIcons.user,
  ///   label: 'Profile',
  ///   routeName: RouteNames.profile,
  /// ),
  /// ```
  static const List<NavItemConfig> _navItems = [
    NavItemConfig(
      icon: LucideIcons.bookOpen,
      label: 'Stories',
      routeName: RouteNames.home,
    ),
    NavItemConfig(
      icon: LucideIcons.search,
      label: 'Memory Hub',
      routeName: RouteNames.memoryHub,
    ),
    NavItemConfig(
      icon: LucideIcons.settings,
      label: 'Settings',
      routeName: RouteNames.aiSettings,
    ),
    // Pour ajouter une page Profile plus tard:
    // NavItemConfig(
    //   icon: LucideIcons.user,
    //   label: 'Profile',
    //   routeName: RouteNames.profile,
    // ),
  ];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(
        child: child,
      ),
      bottomNavigationBar: _CurvedBottomNavBar(navItems: _navItems),
      extendBody: true,
    );
  }
}

/// Bottom Navigation Bar courbée avec support pour thème et extensibilité
class _CurvedBottomNavBar extends StatelessWidget {
  final List<NavItemConfig> navItems;
  
  const _CurvedBottomNavBar({
    required this.navItems,
  });
  
  /// Détermine l'index actuel basé sur la route
  int _getCurrentIndex(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    
    // Parcourt les items pour trouver la correspondance
    for (int i = 0; i < navItems.length; i++) {
      final item = navItems[i];
      final routePath = _getRoutePathForName(item.routeName);
      
      // Vérifie si la location correspond à cette route
      if (routePath == '/' && location == '/') {
        return i;
      } else if (routePath != '/' && location.startsWith(routePath)) {
        return i;
      }
    }
    
    return 0;
  }
  
  /// Récupère le path associé à un nom de route
  String _getRoutePathForName(String routeName) {
    switch (routeName) {
      case RouteNames.home:
        return RouteNames.homePath;
      case RouteNames.memoryHub:
        return RouteNames.memoryHubPath;
      case RouteNames.aiSettings:
        return RouteNames.aiSettingsPath;
      // Ajouter ici les nouvelles routes
      // case RouteNames.profile:
      //   return RouteNames.profilePath;
      default:
        return '/';
    }
  }
  
  /// Gère le tap sur un item
  void _onItemTapped(BuildContext context, int index) {
    if (index >= 0 && index < navItems.length) {
      context.goNamed(navItems[index].routeName);
    }
  }
  
  @override
  Widget build(BuildContext context) {
    final currentIndex = _getCurrentIndex(context);
    // Récupère la hauteur de la zone système (barre de navigation Android)
    final bottomSystemPadding = MediaQuery.of(context).padding.bottom;
    
    // Couleur de la barre - utilise le fond de base pour se fondre avec le gradient
    final navBarColor = context.backgroundColor;
    
    // Utilise une Column pour empiler la navbar et l'espace système
    // Cela permet à la courbe de s'afficher correctement vers le haut
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // La navbar avec sa courbe qui peut monter librement
        CurvedNavigationBar(
          index: currentIndex,
          height: 55,
          items: _buildNavItems(context, currentIndex),
          // Utilise backgroundColor au lieu de backgroundElevated pour moins de contraste
          color: navBarColor,
          buttonBackgroundColor: context.primaryPurple,
          // Transparent pour voir le contenu dans la courbe
          backgroundColor: Colors.transparent,
          animationCurve: Curves.easeInOut,
          animationDuration: AppDurations.fast,
          onTap: (index) => _onItemTapped(context, index),
          letIndexChange: (index) => true,
        ),
        // Espace coloré pour la zone système (barre Android)
        Container(
          height: bottomSystemPadding,
          color: navBarColor,
        ),
      ],
    );
  }
  /// Construit les items de navigation avec les bonnes couleurs
  /// 
  /// - Icône sélectionnée : blanc (sur fond violet)
  /// - Icônes non sélectionnées : adaptatives au thème
  List<Widget> _buildNavItems(BuildContext context, int currentIndex) {
    return navItems.asMap().entries.map((entry) {
      final index = entry.key;
      final item = entry.value;
      final isSelected = index == currentIndex;
      
      return Icon(
        item.icon,
        size: AppIconSizes.md,
        // Blanc si sélectionné (sur fond violet), sinon adaptatif au thème
        color: isSelected ? context.textOnGradient : context.textPrimary,
        semanticLabel: item.label,
      );
    }).toList();
  }
}
