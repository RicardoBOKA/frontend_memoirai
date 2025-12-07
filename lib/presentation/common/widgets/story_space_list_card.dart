import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../data/models/story_space.dart';
import 'glass_card.dart';

/// Carte horizontale compacte pour afficher un Story Space dans une liste
/// 
/// Cette carte est optimisée pour une présentation en liste verticale,
/// avec une mise en page horizontale: thumbnail à gauche, infos au centre,
/// badges et actions à droite.
class StorySpaceListCard extends StatelessWidget {
  final StorySpace storySpace;
  final VoidCallback? onTap;
  final VoidCallback? onFavoriteToggle;
  final int index; // Pour l'animation staggerée
  
  const StorySpaceListCard({
    super.key,
    required this.storySpace,
    this.onTap,
    this.onFavoriteToggle,
    this.index = 0,
  });
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: GlassCard(
        elevated: true,
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            // Thumbnail à gauche
            _Thumbnail(
              imageUrl: storySpace.coverImageUrl,
              chapterCount: storySpace.chapterCount,
            ),
            const SizedBox(width: AppSpacing.md),
            // Informations centrales
            Expanded(
              child: _InfoSection(storySpace: storySpace),
            ),
            const SizedBox(width: AppSpacing.sm),
            // Actions et badges à droite
            _ActionsSection(
              storySpace: storySpace,
              onFavoriteToggle: onFavoriteToggle,
            ),
          ],
        ),
      ),
    ).animate()
      .fadeIn(delay: (80 * index).ms, duration: 400.ms)
      .slideX(begin: 0.05, end: 0, delay: (80 * index).ms, duration: 400.ms);
  }
}

/// Thumbnail carré avec image de couverture ou placeholder gradient
class _Thumbnail extends StatelessWidget {
  final String? imageUrl;
  final int chapterCount;
  
  const _Thumbnail({
    this.imageUrl,
    required this.chapterCount,
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70,
      height: 70,
      decoration: BoxDecoration(
        borderRadius: AppRadius.mediumBorderRadius,
        gradient: imageUrl == null ? context.primaryGradient : null,
        image: imageUrl != null
            ? DecorationImage(
                image: NetworkImage(imageUrl!),
                fit: BoxFit.cover,
                onError: (exception, stackTrace) {},
              )
            : null,
      ),
      child: Stack(
        children: [
          // Placeholder icon si pas d'image
          if (imageUrl == null)
            Center(
              child: Icon(
                LucideIcons.bookOpen,
                color: context.textOnGradient.withValues(alpha: 0.7),
                size: 28,
              ),
            ),
          // Badge chapitres générés
          if (chapterCount > 0)
            Positioned(
              bottom: 4,
              right: 4,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 6,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      LucideIcons.sparkles,
                      size: 10,
                      color: context.textOnGradient,
                    ),
                    const SizedBox(width: 2),
                    Text(
                      '$chapterCount',
                      style: context.labelSmall.copyWith(
                        color: context.textOnGradient,
                        fontSize: 9,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Section centrale avec titre, description et date
class _InfoSection extends StatelessWidget {
  final StorySpace storySpace;
  
  const _InfoSection({required this.storySpace});
  
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Titre
        Text(
          storySpace.title,
          style: context.titleSmall,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        // Description
        if (storySpace.description != null) ...[
          const SizedBox(height: 2),
          Text(
            storySpace.description!,
            style: context.bodySmall.copyWith(
              color: context.textTertiary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
        const SizedBox(height: AppSpacing.xs),
        // Date et badges médias
        Row(
          children: [
            // Date relative
            Icon(
              LucideIcons.clock,
              size: 12,
              color: context.textTertiary,
            ),
            const SizedBox(width: 4),
            Text(
              _getRelativeTime(storySpace.updatedAt),
              style: context.labelSmall.copyWith(
                color: context.textTertiary,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            // Badges médias compacts
            _MediaBadges(storySpace: storySpace),
          ],
        ),
      ],
    );
  }
  
  String _getRelativeTime(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);
    
    if (difference.inDays > 30) {
      return DateFormat('MMM d').format(date);
    } else if (difference.inDays > 0) {
      return '${difference.inDays}d';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m';
    } else {
      return 'Now';
    }
  }
}

/// Badges compacts pour les médias (audio, photo, vidéo)
class _MediaBadges extends StatelessWidget {
  final StorySpace storySpace;
  
  const _MediaBadges({required this.storySpace});
  
  @override
  Widget build(BuildContext context) {
    final hasAudio = storySpace.audioCount > 0;
    final hasPhotos = storySpace.photoCount > 0;
    final hasVideos = storySpace.videoCount > 0;
    
    if (!hasAudio && !hasPhotos && !hasVideos) {
      return const SizedBox.shrink();
    }
    
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 6,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: context.surface.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(
          color: context.glassBorder,
          width: 0.5,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (hasAudio) ...[
            _MediaIcon(
              icon: LucideIcons.mic,
              count: storySpace.audioCount,
            ),
            if (hasPhotos || hasVideos) const SizedBox(width: 6),
          ],
          if (hasPhotos) ...[
            _MediaIcon(
              icon: LucideIcons.image,
              count: storySpace.photoCount,
            ),
            if (hasVideos) const SizedBox(width: 6),
          ],
          if (hasVideos)
            _MediaIcon(
              icon: LucideIcons.video,
              count: storySpace.videoCount,
            ),
        ],
      ),
    );
  }
}

/// Icône de média avec compteur
class _MediaIcon extends StatelessWidget {
  final IconData icon;
  final int count;
  
  const _MediaIcon({
    required this.icon,
    required this.count,
  });
  
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 10,
          color: context.textTertiary,
        ),
        const SizedBox(width: 2),
        Text(
          '$count',
          style: context.labelSmall.copyWith(
            color: context.textTertiary,
            fontSize: 9,
          ),
        ),
      ],
    );
  }
}

/// Section droite avec bouton favori et flèche
class _ActionsSection extends StatelessWidget {
  final StorySpace storySpace;
  final VoidCallback? onFavoriteToggle;
  
  const _ActionsSection({
    required this.storySpace,
    this.onFavoriteToggle,
  });
  
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Bouton favori
        GestureDetector(
          onTap: onFavoriteToggle,
          child: Icon(
            storySpace.isFavorite ? LucideIcons.star : LucideIcons.star,
            size: 18,
            color: storySpace.isFavorite 
                ? context.warning
                : context.textTertiary,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        // Flèche de navigation
        Icon(
          LucideIcons.chevronRight,
          size: 18,
          color: context.textTertiary,
        ),
      ],
    );
  }
}

