import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../data/models/generated_chapter.dart';
import '../../../data/repositories/mock_repository.dart';
import '../../common/widgets/gradient_background.dart';
import '../../common/widgets/glass_card.dart';

/// Provider pour charger un chapitre spécifique
final chapterProvider = FutureProvider.family<GeneratedChapter?, (String, String)>(
  (ref, params) async {
    final (storyId, chapterId) = params;
    final chapters = await MockRepository.getChaptersForStorySpace(storyId);
    return chapters.where((c) => c.id == chapterId).firstOrNull;
  },
);

/// Écran de lecture d'une histoire générée
class StoryGeneratedScreen extends ConsumerWidget {
  final String storyId;
  final String chapterId;
  
  const StoryGeneratedScreen({
    super.key,
    required this.storyId,
    required this.chapterId,
  });
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chapterAsync = ref.watch(chapterProvider((storyId, chapterId)));
    
    return Scaffold(
      body: GradientBackground(
        showOrbs: false,
        child: chapterAsync.when(
          loading: () => Center(
            child: CircularProgressIndicator(color: context.primaryPurple),
          ),
          error: (error, stack) => Center(
            child: Text('Error: $error', style: context.bodyMedium),
          ),
          data: (chapter) {
            if (chapter == null) {
              return const Center(
                child: Text('Chapter not found'),
              );
            }
            return _StoryReader(chapter: chapter);
          },
        ),
      ),
    );
  }
}

class _StoryReader extends StatefulWidget {
  final GeneratedChapter chapter;
  
  const _StoryReader({required this.chapter});
  
  @override
  State<_StoryReader> createState() => _StoryReaderState();
}

class _StoryReaderState extends State<_StoryReader> {
  final ScrollController _scrollController = ScrollController();
  double _scrollProgress = 0;
  
  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }
  
  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
  
  void _onScroll() {
    if (_scrollController.hasClients) {
      final maxScroll = _scrollController.position.maxScrollExtent;
      final currentScroll = _scrollController.offset;
      setState(() {
        _scrollProgress = maxScroll > 0 ? (currentScroll / maxScroll) : 0;
      });
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Content
        CustomScrollView(
          controller: _scrollController,
          slivers: [
            // App Bar
            SliverAppBar(
              expandedHeight: 280,
              pinned: true,
              backgroundColor: context.backgroundColor,
              leading: _BackButton(),
              actions: [
                _ActionButton(
                  icon: LucideIcons.share,
                  onPressed: () {},
                ),
                _ActionButton(
                  icon: LucideIcons.bookmark,
                  onPressed: () {},
                ),
                const SizedBox(width: AppSpacing.sm),
              ],
              flexibleSpace: FlexibleSpaceBar(
                background: _HeroHeader(chapter: widget.chapter),
              ),
            ),
            // Story content
            SliverToBoxAdapter(
              child: _StoryContent(chapter: widget.chapter),
            ),
            // Footer
            SliverToBoxAdapter(
              child: _StoryFooter(chapter: widget.chapter),
            ),
            // Bottom padding
            const SliverToBoxAdapter(
              child: SizedBox(height: 100),
            ),
          ],
        ),
        // Progress bar
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: SafeArea(
            child: _ReadingProgress(progress: _scrollProgress),
          ),
        ),
        // Audio narration FAB (si disponible)
        if (widget.chapter.hasAudioNarration)
          Positioned(
            bottom: AppSpacing.xl,
            right: AppSpacing.md,
            child: _AudioNarrationFAB(),
          ),
      ],
    );
  }
}

class _HeroHeader extends StatelessWidget {
  final GeneratedChapter chapter;
  
  const _HeroHeader({required this.chapter});
  
  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Background gradient
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                context.isDarkMode ? const Color(0xFF1A1A2E) : const Color(0xFFE8E8F0),
                context.backgroundColor,
              ],
            ),
          ),
        ),
        // Decorative elements
        Positioned(
          top: -50,
          right: -50,
          child: Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  context.primaryPurple.withValues(alpha: 0.2),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
        // Content
        Positioned(
          left: AppSpacing.lg,
          right: AppSpacing.lg,
          bottom: AppSpacing.xl,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Chapter badge
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  gradient: context.primaryGradient,
                  borderRadius: AppRadius.smallBorderRadius,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      LucideIcons.sparkles,
                      size: 14,
                      color: context.textOnGradient,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'Chapter ${chapter.chapterNumber}',
                      style: context.labelMedium.copyWith(
                        color: context.textOnGradient,
                      ),
                    ),
                  ],
                ),
              ).animate()
                .fadeIn(duration: 500.ms)
                .slideX(begin: -0.1, end: 0),
              const SizedBox(height: AppSpacing.md),
              // Title
              Text(
                chapter.title,
                style: context.storyTitle,
              ).animate()
                .fadeIn(delay: 100.ms, duration: 500.ms)
                .slideY(begin: 0.1, end: 0),
              const SizedBox(height: AppSpacing.sm),
              // Meta info
              Row(
                children: [
                  Icon(
                    LucideIcons.clock,
                    size: 14,
                    color: context.textTertiary,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${chapter.estimatedReadTime.inMinutes} min read',
                    style: context.bodySmall,
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Icon(
                    LucideIcons.fileText,
                    size: 14,
                    color: context.textTertiary,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${chapter.wordCount} words',
                    style: context.bodySmall,
                  ),
                ],
              ).animate()
                .fadeIn(delay: 200.ms, duration: 500.ms),
            ],
          ),
        ),
      ],
    );
  }
}

class _StoryContent extends StatelessWidget {
  final GeneratedChapter chapter;
  
  const _StoryContent({required this.chapter});
  
  @override
  Widget build(BuildContext context) {
    // Split content into paragraphs
    final paragraphs = chapter.content.split('\n\n');
    
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Drop cap first letter (stylistic choice)
          if (paragraphs.isNotEmpty)
            _FirstParagraph(text: paragraphs.first),
          // Remaining paragraphs
          ...paragraphs.skip(1).map((paragraph) {
            return Padding(
              padding: const EdgeInsets.only(top: AppSpacing.lg),
              child: Text(
                paragraph,
                style: context.storyBody,
              ),
            );
          }),
        ],
      ),
    ).animate()
      .fadeIn(delay: 300.ms, duration: 600.ms);
  }
}

class _FirstParagraph extends StatelessWidget {
  final String text;
  
  const _FirstParagraph({required this.text});
  
  @override
  Widget build(BuildContext context) {
    if (text.isEmpty) return const SizedBox.shrink();
    
    final firstLetter = text[0];
    final restOfText = text.substring(1);
    
    return RichText(
      text: TextSpan(
        children: [
          // Drop cap
          TextSpan(
            text: firstLetter,
            style: context.storyTitle.copyWith(
              fontSize: 64,
              height: 0.8,
              color: context.primaryPurple,
            ),
          ),
          // Rest of paragraph
          TextSpan(
            text: restOfText,
            style: context.storyBody,
          ),
        ],
      ),
    );
  }
}

class _StoryFooter extends StatelessWidget {
  final GeneratedChapter chapter;
  
  const _StoryFooter({required this.chapter});
  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        children: [
          Divider(color: context.glassBorder),
          const SizedBox(height: AppSpacing.lg),
          // AI Attribution
          GlassCard(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: context.primaryGradient,
                  ),
                  child: Center(
                    child: Icon(
                      LucideIcons.sparkles,
                      size: 20,
                      color: context.textOnGradient,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Generated by MemoirAI',
                        style: context.titleSmall,
                      ),
                      Text(
                        'Based on ${chapter.sourceMomentIds.length} captured moments',
                        style: context.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          // Actions
          Row(
            children: [
              Expanded(
                child: _FooterAction(
                  icon: LucideIcons.thumbsUp,
                  label: 'Love it',
                  onTap: () {},
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: _FooterAction(
                  icon: LucideIcons.edit,
                  label: 'Edit',
                  onTap: () {},
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: _FooterAction(
                  icon: LucideIcons.refreshCw,
                  label: 'Regenerate',
                  onTap: () {},
                ),
              ),
            ],
          ),
        ],
      ),
    ).animate()
      .fadeIn(delay: 500.ms, duration: 500.ms);
  }
}

class _FooterAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  
  const _FooterAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        decoration: BoxDecoration(
          color: context.surface,
          borderRadius: AppRadius.mediumBorderRadius,
          border: Border.all(color: context.glassBorder),
        ),
        child: Column(
          children: [
            Icon(icon, size: 20, color: context.textSecondary),
            const SizedBox(height: 4),
            Text(label, style: context.labelSmall),
          ],
        ),
      ),
    );
  }
}

class _ReadingProgress extends StatelessWidget {
  final double progress;
  
  const _ReadingProgress({required this.progress});
  
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 2,
      margin: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      decoration: BoxDecoration(
        color: context.surface,
        borderRadius: BorderRadius.circular(1),
      ),
      child: FractionallySizedBox(
        alignment: Alignment.centerLeft,
        widthFactor: progress.clamp(0.0, 1.0),
        child: Container(
          decoration: BoxDecoration(
            gradient: context.primaryGradient,
            borderRadius: BorderRadius.circular(1),
          ),
        ),
      ),
    );
  }
}

class _BackButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).pop(),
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
          child: Icon(
            LucideIcons.arrowLeft,
            size: 20,
            color: context.textPrimary,
          ),
        ),
      ),
    ).animate()
      .fadeIn(duration: 300.ms);
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  
  const _ActionButton({
    required this.icon,
    required this.onPressed,
  });
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 40,
        height: 40,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: context.backgroundElevated.withValues(alpha: 0.8),
          border: Border.all(color: context.glassBorder),
        ),
        child: Center(
          child: Icon(icon, size: 18, color: context.textPrimary),
        ),
      ),
    );
  }
}

class _AudioNarrationFAB extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // TODO: Start audio narration
      },
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: context.accentGradient,
          boxShadow: context.glowShadow(context.accentCoral),
        ),
        child: Center(
          child: Icon(
            LucideIcons.headphones,
            size: 28,
            color: context.textOnGradient,
          ),
        ),
      ),
    ).animate()
      .fadeIn(delay: 600.ms, duration: 400.ms)
      .scale(begin: const Offset(0.5, 0.5));
  }
}
