import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../common/widgets/glass_card.dart';

/// Écran Memory Hub - Recherche sémantique et suggestions IA
class MemoryHubScreen extends StatefulWidget {
  const MemoryHubScreen({super.key});
  
  @override
  State<MemoryHubScreen> createState() => _MemoryHubScreenState();
}

class _MemoryHubScreenState extends State<MemoryHubScreen> {
  final _searchController = TextEditingController();
  bool _hasSearched = false;
  
  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          // Header
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Memory Hub',
                    style: context.displaySmall,
                  ).animate()
                    .fadeIn(duration: 500.ms)
                    .slideX(begin: -0.1, end: 0),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Search and rediscover your memories',
                    style: context.bodyMedium,
                  ).animate()
                    .fadeIn(delay: 100.ms, duration: 500.ms),
                  const SizedBox(height: AppSpacing.lg),
                  // Search bar
                  _SearchBar(
                    controller: _searchController,
                    onSearch: (query) {
                      setState(() {
                        _hasSearched = query.isNotEmpty;
                      });
                    },
                  ).animate()
                    .fadeIn(delay: 200.ms, duration: 500.ms)
                    .slideY(begin: 0.1, end: 0),
                ],
              ),
            ),
          ),
          // Content based on search state
          if (!_hasSearched) ...[
            // AI Suggestions when not searching
            SliverToBoxAdapter(
              child: _SuggestionsSection(),
            ),
            SliverToBoxAdapter(
              child: _QuickAccessSection(),
            ),
            SliverToBoxAdapter(
              child: _RecentMemoriesSection(),
            ),
          ] else ...[
            // Search results
            SliverToBoxAdapter(
              child: _SearchResultsSection(query: _searchController.text),
            ),
          ],
          // Bottom padding
          const SliverToBoxAdapter(
            child: SizedBox(height: 120),
          ),
        ],
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onSearch;
  
  const _SearchBar({
    required this.controller,
    required this.onSearch,
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.surface,
        borderRadius: AppRadius.xlBorderRadius,
        border: Border.all(color: context.glassBorder),
        boxShadow: [
          BoxShadow(
            color: context.primaryPurple.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        onChanged: onSearch,
        style: context.bodyLarge.copyWith(
          color: context.textPrimary,
        ),
        decoration: InputDecoration(
          hintText: 'Search memories, people, places, emotions...',
          hintStyle: context.bodyMedium.copyWith(
            color: context.textTertiary,
          ),
          prefixIcon: Icon(
            LucideIcons.search,
            color: context.primaryPurple,
          ),
          suffixIcon: controller.text.isNotEmpty
              ? IconButton(
                  icon: Icon(LucideIcons.x, color: context.textTertiary),
                  onPressed: () {
                    controller.clear();
                    onSearch('');
                  },
                )
              : Icon(
                  LucideIcons.mic,
                  color: context.textTertiary,
                ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(AppSpacing.md),
        ),
      ),
    );
  }
}

class _SuggestionsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  gradient: context.primaryGradient,
                  borderRadius: AppRadius.smallBorderRadius,
                ),
                child: Icon(
                  LucideIcons.sparkles,
                  size: 14,
                  color: context.textOnGradient,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(
                'AI Suggestions',
                style: context.headlineSmall,
              ),
            ],
          ).animate()
            .fadeIn(delay: 300.ms, duration: 400.ms),
          const SizedBox(height: AppSpacing.md),
          // Suggestion cards
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _SuggestionCard(
                  icon: LucideIcons.heart,
                  title: 'Emotional Highlights',
                  description: 'Your most meaningful moments',
                  gradientType: 'accent',
                  index: 0,
                ),
                _SuggestionCard(
                  icon: LucideIcons.mapPin,
                  title: 'Places Visited',
                  description: 'Memories by location',
                  gradientType: 'cyan',
                  index: 1,
                ),
                _SuggestionCard(
                  icon: LucideIcons.users,
                  title: 'With Friends',
                  description: 'Shared experiences',
                  gradientType: 'primary',
                  index: 2,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SuggestionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final String gradientType;
  final int index;
  
  const _SuggestionCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.gradientType,
    required this.index,
  });
  
  @override
  Widget build(BuildContext context) {
    final gradient = _getGradient(context);
    
    return Container(
      width: 160,
      margin: EdgeInsets.only(
        right: AppSpacing.md,
        left: index == 0 ? 0 : 0,
      ),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: AppRadius.largeBorderRadius,
        boxShadow: [
          BoxShadow(
            color: gradient.colors.first.withValues(alpha: 0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: context.textOnGradient, size: 24),
            const SizedBox(height: AppSpacing.md),
            Text(
              title,
              style: context.titleSmall.copyWith(
                color: context.textOnGradient,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              description,
              style: context.bodySmall.copyWith(
                color: context.textOnGradient.withValues(alpha: 0.8),
              ),
            ),
          ],
        ),
      ),
    ).animate()
      .fadeIn(delay: (300 + index * 100).ms, duration: 400.ms)
      .slideX(begin: 0.1, end: 0, delay: (300 + index * 100).ms);
  }
  
  LinearGradient _getGradient(BuildContext context) {
    switch (gradientType) {
      case 'accent':
        return context.accentGradient;
      case 'cyan':
        return context.cyanGradient;
      default:
        return context.primaryGradient;
    }
  }
}

class _QuickAccessSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Quick Access',
            style: context.headlineSmall,
          ).animate()
            .fadeIn(delay: 500.ms, duration: 400.ms),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: const [
              _QuickAccessChip(
                icon: LucideIcons.calendar,
                label: 'This Week',
                index: 0,
              ),
              _QuickAccessChip(
                icon: LucideIcons.mic,
                label: 'Voice Notes',
                index: 1,
              ),
              _QuickAccessChip(
                icon: LucideIcons.image,
                label: 'Photos',
                index: 2,
              ),
              _QuickAccessChip(
                icon: LucideIcons.sparkles,
                label: 'Generated Stories',
                index: 3,
              ),
              _QuickAccessChip(
                icon: LucideIcons.star,
                label: 'Favorites',
                index: 4,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuickAccessChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final int index;
  
  const _QuickAccessChip({
    required this.icon,
    required this.label,
    required this.index,
  });
  
  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      borderRadius: AppRadius.full,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: context.primaryPurple),
          const SizedBox(width: AppSpacing.sm),
          Text(label, style: context.labelMedium),
        ],
      ),
    ).animate()
      .fadeIn(delay: (550 + index * 50).ms, duration: 300.ms)
      .scale(begin: const Offset(0.9, 0.9), delay: (550 + index * 50).ms);
  }
}

class _RecentMemoriesSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Recent Memories',
                style: context.headlineSmall,
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  'See all',
                  style: context.labelMedium.copyWith(
                    color: context.primaryPurple,
                  ),
                ),
              ),
            ],
          ).animate()
            .fadeIn(delay: 700.ms, duration: 400.ms),
          const SizedBox(height: AppSpacing.md),
          // Recent memory items
          const _RecentMemoryItem(
            title: 'Arrivée au Japon',
            storySpace: 'Voyage au Japon',
            type: 'Voice Note',
            timeAgo: '2 days ago',
            index: 0,
          ),
          const _RecentMemoryItem(
            title: 'Shibuya Crossing',
            storySpace: 'Voyage au Japon',
            type: 'Photo',
            timeAgo: '2 days ago',
            index: 1,
          ),
          const _RecentMemoryItem(
            title: 'Réflexions sur la culture',
            storySpace: 'Voyage au Japon',
            type: 'Text',
            timeAgo: '3 days ago',
            index: 2,
          ),
        ],
      ),
    );
  }
}

class _RecentMemoryItem extends StatelessWidget {
  final String title;
  final String storySpace;
  final String type;
  final String timeAgo;
  final int index;
  
  const _RecentMemoryItem({
    required this.title,
    required this.storySpace,
    required this.type,
    required this.timeAgo,
    required this.index,
  });
  
  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      onTap: () {},
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: context.surface,
              borderRadius: AppRadius.mediumBorderRadius,
            ),
            child: Center(
              child: Icon(
                _getIcon(),
                size: 20,
                color: _getColor(context),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: context.titleSmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Text(
                      storySpace,
                      style: context.bodySmall,
                    ),
                    Text(
                      ' • ',
                      style: context.bodySmall,
                    ),
                    Text(
                      timeAgo,
                      style: context.bodySmall,
                    ),
                  ],
                ),
              ],
            ),
          ),
          Icon(
            LucideIcons.chevronRight,
            color: context.textTertiary,
            size: 20,
          ),
        ],
      ),
    ).animate()
      .fadeIn(delay: (750 + index * 100).ms, duration: 400.ms)
      .slideX(begin: 0.05, end: 0, delay: (750 + index * 100).ms);
  }
  
  IconData _getIcon() {
    switch (type) {
      case 'Voice Note':
        return LucideIcons.mic;
      case 'Photo':
        return LucideIcons.image;
      case 'Video':
        return LucideIcons.video;
      default:
        return LucideIcons.alignLeft;
    }
  }
  
  Color _getColor(BuildContext context) {
    switch (type) {
      case 'Voice Note':
        return context.accentCoral;
      case 'Photo':
      case 'Video':
        return context.accentCyan;
      default:
        return context.primaryPurple;
    }
  }
}

class _SearchResultsSection extends StatelessWidget {
  final String query;
  
  const _SearchResultsSection({required this.query});
  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Results for "$query"',
            style: context.headlineSmall,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Searching across all your memories...',
            style: context.bodySmall,
          ),
          const SizedBox(height: AppSpacing.xl),
          // Placeholder for search results
          Center(
            child: Column(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: context.surface,
                  ),
                  child: Center(
                    child: Icon(
                      LucideIcons.search,
                      size: 32,
                      color: context.textTertiary,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'AI-powered search coming soon',
                  style: context.titleMedium,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'This feature will search across all your\nmoments, transcriptions, and generated stories',
                  style: context.bodySmall,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate()
      .fadeIn(duration: 400.ms);
  }
}
