/// Constantes pour les noms et paths des routes
abstract class RouteNames {
  // ══════════════════════════════════════════════════════════════
  // ROUTE NAMES
  // ══════════════════════════════════════════════════════════════
  
  static const String home = 'home';
  static const String memoryHub = 'memory-hub';
  static const String aiSettings = 'ai-settings';
  static const String storyDetails = 'story-details';
  static const String storyGenerated = 'story-generated';
  static const String createStory = 'create-story';
  
  // ══════════════════════════════════════════════════════════════
  // ROUTE PATHS
  // ══════════════════════════════════════════════════════════════
  
  static const String homePath = '/';
  static const String memoryHubPath = '/memory-hub';
  static const String aiSettingsPath = '/settings';
  static const String storyDetailsPath = '/story/:id';
  static const String storyGeneratedPath = '/story/:storyId/chapter/:chapterId';
  static const String createStoryPath = '/create-story';
  
  // ══════════════════════════════════════════════════════════════
  // HELPER METHODS
  // ══════════════════════════════════════════════════════════════
  
  /// Génère le path pour les détails d'un story space
  static String storyDetailsPathFor(String storyId) => '/story/$storyId';
  
  /// Génère le path pour un chapitre généré
  static String storyGeneratedPathFor(String storyId, String chapterId) => 
      '/story/$storyId/chapter/$chapterId';
}

