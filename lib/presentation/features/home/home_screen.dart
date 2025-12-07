import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../routing/route_names.dart';
import '../../../shared/enums.dart';
import '../../common/widgets/glass_card.dart';
import '../../common/widgets/story_space_list_card.dart';
import '../../common/widgets/app_button.dart';
import 'home_viewmodel.dart';
import 'widgets/filter_chips_bar.dart';
import 'widgets/smart_suggestion_card.dart';

/// Écran principal - Liste des Story Spaces
/// 
/// Affiche:
/// - Header avec titre et bouton de création
/// - Quick stats card avec statistiques globales
/// - Smart suggestion card avec suggestions IA
/// - Filter chips bar pour filtrer les stories
/// - Liste des stories en format carte horizontale
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(homeViewModelProvider);
    
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          // Header avec titre et stats
          SliverToBoxAdapter(
            child: _Header(),
          ),
          // Smart Suggestion Card
          if (state.currentSuggestion != null && !state.isLoading)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: SmartSuggestionCard(
                  suggestion: state.currentSuggestion,
                  onTap: () {
                    final storyId = state.currentSuggestion?.storyId;
                    if (storyId != null) {
                      context.pushNamed(
                        RouteNames.storyDetails,
                        pathParameters: {'id': storyId},
                      );
                    }
                  },
                  onNext: () {
                    ref.read(homeViewModelProvider.notifier).nextSuggestion();
                  },
                ),
              ),
            ),
          // Filter Chips Bar
          if (!state.isLoading && state.storySpaces.isNotEmpty)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: FilterChipsBar(
                  selectedFilter: state.selectedFilter,
                  onFilterChanged: (filter) {
                    ref.read(homeViewModelProvider.notifier).setFilter(filter);
                  },
                  onSmartFilterTap: () {
                    // TODO: Implémenter le filtrage intelligent
                    _showSmartFilterSheet(context);
                  },
                ),
              ),
            ),
          // Contenu principal
          if (state.isLoading)
            SliverFillRemaining(
              child: Center(
                child: CircularProgressIndicator(
                  color: context.primaryPurple,
                ),
              ),
            )
          else if (state.errorMessage != null)
            SliverFillRemaining(
              child: _ErrorView(
                message: state.errorMessage!,
                onRetry: () => ref.read(homeViewModelProvider.notifier).refresh(),
              ),
            )
          else if (state.storySpaces.isEmpty)
            const SliverFillRemaining(
              child: _EmptyView(),
            )
          else if (state.filteredStorySpaces.isEmpty)
            SliverFillRemaining(
              child: _NoResultsView(
                filter: state.selectedFilter,
                onClearFilter: () {
                  ref.read(homeViewModelProvider.notifier).setFilter(StoryFilter.all);
                },
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final space = state.filteredStorySpaces[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: StorySpaceListCard(
                        storySpace: space,
                        index: index,
                        onTap: () {
                          context.pushNamed(
                            RouteNames.storyDetails,
                            pathParameters: {'id': space.id},
                          );
                        },
                        onFavoriteToggle: () {
                          ref.read(homeViewModelProvider.notifier)
                              .toggleFavorite(space.id);
                        },
                      ),
                    );
                  },
                  childCount: state.filteredStorySpaces.length,
                ),
              ),
            ),
          // Espace pour le bottom nav
          const SliverToBoxAdapter(
            child: SizedBox(height: 100),
          ),
        ],
      ),
    );
  }
  
  void _showSmartFilterSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        margin: const EdgeInsets.all(AppSpacing.md),
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: context.backgroundElevated,
          borderRadius: AppRadius.xlBorderRadius,
          border: Border.all(color: context.glassBorder),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: context.textTertiary,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Icon(
              LucideIcons.sparkles,
              size: 48,
              color: context.primaryPurple,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              'Filtrage Intelligent',
              style: context.headlineMedium,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Cette fonctionnalité sera disponible prochainement.\nL\'IA analysera vos stories pour vous proposer des tris pertinents.',
              style: context.bodySmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.lg),
            AppButton(
              label: 'Compris',
              variant: AppButtonVariant.secondary,
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Titre et bouton créer
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Your Stories',
                    style: context.displaySmall,
                  ).animate()
                    .fadeIn(duration: 500.ms)
                    .slideX(begin: -0.1, end: 0),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Capture moments, create memories',
                    style: context.bodyMedium,
                  ).animate()
                    .fadeIn(delay: 200.ms, duration: 500.ms)
                    .slideX(begin: -0.1, end: 0),
                ],
              ),
              _CreateButton()
                .animate()
                .fadeIn(delay: 300.ms, duration: 500.ms)
                .scale(begin: const Offset(0.8, 0.8), end: const Offset(1, 1)),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          // Quick stats card
          _QuickStatsCard()
            .animate()
            .fadeIn(delay: 400.ms, duration: 500.ms)
            .slideY(begin: 0.2, end: 0),
        ],
      ),
    );
  }
}

class _CreateButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _showCreateStorySheet(context);
      },
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          gradient: context.primaryGradient,
          shape: BoxShape.circle,
          boxShadow: context.glowShadow(context.primaryPurple),
        ),
        child: Icon(
          LucideIcons.plus,
          color: context.textOnGradient,
          size: 28,
        ),
      ),
    );
  }
  
  void _showCreateStorySheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const _CreateStorySheet(),
    );
  }
}

class _QuickStatsCard extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(homeViewModelProvider);
    final totalMoments = state.storySpaces.fold<int>(
      0, (sum, space) => sum + space.momentCount,
    );
    final totalChapters = state.storySpaces.fold<int>(
      0, (sum, space) => sum + space.chapterCount,
    );
    
    return GlassCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _StatItem(
            icon: LucideIcons.bookOpen,
            value: state.storySpaces.length.toString(),
            label: 'Stories',
          ),
          const _StatDivider(),
          _StatItem(
            icon: LucideIcons.mic,
            value: totalMoments.toString(),
            label: 'Moments',
          ),
          const _StatDivider(),
          _StatItem(
            icon: LucideIcons.sparkles,
            value: totalChapters.toString(),
            label: 'Chapters',
          ),
        ],
      ),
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
            Icon(
              icon,
              size: 18,
              color: context.primaryPurple,
            ),
            const SizedBox(width: AppSpacing.xs),
            Text(
              value,
              style: context.headlineMedium,
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: context.labelSmall,
        ),
      ],
    );
  }
}

class _StatDivider extends StatelessWidget {
  const _StatDivider();
  
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 30,
      width: 1,
      color: context.glassBorder,
    );
  }
}

class _EmptyView extends StatelessWidget {
  const _EmptyView();
  
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: context.primaryGradient.scale(0.3),
              ),
              child: Icon(
                LucideIcons.bookOpen,
                size: 48,
                color: context.textOnGradient,
              ),
            ).animate()
              .fadeIn(duration: 500.ms)
              .scale(begin: const Offset(0.5, 0.5)),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'Start Your First Story',
              style: context.headlineMedium,
              textAlign: TextAlign.center,
            ).animate()
              .fadeIn(delay: 200.ms, duration: 500.ms),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Capture your moments and let AI transform them into beautiful stories',
              style: context.bodyMedium,
              textAlign: TextAlign.center,
            ).animate()
              .fadeIn(delay: 300.ms, duration: 500.ms),
            const SizedBox(height: AppSpacing.xl),
            AppButton(
              label: 'Create Story Space',
              leadingIcon: LucideIcons.plus,
              onPressed: () {
                _showCreateStorySheet(context);
              },
            ).animate()
              .fadeIn(delay: 400.ms, duration: 500.ms)
              .slideY(begin: 0.2, end: 0),
          ],
        ),
      ),
    );
  }
  
  void _showCreateStorySheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const _CreateStorySheet(),
    );
  }
}

/// Vue affichée quand le filtre ne retourne aucun résultat
class _NoResultsView extends StatelessWidget {
  final StoryFilter filter;
  final VoidCallback onClearFilter;
  
  const _NoResultsView({
    required this.filter,
    required this.onClearFilter,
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
              _getIconForFilter(filter),
              size: 64,
              color: context.textTertiary,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              _getTitleForFilter(filter),
              style: context.headlineMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              _getMessageForFilter(filter),
              style: context.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.lg),
            AppButton(
              label: 'Voir toutes les stories',
              variant: AppButtonVariant.secondary,
              onPressed: onClearFilter,
            ),
          ],
        ),
      ),
    );
  }
  
  IconData _getIconForFilter(StoryFilter filter) {
    switch (filter) {
      case StoryFilter.all:
        return LucideIcons.layers;
      case StoryFilter.recentlyFed:
        return LucideIcons.clock;
      case StoryFilter.inactive:
        return LucideIcons.moon;
      case StoryFilter.favorites:
        return LucideIcons.star;
    }
  }
  
  String _getTitleForFilter(StoryFilter filter) {
    switch (filter) {
      case StoryFilter.all:
        return 'Aucune story';
      case StoryFilter.recentlyFed:
        return 'Pas de stories récentes';
      case StoryFilter.inactive:
        return 'Pas de stories inactives';
      case StoryFilter.favorites:
        return 'Pas de favoris';
    }
  }
  
  String _getMessageForFilter(StoryFilter filter) {
    switch (filter) {
      case StoryFilter.all:
        return 'Commencez par créer votre première story';
      case StoryFilter.recentlyFed:
        return 'Aucune story n\'a été alimentée ces derniers jours';
      case StoryFilter.inactive:
        return 'Toutes vos stories sont actives. Bravo !';
      case StoryFilter.favorites:
        return 'Appuyez sur l\'étoile pour ajouter une story aux favoris';
    }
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
            Text(
              'Oops!',
              style: context.headlineMedium,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              message,
              style: context.bodyMedium,
              textAlign: TextAlign.center,
            ),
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

/// Bottom Sheet pour créer un nouveau Story Space
class _CreateStorySheet extends StatefulWidget {
  const _CreateStorySheet();
  
  @override
  State<_CreateStorySheet> createState() => _CreateStorySheetState();
}

class _CreateStorySheetState extends State<_CreateStorySheet> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  
  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(AppSpacing.md),
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      decoration: BoxDecoration(
        color: context.backgroundElevated,
        borderRadius: AppRadius.xlBorderRadius,
        border: Border.all(color: context.glassBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Handle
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
            const SizedBox(height: AppSpacing.lg),
            // Title
            Text(
              'Create New Story',
              style: context.headlineMedium,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Give your story space a name and start capturing moments',
              style: context.bodySmall,
            ),
            const SizedBox(height: AppSpacing.lg),
            // Title input
            TextField(
              controller: _titleController,
              style: context.bodyLarge.copyWith(
                color: context.textPrimary,
              ),
              decoration: InputDecoration(
                labelText: 'Story Title',
                labelStyle: context.labelMedium.copyWith(
                  color: context.textSecondary,
                ),
                hintText: 'e.g., Summer Road Trip 2024',
                hintStyle: context.bodyMedium.copyWith(
                  color: context.textTertiary,
                ),
                prefixIcon: Icon(
                  LucideIcons.bookOpen,
                  color: context.textTertiary,
                ),
              ),
              autofocus: true,
            ),
            const SizedBox(height: AppSpacing.md),
            // Description input (optional)
            TextField(
              controller: _descriptionController,
              style: context.bodyLarge.copyWith(
                color: context.textPrimary,
              ),
              maxLines: 2,
              decoration: InputDecoration(
                labelText: 'Description (optional)',
                labelStyle: context.labelMedium.copyWith(
                  color: context.textSecondary,
                ),
                hintText: 'What\'s this story about?',
                hintStyle: context.bodyMedium.copyWith(
                  color: context.textTertiary,
                ),
                prefixIcon: Padding(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: Icon(
                    LucideIcons.alignLeft,
                    color: context.textTertiary,
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            // Create button
            AppButton(
              label: 'Create Story Space',
              leadingIcon: LucideIcons.sparkles,
              fullWidth: true,
              onPressed: () {
                // TODO: Implémenter la création
                Navigator.pop(context);
              },
            ),
            const SizedBox(height: AppSpacing.md),
          ],
        ),
      ),
    ).animate()
      .fadeIn(duration: 300.ms)
      .slideY(begin: 0.1, end: 0);
  }
}

// Extension pour scale un gradient
extension GradientExtension on LinearGradient {
  LinearGradient scale(double opacity) {
    return LinearGradient(
      begin: begin,
      end: end,
      colors: colors.map((c) => c.withValues(alpha: opacity)).toList(),
      stops: stops,
    );
  }
}
