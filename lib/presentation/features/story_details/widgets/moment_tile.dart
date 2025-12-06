import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../data/models/moment.dart';
import '../../../../shared/enums.dart';
import '../../../common/widgets/glass_card.dart';

/// Tuile pour afficher un moment dans la timeline
class MomentTile extends StatelessWidget {
  final Moment moment;
  final VoidCallback? onTap;
  final int index;
  
  const MomentTile({
    super.key,
    required this.moment,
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
          // Timeline indicator
          _TimelineIndicator(type: moment.type),
          const SizedBox(width: AppSpacing.md),
          // Content
          Expanded(
            child: GlassCard(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    children: [
                      _TypeIcon(type: moment.type),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (moment.title != null)
                              Text(
                                moment.title!,
                                style: context.titleSmall,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            Text(
                              _formatTime(moment.capturedAt ?? moment.createdAt),
                              style: context.labelSmall,
                            ),
                          ],
                        ),
                      ),
                      // Duration badge for audio
                      if (moment.type == MomentType.audio && moment.audioDuration != null)
                        _DurationBadge(duration: moment.audioDuration!),
                    ],
                  ),
                  // Content based on type
                  if (_hasContent) ...[
                    const SizedBox(height: AppSpacing.sm),
                    _buildContent(context),
                  ],
                  // Media preview
                  if (moment.hasMedia) ...[
                    const SizedBox(height: AppSpacing.sm),
                    _MediaPreview(mediaUrls: moment.mediaUrls),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    ).animate()
      .fadeIn(delay: (50 * index).ms, duration: 300.ms)
      .slideX(begin: 0.05, end: 0, delay: (50 * index).ms);
  }
  
  bool get _hasContent {
    switch (moment.type) {
      case MomentType.text:
        return moment.textContent != null;
      case MomentType.audio:
        return moment.transcription != null;
      default:
        return false;
    }
  }
  
  Widget _buildContent(BuildContext context) {
    String? content;
    
    switch (moment.type) {
      case MomentType.text:
        content = moment.textContent;
        break;
      case MomentType.audio:
        content = moment.transcription;
        break;
      default:
        break;
    }
    
    if (content == null) return const SizedBox.shrink();
    
    return Text(
      content,
      style: context.bodySmall.copyWith(
        color: context.textSecondary,
      ),
      maxLines: 3,
      overflow: TextOverflow.ellipsis,
    );
  }
  
  String _formatTime(DateTime dateTime) {
    return DateFormat('HH:mm').format(dateTime);
  }
}

class _TimelineIndicator extends StatelessWidget {
  final MomentType type;
  
  const _TimelineIndicator({required this.type});
  
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: _getGradient(context),
          ),
        ),
        Container(
          width: 2,
          height: 60,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                context.primaryPurple.withValues(alpha: 0.5),
                context.primaryPurple.withValues(alpha: 0.1),
              ],
            ),
          ),
        ),
      ],
    );
  }
  
  LinearGradient _getGradient(BuildContext context) {
    switch (type) {
      case MomentType.audio:
        return context.accentGradient;
      case MomentType.photo:
      case MomentType.video:
        return context.cyanGradient;
      case MomentType.text:
        return context.primaryGradient;
    }
  }
}

class _TypeIcon extends StatelessWidget {
  final MomentType type;
  
  const _TypeIcon({required this.type});
  
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: context.surface,
        border: Border.all(color: context.glassBorder),
      ),
      child: Center(
        child: Icon(
          _getIcon(),
          size: 16,
          color: _getColor(context),
        ),
      ),
    );
  }
  
  IconData _getIcon() {
    switch (type) {
      case MomentType.audio:
        return LucideIcons.mic;
      case MomentType.photo:
        return LucideIcons.image;
      case MomentType.video:
        return LucideIcons.video;
      case MomentType.text:
        return LucideIcons.alignLeft;
    }
  }
  
  Color _getColor(BuildContext context) {
    switch (type) {
      case MomentType.audio:
        return context.accentCoral;
      case MomentType.photo:
      case MomentType.video:
        return context.accentCyan;
      case MomentType.text:
        return context.primaryPurple;
    }
  }
}

class _DurationBadge extends StatelessWidget {
  final Duration duration;
  
  const _DurationBadge({required this.duration});
  
  @override
  Widget build(BuildContext context) {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds % 60;
    final formatted = '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
    
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: context.accentCoral.withValues(alpha: 0.2),
        borderRadius: AppRadius.smallBorderRadius,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            LucideIcons.play,
            size: 10,
            color: context.accentCoral,
          ),
          const SizedBox(width: 4),
          Text(
            formatted,
            style: context.labelSmall.copyWith(
              color: context.accentCoral,
            ),
          ),
        ],
      ),
    );
  }
}

class _MediaPreview extends StatelessWidget {
  final List<String> mediaUrls;
  
  const _MediaPreview({required this.mediaUrls});
  
  @override
  Widget build(BuildContext context) {
    if (mediaUrls.isEmpty) return const SizedBox.shrink();
    
    if (mediaUrls.length == 1) {
      return ClipRRect(
        borderRadius: AppRadius.mediumBorderRadius,
        child: AspectRatio(
          aspectRatio: 16 / 9,
          child: Image.network(
            mediaUrls.first,
            fit: BoxFit.cover,
            errorBuilder: (_, error, stack) => _PlaceholderImage(),
          ),
        ),
      );
    }
    
    // Multiple images - show grid
    return SizedBox(
      height: 80,
      child: Row(
        children: [
          for (int i = 0; i < mediaUrls.take(3).length; i++) ...[
            if (i > 0) const SizedBox(width: AppSpacing.xs),
            Expanded(
              child: ClipRRect(
                borderRadius: AppRadius.smallBorderRadius,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(
                      mediaUrls[i],
                      fit: BoxFit.cover,
                      errorBuilder: (_, error, stack) => _PlaceholderImage(),
                    ),
                    if (i == 2 && mediaUrls.length > 3)
                      Container(
                        color: Colors.black.withValues(alpha: 0.6),
                        child: Center(
                          child: Text(
                            '+${mediaUrls.length - 3}',
                            style: context.titleSmall,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _PlaceholderImage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.surface,
      child: Center(
        child: Icon(
          LucideIcons.image,
          color: context.textTertiary,
        ),
      ),
    );
  }
}
