import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../routing/route_names.dart';
import '../../common/widgets/gradient_background.dart';
import '../../common/widgets/glass_card.dart';
import '../../common/widgets/app_button.dart';
import '../../common/widgets/moment_input_bar.dart';
import 'story_details_viewmodel.dart';
import 'widgets/moment_tile.dart';
import 'widgets/chapter_tile.dart';

/// Écran de détails d'un Story Space avec timeline
class StoryDetailsScreen extends ConsumerWidget {
  final String storyId;
  
  const StoryDetailsScreen({
    super.key,
    required this.storyId,
  });
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(storyDetailsViewModelProvider(storyId));
    
    return Scaffold(
      body: GradientBackground(
        child: state.isLoading
            ? Center(
                child: CircularProgressIndicator(
                  color: context.primaryPurple,
                ),
              )
            : state.errorMessage != null
                ? _ErrorView(
                    message: state.errorMessage!,
                    onRetry: () => ref
                        .read(storyDetailsViewModelProvider(storyId).notifier)
                        .refresh(),
                  )
                : state.storySpace == null
                    ? const Center(child: Text('Story not found'))
                    : _StoryContent(storyId: storyId),
      ),
      // Input bar at bottom
      bottomSheet: state.storySpace != null
          ? Container(
              color: Colors.transparent,
              child: MomentInputBar(
                onTextSubmit: (text) {
                  ref
                      .read(storyDetailsViewModelProvider(storyId).notifier)
                      .addTextMoment(text);
                },
                onAudioTap: () {
                  // TODO: Implémenter l'enregistrement audio
                },
                onPhotoTap: () {
                  // TODO: Implémenter l'ajout de photo
                },
                onVideoTap: () {
                  // TODO: Implémenter l'ajout de vidéo
                },
              ),
            )
          : null,
    );
  }
}

class _StoryContent extends ConsumerWidget {
  final String storyId;
  
  const _StoryContent({required this.storyId});
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(storyDetailsViewModelProvider(storyId));
    final storySpace = state.storySpace!;
    
    return CustomScrollView(
      slivers: [
        // App Bar
        SliverAppBar(
          expandedHeight: 200,
          pinned: true,
          backgroundColor: Colors.transparent,
          leading: AppIconButton(
            icon: LucideIcons.arrowLeft,
            onPressed: () => context.pop(),
          ).animate().fadeIn(duration: 300.ms),
          actions: [
            AppIconButton(
              icon: LucideIcons.moreVertical,
              onPressed: () {
                _showOptionsSheet(context);
              },
            ).animate().fadeIn(delay: 100.ms, duration: 300.ms),
            const SizedBox(width: AppSpacing.sm),
          ],
          flexibleSpace: FlexibleSpaceBar(
            background: _HeaderImage(
              imageUrl: storySpace.coverImageUrl,
              title: storySpace.title,
            ),
          ),
        ),
        // Story info
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Text(
                  storySpace.title,
                  style: context.displaySmall,
                ).animate()
                  .fadeIn(duration: 400.ms)
                  .slideY(begin: 0.1, end: 0),
                // Description
                if (storySpace.description != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    storySpace.description!,
                    style: context.bodyMedium,
                  ).animate()
                    .fadeIn(delay: 100.ms, duration: 400.ms),
                ],
                const SizedBox(height: AppSpacing.md),
                // Stats
                _StatsRow(
                  momentCount: storySpace.momentCount,
                  chapterCount: storySpace.chapterCount,
                  createdAt: storySpace.createdAt,
                ).animate()
                  .fadeIn(delay: 200.ms, duration: 400.ms),
                const SizedBox(height: AppSpacing.lg),
                // Generate button
                if (storySpace.moments.isNotEmpty)
                  _GenerateButton(
                    onPressed: () {
                      ref
                          .read(storyDetailsViewModelProvider(storyId).notifier)
                          .triggerAIGeneration();
                    },
                  ).animate()
                    .fadeIn(delay: 300.ms, duration: 400.ms)
                    .slideY(begin: 0.1, end: 0),
              ],
            ),
          ),
        ),
        // Timeline header
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: Row(
              children: [
                Text(
                  'Timeline',
                  style: context.headlineSmall,
                ),
                const Spacer(),
                Text(
                  '${state.timelineItems.length} items',
                  style: context.labelSmall,
                ),
              ],
            ).animate()
              .fadeIn(delay: 400.ms, duration: 400.ms),
          ),
        ),
        const SliverToBoxAdapter(
          child: SizedBox(height: AppSpacing.md),
        ),
        // Timeline items grouped by day
        if (state.timelineItems.isEmpty)
          SliverToBoxAdapter(
            child: _EmptyTimeline(),
          )
        else
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final entries = state.itemsByDay.entries.toList();
                // Sort by date descending
                entries.sort((a, b) => b.key.compareTo(a.key));
                
                if (index >= entries.length) return null;
                
                final entry = entries[index];
                final dayDate = entry.key;
                final items = entry.value;
                
                return _DaySection(
                  date: dayDate,
                  items: items,
                  storyId: storyId,
                );
              },
              childCount: state.itemsByDay.length,
            ),
          ),
        // Bottom padding for input bar
        const SliverToBoxAdapter(
          child: SizedBox(height: 200),
        ),
      ],
    );
  }
  
  void _showOptionsSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        margin: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: context.backgroundElevated,
          borderRadius: AppRadius.xlBorderRadius,
          border: Border.all(color: context.glassBorder),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: AppSpacing.md),
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: context.textTertiary,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            ListTile(
              leading: Icon(LucideIcons.edit, color: context.textSecondary),
              title: Text('Edit Story', style: context.bodyLarge),
              onTap: () => Navigator.pop(ctx),
            ),
            ListTile(
              leading: Icon(LucideIcons.share, color: context.textSecondary),
              title: Text('Share', style: context.bodyLarge),
              onTap: () => Navigator.pop(ctx),
            ),
            ListTile(
              leading: Icon(LucideIcons.trash, color: context.error),
              title: Text('Delete', style: context.bodyLarge.copyWith(color: context.error)),
              onTap: () => Navigator.pop(ctx),
            ),
            const SizedBox(height: AppSpacing.lg),
          ],
        ),
      ),
    );
  }
}

class _HeaderImage extends StatelessWidget {
  final String? imageUrl;
  final String title;
  
  const _HeaderImage({
    this.imageUrl,
    required this.title,
  });
  
  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Image or gradient
        if (imageUrl != null)
          Image.network(
            imageUrl!,
            fit: BoxFit.cover,
            errorBuilder: (_, error, stack) => _GradientPlaceholder(),
          )
        else
          _GradientPlaceholder(),
        // Gradient overlay
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                context.backgroundColor.withValues(alpha: 0.8),
                context.backgroundColor,
              ],
              stops: const [0.0, 0.7, 1.0],
            ),
          ),
        ),
      ],
    );
  }
}

class _GradientPlaceholder extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: context.primaryGradient,
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  final int momentCount;
  final int chapterCount;
  final DateTime createdAt;
  
  const _StatsRow({
    required this.momentCount,
    required this.chapterCount,
    required this.createdAt,
  });
  
  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _StatItem(
            icon: LucideIcons.mic,
            value: momentCount.toString(),
            label: 'Moments',
          ),
          const _Divider(),
          _StatItem(
            icon: LucideIcons.sparkles,
            value: chapterCount.toString(),
            label: 'Chapters',
          ),
          const _Divider(),
          _StatItem(
            icon: LucideIcons.calendar,
            value: DateFormat('MMM d').format(createdAt),
            label: 'Created',
          ),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();
  
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 24,
      width: 1,
      color: context.glassBorder,
    );
  }
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  
  const _StatItem({
    required this.icon,
    required this.value,
    required this.label,
  });
  
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: context.primaryPurple),
            const SizedBox(width: 4),
            Text(value, style: context.titleSmall),
          ],
        ),
        Text(label, style: context.labelSmall),
      ],
    );
  }
}

class _GenerateButton extends StatelessWidget {
  final VoidCallback onPressed;
  
  const _GenerateButton({required this.onPressed});
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          gradient: context.accentGradient,
          borderRadius: AppRadius.largeBorderRadius,
          boxShadow: context.glowShadow(context.accentCoral),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              LucideIcons.sparkles,
              color: context.textOnGradient,
            ),
            const SizedBox(width: AppSpacing.sm),
            Text(
              'Generate Story with AI',
              style: context.labelLarge.copyWith(
                color: context.textOnGradient,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DaySection extends StatelessWidget {
  final DateTime date;
  final List<TimelineItem> items;
  final String storyId;
  
  const _DaySection({
    required this.date,
    required this.items,
    required this.storyId,
  });
  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Day header
          Padding(
            padding: const EdgeInsets.only(
              left: 28, // Align with content
              bottom: AppSpacing.sm,
            ),
            child: Text(
              _formatDayHeader(date),
              style: context.labelMedium.copyWith(
                color: context.primaryPurple,
              ),
            ),
          ),
          // Items
          ...items.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            
            if (item.isMoment) {
              return Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: MomentTile(
                  moment: item.moment!,
                  index: index,
                ),
              );
            } else {
              return Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: ChapterTile(
                  chapter: item.chapter!,
                  index: index,
                  onTap: () {
                    context.pushNamed(
                      RouteNames.storyGenerated,
                      pathParameters: {
                        'storyId': storyId,
                        'chapterId': item.chapter!.id,
                      },
                    );
                  },
                ),
              );
            }
          }),
        ],
      ),
    );
  }
  
  String _formatDayHeader(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final dateOnly = DateTime(date.year, date.month, date.day);
    
    if (dateOnly == today) {
      return 'Today';
    } else if (dateOnly == yesterday) {
      return 'Yesterday';
    } else {
      return DateFormat('EEEE, MMMM d').format(date);
    }
  }
}

class _EmptyTimeline extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: context.surface,
              border: Border.all(color: context.glassBorder),
            ),
            child: Center(
              child: Icon(
                LucideIcons.mic,
                size: 32,
                color: context.textTertiary,
              ),
            ),
          ).animate()
            .fadeIn(duration: 400.ms)
            .scale(begin: const Offset(0.8, 0.8)),
          const SizedBox(height: AppSpacing.md),
          Text(
            'No moments yet',
            style: context.titleMedium,
          ).animate()
            .fadeIn(delay: 100.ms, duration: 400.ms),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Start capturing your story by adding\nvoice notes, photos, or text',
            style: context.bodySmall,
            textAlign: TextAlign.center,
          ).animate()
            .fadeIn(delay: 200.ms, duration: 400.ms),
        ],
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  
  const _ErrorView({
    required this.message,
    required this.onRetry,
  });
  
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              LucideIcons.alertCircle,
              size: 64,
              color: context.error,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(message, style: context.bodyMedium),
            const SizedBox(height: AppSpacing.lg),
            AppButton(
              label: 'Try Again',
              variant: AppButtonVariant.secondary,
              onPressed: onRetry,
            ),
          ],
        ),
      ),
    );
  }
}

class AppIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  
  const AppIconButton({
    super.key,
    required this.icon,
    this.onPressed,
  });
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 40,
        height: 40,
        margin: const EdgeInsets.all(AppSpacing.sm),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: context.backgroundElevated.withValues(alpha: 0.8),
          border: Border.all(color: context.glassBorder),
        ),
        child: Center(
          child: Icon(icon, size: 20, color: context.textPrimary),
        ),
      ),
    );
  }
}
