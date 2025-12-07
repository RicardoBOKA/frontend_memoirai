import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../shared/enums.dart';

/// Barre de filtrage avec chips pour les stories
/// 
/// Affiche des chips horizontaux scrollables pour filtrer les stories
/// par catégorie (Tout, Récentes, Inactives, Favoris).
class FilterChipsBar extends StatelessWidget {
  final StoryFilter selectedFilter;
  final ValueChanged<StoryFilter> onFilterChanged;
  final VoidCallback? onSmartFilterTap;
  
  const FilterChipsBar({
    super.key,
    required this.selectedFilter,
    required this.onFilterChanged,
    this.onSmartFilterTap,
  });
  
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: Row(
        children: [
          // Chips de filtrage
          Expanded(
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              children: [
                _FilterChip(
                  label: 'Tout',
                  icon: LucideIcons.layers,
                  isSelected: selectedFilter == StoryFilter.all,
                  onTap: () => onFilterChanged(StoryFilter.all),
                ),
                const SizedBox(width: AppSpacing.sm),
                _FilterChip(
                  label: 'Récentes',
                  icon: LucideIcons.clock,
                  isSelected: selectedFilter == StoryFilter.recentlyFed,
                  onTap: () => onFilterChanged(StoryFilter.recentlyFed),
                ),
                const SizedBox(width: AppSpacing.sm),
                _FilterChip(
                  label: 'Inactives',
                  icon: LucideIcons.moon,
                  isSelected: selectedFilter == StoryFilter.inactive,
                  onTap: () => onFilterChanged(StoryFilter.inactive),
                ),
                const SizedBox(width: AppSpacing.sm),
                _FilterChip(
                  label: 'Favoris',
                  icon: LucideIcons.star,
                  isSelected: selectedFilter == StoryFilter.favorites,
                  onTap: () => onFilterChanged(StoryFilter.favorites),
                ),
              ],
            ),
          ),
          // Bouton filtrage intelligent
          if (onSmartFilterTap != null)
            Padding(
              padding: const EdgeInsets.only(right: AppSpacing.md),
              child: _SmartFilterButton(onTap: onSmartFilterTap!),
            ),
        ],
      ),
    ).animate()
      .fadeIn(delay: 500.ms, duration: 400.ms)
      .slideY(begin: 0.2, end: 0, delay: 500.ms, duration: 400.ms);
  }
}

/// Chip de filtre individuel
class _FilterChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;
  
  const _FilterChip({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppDurations.fast,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          gradient: isSelected ? context.primaryGradient : null,
          color: isSelected ? null : context.surface,
          borderRadius: AppRadius.mediumBorderRadius,
          border: Border.all(
            color: isSelected 
                ? Colors.transparent 
                : context.glassBorder,
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 14,
              color: isSelected 
                  ? context.textOnGradient 
                  : context.textSecondary,
            ),
            const SizedBox(width: AppSpacing.xs),
            Text(
              label,
              style: context.labelMedium.copyWith(
                color: isSelected 
                    ? context.textOnGradient 
                    : context.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Bouton pour le filtrage intelligent (futur)
class _SmartFilterButton extends StatelessWidget {
  final VoidCallback onTap;
  
  const _SmartFilterButton({required this.onTap});
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: context.surface,
          borderRadius: AppRadius.mediumBorderRadius,
          border: Border.all(
            color: context.glassBorder,
            width: 1,
          ),
        ),
        child: Icon(
          LucideIcons.sparkles,
          size: 18,
          color: context.primaryPurple,
        ),
      ),
    );
  }
}

/// Section title pour les groupes de stories
class StorySectionTitle extends StatelessWidget {
  final String title;
  final int count;
  
  const StorySectionTitle({
    super.key,
    required this.title,
    required this.count,
  });
  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      child: Row(
        children: [
          Text(
            title,
            style: context.labelMedium.copyWith(
              color: context.textTertiary,
            ),
          ),
          const SizedBox(width: AppSpacing.xs),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 6,
              vertical: 2,
            ),
            decoration: BoxDecoration(
              color: context.surface,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              '$count',
              style: context.labelSmall.copyWith(
                color: context.textTertiary,
                fontSize: 10,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

