import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../data/models/generated_chapter.dart';
import '../../../../shared/enums.dart';

/// Tuile pour afficher un chapitre généré dans la timeline
class ChapterTile extends StatelessWidget {
  final GeneratedChapter chapter;
  final VoidCallback? onTap;
  final int index;
  
  const ChapterTile({
    super.key,
    required this.chapter,
    this.onTap,
    this.index = 0,
  });
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline indicator (special for chapters)
          _ChapterTimelineIndicator(status: chapter.status),
          const SizedBox(width: AppSpacing.md),
          // Content
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                gradient: context.primaryGradient,
                borderRadius: AppRadius.largeBorderRadius,
                boxShadow: context.glowShadow(context.primaryPurple),
              ),
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.sm,
                            vertical: AppSpacing.xs,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: AppRadius.smallBorderRadius,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                LucideIcons.sparkles,
                                size: 12,
                                color: context.textOnGradient,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'Chapter ${chapter.chapterNumber}',
                                style: context.labelSmall.copyWith(
                                  color: context.textOnGradient,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Spacer(),
                        // Status badge
                        _StatusBadge(status: chapter.status),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    // Title
                    Text(
                      chapter.title,
                      style: context.titleMedium.copyWith(
                        color: context.textOnGradient,
                      ),
                    ),
                    // Summary or preview
                    if (chapter.summary != null) ...[
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        chapter.summary!,
                        style: context.bodySmall.copyWith(
                          color: context.textOnGradient.withValues(alpha: 0.8),
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                    const SizedBox(height: AppSpacing.md),
                    // Meta info
                    Row(
                      children: [
                        Icon(
                          LucideIcons.clock,
                          size: 14,
                          color: context.textOnGradient.withValues(alpha: 0.7),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${chapter.estimatedReadTime.inMinutes} min read',
                          style: context.labelSmall.copyWith(
                            color: context.textOnGradient.withValues(alpha: 0.7),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Icon(
                          LucideIcons.fileText,
                          size: 14,
                          color: context.textOnGradient.withValues(alpha: 0.7),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${chapter.wordCount} words',
                          style: context.labelSmall.copyWith(
                            color: context.textOnGradient.withValues(alpha: 0.7),
                          ),
                        ),
                        const Spacer(),
                        // Read button
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.md,
                            vertical: AppSpacing.xs,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: AppRadius.smallBorderRadius,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Read',
                                style: context.labelMedium.copyWith(
                                  color: context.textOnGradient,
                                ),
                              ),
                              const SizedBox(width: 4),
                              Icon(
                                LucideIcons.arrowRight,
                                size: 14,
                                color: context.textOnGradient,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    ).animate()
      .fadeIn(delay: (50 * index).ms, duration: 400.ms)
      .slideX(begin: 0.05, end: 0, delay: (50 * index).ms)
      .shimmer(delay: (50 * index + 200).ms, duration: 1000.ms);
  }
}

class _ChapterTimelineIndicator extends StatelessWidget {
  final GenerationStatus status;
  
  const _ChapterTimelineIndicator({required this.status});
  
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: context.primaryGradient,
            boxShadow: [
              BoxShadow(
                color: context.primaryPurple.withValues(alpha: 0.5),
                blurRadius: 10,
              ),
            ],
          ),
          child: Center(
            child: Icon(
              LucideIcons.sparkles,
              size: 10,
              color: context.textOnGradient,
            ),
          ),
        ),
        Container(
          width: 2,
          height: 80,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                context.primaryPurple,
                context.primaryPurple.withValues(alpha: 0.1),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final GenerationStatus status;
  
  const _StatusBadge({required this.status});
  
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: _getBackgroundColor(context),
        borderRadius: AppRadius.smallBorderRadius,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (status == GenerationStatus.processing)
            SizedBox(
              width: 10,
              height: 10,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: _getTextColor(context),
              ),
            )
          else
            Icon(
              _getIcon(),
              size: 10,
              color: _getTextColor(context),
            ),
          const SizedBox(width: 4),
          Text(
            _getLabel(),
            style: context.labelSmall.copyWith(
              color: _getTextColor(context),
            ),
          ),
        ],
      ),
    );
  }
  
  Color _getBackgroundColor(BuildContext context) {
    switch (status) {
      case GenerationStatus.completed:
        return context.success.withValues(alpha: 0.2);
      case GenerationStatus.processing:
        return Colors.white.withValues(alpha: 0.2);
      case GenerationStatus.failed:
        return context.error.withValues(alpha: 0.2);
      case GenerationStatus.pending:
        return Colors.white.withValues(alpha: 0.1);
    }
  }
  
  Color _getTextColor(BuildContext context) {
    switch (status) {
      case GenerationStatus.completed:
        return context.success;
      case GenerationStatus.processing:
        return context.textOnGradient;
      case GenerationStatus.failed:
        return context.error;
      case GenerationStatus.pending:
        return context.textSecondary;
    }
  }
  
  IconData _getIcon() {
    switch (status) {
      case GenerationStatus.completed:
        return LucideIcons.check;
      case GenerationStatus.processing:
        return LucideIcons.loader;
      case GenerationStatus.failed:
        return LucideIcons.alertCircle;
      case GenerationStatus.pending:
        return LucideIcons.clock;
    }
  }
  
  String _getLabel() {
    switch (status) {
      case GenerationStatus.completed:
        return 'Generated';
      case GenerationStatus.processing:
        return 'Generating...';
      case GenerationStatus.failed:
        return 'Failed';
      case GenerationStatus.pending:
        return 'Pending';
    }
  }
}
