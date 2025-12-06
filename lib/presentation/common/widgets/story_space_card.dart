import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../data/models/story_space.dart';
import 'glass_card.dart';

/// Carte pour afficher un Story Space dans la liste
class StorySpaceCard extends StatelessWidget {
  final StorySpace storySpace;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final int index; // Pour l'animation staggerée
  
  const StorySpaceCard({
    super.key,
    required this.storySpace,
    this.onTap,
    this.onLongPress,
    this.index = 0,
  });
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: GlassCard(
        elevated: true,
        padding: EdgeInsets.zero,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image de couverture
            _CoverImage(
              imageUrl: storySpace.coverImageUrl,
              momentCount: storySpace.momentCount,
              chapterCount: storySpace.chapterCount,
            ),
            // Informations - Expanded pour s'adapter à l'espace disponible
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Titre
                    Text(
                      storySpace.title,
                      style: context.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    // Description - Expanded pour prendre l'espace restant
                    if (storySpace.description != null)
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(top: AppSpacing.xs),
                          child: Text(
                            storySpace.description!,
                            style: context.bodySmall,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      )
                    else
                      const Spacer(),
                    // Méta-informations
                    _MetaInfo(storySpace: storySpace),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ).animate()
      .fadeIn(delay: (100 * index).ms, duration: 400.ms)
      .slideY(begin: 0.1, end: 0, delay: (100 * index).ms, duration: 400.ms);
  }
}

class _CoverImage extends StatelessWidget {
  final String? imageUrl;
  final int momentCount;
  final int chapterCount;
  
  const _CoverImage({
    this.imageUrl,
    required this.momentCount,
    required this.chapterCount,
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 140,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppRadius.lg),
        ),
        gradient: imageUrl == null ? context.primaryGradient : null,
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Image ou placeholder
          if (imageUrl != null)
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(AppRadius.lg),
              ),
              child: Image.network(
                imageUrl!,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const _PlaceholderImage(),
              ),
            )
          else
            const _PlaceholderImage(),
          // Overlay gradient
          Container(
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(AppRadius.lg),
              ),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.6),
                ],
              ),
            ),
          ),
          // Badges
          Positioned(
            bottom: AppSpacing.sm,
            left: AppSpacing.sm,
            child: Row(
              children: [
                _StatBadge(
                  icon: LucideIcons.mic,
                  value: momentCount.toString(),
                ),
                const SizedBox(width: AppSpacing.sm),
                if (chapterCount > 0)
                  _StatBadge(
                    icon: LucideIcons.bookOpen,
                    value: chapterCount.toString(),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PlaceholderImage extends StatelessWidget {
  const _PlaceholderImage();
  
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: context.primaryGradient,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppRadius.lg),
        ),
      ),
      child: Center(
        child: Icon(
          LucideIcons.bookOpen,
          size: 48,
          color: context.textOnGradient.withValues(alpha: 0.5),
        ),
      ),
    );
  }
}

class _StatBadge extends StatelessWidget {
  final IconData icon;
  final String value;
  
  const _StatBadge({
    required this.icon,
    required this.value,
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.5),
        borderRadius: AppRadius.smallBorderRadius,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 12,
            color: context.textOnGradient,
          ),
          const SizedBox(width: 4),
          Text(
            value,
            style: context.labelSmall.copyWith(
              color: context.textOnGradient,
            ),
          ),
        ],
      ),
    );
  }
}

class _MetaInfo extends StatelessWidget {
  final StorySpace storySpace;
  
  const _MetaInfo({required this.storySpace});
  
  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('MMM d, y');
    
    return Row(
      children: [
        Icon(
          LucideIcons.calendar,
          size: 14,
          color: context.textTertiary,
        ),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            dateFormat.format(storySpace.createdAt),
            style: context.labelSmall,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (storySpace.moments.isNotEmpty) ...[
          const SizedBox(width: AppSpacing.xs),
          Icon(
            LucideIcons.clock,
            size: 12,
            color: context.textTertiary,
          ),
          const SizedBox(width: 2),
          Flexible(
            child: Text(
              _getRelativeTime(storySpace.updatedAt),
              style: context.labelSmall,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ],
    );
  }
  
  String _getRelativeTime(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);
    
    if (difference.inDays > 30) {
      return DateFormat('MMM d').format(date);
    } else if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else {
      return 'Just now';
    }
  }
}

/// Version compacte pour les listes
class StorySpaceListTile extends StatelessWidget {
  final StorySpace storySpace;
  final VoidCallback? onTap;
  
  const StorySpaceListTile({
    super.key,
    required this.storySpace,
    this.onTap,
  });
  
  @override
  Widget build(BuildContext context) {
    return GlassCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        children: [
          // Thumbnail
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              borderRadius: AppRadius.mediumBorderRadius,
              gradient: storySpace.coverImageUrl == null 
                  ? context.primaryGradient 
                  : null,
              image: storySpace.coverImageUrl != null
                  ? DecorationImage(
                      image: NetworkImage(storySpace.coverImageUrl!),
                      fit: BoxFit.cover,
                    )
                  : null,
            ),
            child: storySpace.coverImageUrl == null
                ? Icon(
                    LucideIcons.bookOpen,
                    color: context.textOnGradient,
                    size: 24,
                  )
                : null,
          ),
          const SizedBox(width: AppSpacing.md),
          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  storySpace.title,
                  style: context.titleSmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  '${storySpace.momentCount} moments • ${storySpace.chapterCount} chapters',
                  style: context.bodySmall,
                ),
              ],
            ),
          ),
          // Arrow
          Icon(
            LucideIcons.chevronRight,
            color: context.textTertiary,
          ),
        ],
      ),
    );
  }
}
