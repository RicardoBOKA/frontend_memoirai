import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/story_space.dart';
import '../../../data/repositories/mock_repository.dart';

/// État du Home Screen
class HomeState {
  final List<StorySpace> storySpaces;
  final bool isLoading;
  final String? errorMessage;
  
  const HomeState({
    this.storySpaces = const [],
    this.isLoading = false,
    this.errorMessage,
  });
  
  HomeState copyWith({
    List<StorySpace>? storySpaces,
    bool? isLoading,
    String? errorMessage,
  }) {
    return HomeState(
      storySpaces: storySpaces ?? this.storySpaces,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}

/// ViewModel pour le Home Screen
class HomeViewModel extends StateNotifier<HomeState> {
  HomeViewModel() : super(const HomeState()) {
    loadStorySpaces();
  }
  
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
  
  /// Rafraîchit la liste
  Future<void> refresh() async {
    await loadStorySpaces();
  }
  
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

