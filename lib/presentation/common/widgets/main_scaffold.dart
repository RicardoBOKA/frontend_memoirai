import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../routing/route_names.dart';
import 'gradient_background.dart';

/// Scaffold principal avec la Bottom Navigation Bar
class MainScaffold extends StatelessWidget {
  final Widget child;
  
  const MainScaffold({
    super.key,
    required this.child,
  });
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(
        child: child,
      ),
      bottomNavigationBar: const _BottomNavBar(),
      extendBody: true,
    );
  }
}

class _BottomNavBar extends StatelessWidget {
  const _BottomNavBar();
  
  int _getCurrentIndex(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    if (location.startsWith(RouteNames.memoryHubPath)) return 1;
    if (location.startsWith(RouteNames.aiSettingsPath)) return 2;
    return 0;
  }
  
  void _onItemTapped(BuildContext context, int index) {
    switch (index) {
      case 0:
        context.goNamed(RouteNames.home);
        break;
      case 1:
        context.goNamed(RouteNames.memoryHub);
        break;
      case 2:
        context.goNamed(RouteNames.aiSettings);
        break;
    }
  }
  
  @override
  Widget build(BuildContext context) {
    final currentIndex = _getCurrentIndex(context);
    
    return Container(
      decoration: BoxDecoration(
        color: context.backgroundElevated.withValues(alpha: 0.95),
        border: Border(
          top: BorderSide(
            color: context.glassBorder,
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                icon: LucideIcons.bookOpen,
                label: 'Stories',
                isSelected: currentIndex == 0,
                onTap: () => _onItemTapped(context, 0),
              ),
              _NavItem(
                icon: LucideIcons.search,
                label: 'Memory Hub',
                isSelected: currentIndex == 1,
                onTap: () => _onItemTapped(context, 1),
              ),
              _NavItem(
                icon: LucideIcons.settings,
                label: 'Settings',
                isSelected: currentIndex == 2,
                onTap: () => _onItemTapped(context, 2),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  
  const _NavItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: AppDurations.fast,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          gradient: isSelected ? context.primaryGradient : null,
          borderRadius: AppRadius.mediumBorderRadius,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: AppIconSizes.sm,
              color: isSelected 
                  ? context.textOnGradient
                  : context.textTertiary,
            ),
            if (isSelected) ...[
              const SizedBox(width: AppSpacing.sm),
              Text(
                label,
                style: context.labelMedium.copyWith(
                  color: context.textOnGradient,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
