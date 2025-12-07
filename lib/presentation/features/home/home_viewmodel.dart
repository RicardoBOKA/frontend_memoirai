import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/story_space.dart';
import '../../../data/models/smart_suggestion.dart';
import '../../../data/repositories/mock_repository.dart';
import '../../../shared/enums.dart';

/// État du Home Screen avec support pour filtres et suggestions
class HomeState {
  final List<StorySpace> storySpaces;
  final bool isLoading;
  final String? errorMessage;
  
  /// Filtre actuellement sélectionné
  final StoryFilter selectedFilter;
  
  /// Ordre de tri actuel
  final StorySortOrder sortOrder;
  
  /// Suggestion intelligente actuelle (changée périodiquement)
  /// TODO: Remplacer par appel API pour suggestions
  final SmartSuggestion? currentSuggestion;
  
  /// Liste de toutes les suggestions disponibles
  final List<SmartSuggestion> suggestions;
  
  const HomeState({
    this.storySpaces = const [],
    this.isLoading = false,
    this.errorMessage,
    this.selectedFilter = StoryFilter.all,
    this.sortOrder = StorySortOrder.lastUpdated,
    this.currentSuggestion,
    this.suggestions = const [],
  });
  
  // ══════════════════════════════════════════════════════════════
  // GETTERS POUR STORIES FILTRÉES
  // ══════════════════════════════════════════════════════════════
  
  /// Stories filtrées selon le filtre sélectionné
  List<StorySpace> get filteredStorySpaces {
    List<StorySpace> filtered;
    
    switch (selectedFilter) {
      case StoryFilter.all:
        filtered = storySpaces;
      case StoryFilter.recentlyFed:
        filtered = storySpaces.where((s) => s.isRecentlyFed).toList();
      case StoryFilter.inactive:
        filtered = storySpaces.where((s) => s.isInactive).toList();
      case StoryFilter.favorites:
        filtered = storySpaces.where((s) => s.isFavorite).toList();
    }
    
    // Appliquer le tri
    return _sortStories(filtered);
  }
  
  /// Trie les stories selon l'ordre sélectionné
  List<StorySpace> _sortStories(List<StorySpace> stories) {
    final sorted = List<StorySpace>.from(stories);
    
    switch (sortOrder) {
      case StorySortOrder.lastUpdated:
        sorted.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
      case StorySortOrder.created:
        sorted.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      case StorySortOrder.alphabetical:
        sorted.sort((a, b) => a.title.compareTo(b.title));
    }
    
    return sorted;
  }
  
  // ══════════════════════════════════════════════════════════════
  // GETTERS POUR STORIES GROUPÉES
  // ══════════════════════════════════════════════════════════════
  
  /// Stories récemment alimentées (< 3 jours)
  List<StorySpace> get recentlyFedStories => 
      storySpaces.where((s) => s.isRecentlyFed).toList();
  
  /// Stories inactives (> 7 jours)
  List<StorySpace> get inactiveStories => 
      storySpaces.where((s) => s.isInactive).toList();
  
  /// Stories favorites
  List<StorySpace> get favoriteStories => 
      storySpaces.where((s) => s.isFavorite).toList();
  
  /// Autres stories (ni récentes, ni inactives, ni favorites)
  List<StorySpace> get otherStories => storySpaces
      .where((s) => !s.isRecentlyFed && !s.isInactive && !s.isFavorite)
      .toList();
  
  /// Map de toutes les stories groupées par catégorie
  Map<String, List<StorySpace>> get groupedStories => {
    if (favoriteStories.isNotEmpty) 'Favoris': favoriteStories,
    if (recentlyFedStories.isNotEmpty) 'Récemment alimentées': recentlyFedStories,
    if (inactiveStories.isNotEmpty) 'Inactives': inactiveStories,
    if (otherStories.isNotEmpty) 'Autres': otherStories,
  };
  
  // ══════════════════════════════════════════════════════════════
  // COPY WITH
  // ══════════════════════════════════════════════════════════════
  
  HomeState copyWith({
    List<StorySpace>? storySpaces,
    bool? isLoading,
    String? errorMessage,
    StoryFilter? selectedFilter,
    StorySortOrder? sortOrder,
    SmartSuggestion? currentSuggestion,
    List<SmartSuggestion>? suggestions,
  }) {
    return HomeState(
      storySpaces: storySpaces ?? this.storySpaces,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
      selectedFilter: selectedFilter ?? this.selectedFilter,
      sortOrder: sortOrder ?? this.sortOrder,
      currentSuggestion: currentSuggestion ?? this.currentSuggestion,
      suggestions: suggestions ?? this.suggestions,
    );
  }
}

/// ViewModel pour le Home Screen avec gestion des filtres et suggestions
class HomeViewModel extends StateNotifier<HomeState> {
  Timer? _suggestionTimer;
  int _currentSuggestionIndex = 0;
  
  HomeViewModel() : super(const HomeState()) {
    _initialize();
  }
  
  /// Initialise le ViewModel
  Future<void> _initialize() async {
    await loadStorySpaces();
    await loadSuggestions();
    _startSuggestionRotation();
  }
  
  @override
  void dispose() {
    _suggestionTimer?.cancel();
    super.dispose();
  }
  
  // ══════════════════════════════════════════════════════════════
  // CHARGEMENT DES DONNÉES
  // ══════════════════════════════════════════════════════════════
  
  /// Charge la liste des Story Spaces
  Future<void> loadStorySpaces() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    
    try {
      final spaces = await MockRepository.getStorySpaces();
      state = state.copyWith(
        storySpaces: spaces,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Impossible de charger les stories: $e',
      );
    }
  }
  
  /// Charge les suggestions intelligentes
  /// TODO: Remplacer par appel API pour suggestions depuis le backend
  Future<void> loadSuggestions() async {
    try {
      final suggestions = await MockRepository.getSuggestions(state.storySpaces);
      state = state.copyWith(
        suggestions: suggestions,
        currentSuggestion: suggestions.isNotEmpty ? suggestions.first : null,
      );
    } catch (e) {
      // Silently fail for suggestions - not critical
    }
  }
  
  /// Rafraîchit la liste
  Future<void> refresh() async {
    await loadStorySpaces();
    await loadSuggestions();
  }
  
  // ══════════════════════════════════════════════════════════════
  // GESTION DES FILTRES
  // ══════════════════════════════════════════════════════════════
  
  /// Change le filtre sélectionné
  void setFilter(StoryFilter filter) {
    state = state.copyWith(selectedFilter: filter);
  }
  
  /// Change l'ordre de tri
  void setSortOrder(StorySortOrder order) {
    state = state.copyWith(sortOrder: order);
  }
  
  // ══════════════════════════════════════════════════════════════
  // GESTION DES FAVORIS
  // ══════════════════════════════════════════════════════════════
  
  /// Bascule le statut favori d'une story
  void toggleFavorite(String storyId) {
    final updatedSpaces = state.storySpaces.map((space) {
      if (space.id == storyId) {
        return space.copyWith(isFavorite: !space.isFavorite);
      }
      return space;
    }).toList();
    
    state = state.copyWith(storySpaces: updatedSpaces);
  }
  
  // ══════════════════════════════════════════════════════════════
  // GESTION DES SUGGESTIONS
  // ══════════════════════════════════════════════════════════════
  
  /// Démarre la rotation automatique des suggestions
  void _startSuggestionRotation() {
    _suggestionTimer?.cancel();
    _suggestionTimer = Timer.periodic(
      const Duration(seconds: 8),
      (_) => _rotateToNextSuggestion(),
    );
  }
  
  /// Passe à la suggestion suivante
  void _rotateToNextSuggestion() {
    if (state.suggestions.isEmpty) return;
    
    _currentSuggestionIndex = 
        (_currentSuggestionIndex + 1) % state.suggestions.length;
    
    state = state.copyWith(
      currentSuggestion: state.suggestions[_currentSuggestionIndex],
    );
  }
  
  /// Passe manuellement à la suggestion suivante
  void nextSuggestion() {
    _rotateToNextSuggestion();
    // Reset timer après action manuelle
    _startSuggestionRotation();
  }
  
  /// Marque une suggestion comme vue/ignorée
  void dismissSuggestion(String suggestionId) {
    final updatedSuggestions = state.suggestions
        .where((s) => s.id != suggestionId)
        .toList();
    
    state = state.copyWith(
      suggestions: updatedSuggestions,
      currentSuggestion: updatedSuggestions.isNotEmpty 
          ? updatedSuggestions.first 
          : null,
    );
  }
  
  // ══════════════════════════════════════════════════════════════
  // ACTIONS SUR LES STORIES
  // ══════════════════════════════════════════════════════════════
  
  /// Supprime un Story Space (mock pour l'instant)
  Future<void> deleteStorySpace(String id) async {
    final updatedSpaces = state.storySpaces.where((s) => s.id != id).toList();
    state = state.copyWith(storySpaces: updatedSpaces);
  }
}

/// Provider pour le HomeViewModel
final homeViewModelProvider = StateNotifierProvider<HomeViewModel, HomeState>((ref) {
  return HomeViewModel();
});
