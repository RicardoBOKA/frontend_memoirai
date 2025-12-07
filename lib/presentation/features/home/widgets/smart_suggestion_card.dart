import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../data/models/smart_suggestion.dart';
import '../../../../shared/enums.dart';

/// Carte de suggestion intelligente affichée en haut de la home
/// 
/// Design inspiré de chapter_tile.dart avec:
/// - Gradient subtil en fond
/// - Badge "Suggestion" avec icône sparkles
/// - Texte dynamique avec animation de transition
/// - Flèche pour naviguer vers la story concernée
/// - Animation shimmer subtile
/// 
/// TODO: Suggestions fournies par moteur IA backend
class SmartSuggestionCard extends StatelessWidget {
  final SmartSuggestion? suggestion;
  final VoidCallback? onTap;
  final VoidCallback? onDismiss;
  final VoidCallback? onNext;
  
  const SmartSuggestionCard({
    super.key,
    this.suggestion,
    this.onTap,
    this.onDismiss,
    this.onNext,
  });
  
  @override
  Widget build(BuildContext context) {
    if (suggestion == null) {
      return const SizedBox.shrink();
    }
    
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              context.primaryPurple.withValues(alpha: 0.15),
              context.primaryBlue.withValues(alpha: 0.1),
            ],
          ),
          borderRadius: AppRadius.largeBorderRadius,
          border: Border.all(
            color: context.primaryPurple.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              // Indicateur de suggestion
              _SuggestionIndicator(type: suggestion!.type),
              const SizedBox(width: AppSpacing.md),
              // Contenu
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Badge type
                    _SuggestionBadge(type: suggestion!.type),
                    const SizedBox(height: AppSpacing.xs),
                    // Message avec animation
                    AnimatedSwitcher(
                      duration: AppDurations.normal,
                      transitionBuilder: (child, animation) {
                        return FadeTransition(
                          opacity: animation,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0.05, 0),
                              end: Offset.zero,
                            ).animate(animation),
                            child: child,
                          ),
                        );
                      },
                      child: Text(
                        suggestion!.message,
                        key: ValueKey(suggestion!.id),
                        style: context.bodySmall.copyWith(
                          color: context.textPrimary,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              // Actions
              _SuggestionActions(
                hasLinkedStory: suggestion!.hasLinkedStory,
                onTap: onTap,
                onNext: onNext,
              ),
            ],
          ),
        ),
      ),
    ).animate()
      .fadeIn(delay: 450.ms, duration: 500.ms)
      .slideY(begin: 0.1, end: 0, delay: 450.ms, duration: 500.ms)
      .shimmer(
        delay: 1000.ms, 
        duration: 1500.ms,
        color: context.primaryPurple.withValues(alpha: 0.1),
      );
  }
}

/// Indicateur visuel du type de suggestion
class _SuggestionIndicator extends StatelessWidget {
  final SuggestionType type;
  
  const _SuggestionIndicator({required this.type});
  
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        gradient: context.primaryGradient,
        borderRadius: AppRadius.mediumBorderRadius,
        boxShadow: [
          BoxShadow(
            color: context.primaryPurple.withValues(alpha: 0.3),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Center(
        child: Icon(
          _getIconForType(type),
          size: 20,
          color: context.textOnGradient,
        ),
      ),
    );
  }
  
  IconData _getIconForType(SuggestionType type) {
    switch (type) {
      case SuggestionType.feedStory:
        return LucideIcons.pencil;
      case SuggestionType.addPhotos:
        return LucideIcons.image;
      case SuggestionType.newChapter:
        return LucideIcons.bookOpen;
      case SuggestionType.popular:
        return LucideIcons.trendingUp;
      case SuggestionType.captureReminder:
        return LucideIcons.mic;
    }
  }
}

/// Badge indiquant le type de suggestion
class _SuggestionBadge extends StatelessWidget {
  final SuggestionType type;
  
  const _SuggestionBadge({required this.type});
  
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: context.primaryPurple.withValues(alpha: 0.2),
        borderRadius: AppRadius.smallBorderRadius,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            LucideIcons.sparkles,
            size: 10,
            color: context.primaryPurple,
          ),
          const SizedBox(width: 4),
          Text(
            _getLabelForType(type),
            style: context.labelSmall.copyWith(
              color: context.primaryPurple,
              fontSize: 9,
            ),
          ),
        ],
      ),
    );
  }
  
  String _getLabelForType(SuggestionType type) {
    switch (type) {
      case SuggestionType.feedStory:
        return 'Alimenter';
      case SuggestionType.addPhotos:
        return 'Photos';
      case SuggestionType.newChapter:
        return 'Nouveau chapitre';
      case SuggestionType.popular:
        return 'Populaire';
      case SuggestionType.captureReminder:
        return 'Suggestion';
    }
  }
}

/// Actions disponibles sur la suggestion
class _SuggestionActions extends StatelessWidget {
  final bool hasLinkedStory;
  final VoidCallback? onTap;
  final VoidCallback? onNext;
  
  const _SuggestionActions({
    required this.hasLinkedStory,
    this.onTap,
    this.onNext,
  });
  
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Flèche vers la story (si liée)
        if (hasLinkedStory)
          GestureDetector(
            onTap: onTap,
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: context.primaryPurple.withValues(alpha: 0.2),
                borderRadius: AppRadius.smallBorderRadius,
              ),
              child: Icon(
                LucideIcons.arrowRight,
                size: 16,
                color: context.primaryPurple,
              ),
            ),
          ),
        if (hasLinkedStory && onNext != null)
          const SizedBox(height: AppSpacing.xs),
        // Bouton suivant (optionnel)
        if (onNext != null)
          GestureDetector(
            onTap: onNext,
            child: Icon(
              LucideIcons.chevronDown,
              size: 16,
              color: context.textTertiary,
            ),
          ),
      ],
    );
  }
}

/// Version compacte de la suggestion (pour intégration dans QuickStatsCard)
class SmartSuggestionCompact extends StatelessWidget {
  final SmartSuggestion? suggestion;
  final VoidCallback? onTap;
  
  const SmartSuggestionCompact({
    super.key,
    this.suggestion,
    this.onTap,
  });
  
  @override
  Widget build(BuildContext context) {
    if (suggestion == null) {
      return const SizedBox.shrink();
    }
    
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: context.primaryPurple.withValues(alpha: 0.1),
          borderRadius: AppRadius.smallBorderRadius,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              LucideIcons.sparkles,
              size: 12,
              color: context.primaryPurple,
            ),
            const SizedBox(width: AppSpacing.xs),
            Flexible(
              child: Text(
                suggestion!.message,
                style: context.labelSmall.copyWith(
                  color: context.primaryPurple,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (suggestion!.hasLinkedStory) ...[
              const SizedBox(width: AppSpacing.xs),
              Icon(
                LucideIcons.arrowRight,
                size: 12,
                color: context.primaryPurple,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

