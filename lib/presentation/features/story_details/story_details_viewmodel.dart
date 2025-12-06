import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/story_space.dart';
import '../../../data/models/moment.dart';
import '../../../data/models/generated_chapter.dart';
import '../../../data/repositories/mock_repository.dart';

/// État du Story Details Screen
class StoryDetailsState {
  final StorySpace? storySpace;
  final bool isLoading;
  final String? errorMessage;
  
  const StoryDetailsState({
    this.storySpace,
    this.isLoading = false,
    this.errorMessage,
  });
  
  /// Retourne tous les éléments de la timeline triés par date
  List<TimelineItem> get timelineItems {
    if (storySpace == null) return [];
    
    final items = <TimelineItem>[];
    
    // Ajouter les moments
    for (final moment in storySpace!.moments) {
      items.add(TimelineItem(
        dateTime: moment.capturedAt ?? moment.createdAt,
        moment: moment,
      ));
    }
    
    // Ajouter les chapitres générés
    for (final chapter in storySpace!.chapters) {
      items.add(TimelineItem(
        dateTime: chapter.generatedAt ?? chapter.createdAt,
        chapter: chapter,
      ));
    }
    
    // Trier par date
    items.sort((a, b) => a.dateTime.compareTo(b.dateTime));
    
    return items;
  }
  
  /// Groupe les items par jour
  Map<DateTime, List<TimelineItem>> get itemsByDay {
    final grouped = <DateTime, List<TimelineItem>>{};
    
    for (final item in timelineItems) {
      final dayKey = DateTime(
        item.dateTime.year,
        item.dateTime.month,
        item.dateTime.day,
      );
      
      if (!grouped.containsKey(dayKey)) {
        grouped[dayKey] = [];
      }
      grouped[dayKey]!.add(item);
    }
    
    return grouped;
  }
  
  StoryDetailsState copyWith({
    StorySpace? storySpace,
    bool? isLoading,
    String? errorMessage,
  }) {
    return StoryDetailsState(
      storySpace: storySpace ?? this.storySpace,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}

/// Item dans la timeline (peut être un moment ou un chapitre)
class TimelineItem {
  final DateTime dateTime;
  final Moment? moment;
  final GeneratedChapter? chapter;
  
  TimelineItem({
    required this.dateTime,
    this.moment,
    this.chapter,
  }) : assert(moment != null || chapter != null);
  
  bool get isMoment => moment != null;
  bool get isChapter => chapter != null;
}

/// ViewModel pour le Story Details Screen
class StoryDetailsViewModel extends StateNotifier<StoryDetailsState> {
  final String storyId;
  
  StoryDetailsViewModel(this.storyId) : super(const StoryDetailsState()) {
    loadStorySpace();
  }
  
  /// Charge le Story Space
  Future<void> loadStorySpace() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    
    try {
      final space = await MockRepository.getStorySpaceById(storyId);
      if (space != null) {
        state = state.copyWith(
          storySpace: space,
          isLoading: false,
        );
      } else {
        state = state.copyWith(
          isLoading: false,
          errorMessage: 'Story space not found',
        );
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Failed to load story: $e',
      );
    }
  }
  
  /// Rafraîchit le Story Space
  Future<void> refresh() async {
    await loadStorySpace();
  }
  
  /// Ajoute un moment texte (mock)
  void addTextMoment(String text) {
    // TODO: Implémenter avec le vrai backend
  }
  
  /// Déclenche la génération IA (mock)
  Future<void> triggerAIGeneration() async {
    // TODO: Implémenter avec le vrai backend
  }
}

/// Provider pour le StoryDetailsViewModel
final storyDetailsViewModelProvider = StateNotifierProvider.family<
    StoryDetailsViewModel, StoryDetailsState, String>((ref, storyId) {
  return StoryDetailsViewModel(storyId);
});

