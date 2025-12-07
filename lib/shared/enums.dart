/// Types de moments que l'utilisateur peut créer
enum MomentType {
  audio,
  photo,
  video,
  text,
}

/// États de génération d'un chapitre
enum GenerationStatus {
  pending,
  processing,
  completed,
  failed,
}

/// Tons narratifs disponibles pour la génération IA
enum NarrativeTone {
  casual,
  poetic,
  journalistic,
  intimate,
  dramatic,
}

/// Perspectives narratives
enum NarrativePerspective {
  firstPerson,  // Je
  thirdPerson,  // Il/Elle
}

/// Niveaux de détail pour la génération
enum DetailLevel {
  brief,
  standard,
  detailed,
}

// ══════════════════════════════════════════════════════════════
// FILTRAGE ET TRI DES STORIES
// ══════════════════════════════════════════════════════════════

/// Filtres pour la liste des stories
enum StoryFilter {
  /// Toutes les stories
  all,
  /// Stories récemment alimentées (< 3 jours)
  recentlyFed,
  /// Stories inactives (> 7 jours sans activité)
  inactive,
  /// Stories marquées comme favorites
  favorites,
}

/// Ordre de tri des stories
enum StorySortOrder {
  /// Par date de dernière mise à jour (plus récent en premier)
  lastUpdated,
  /// Par date de création (plus récent en premier)
  created,
  /// Par ordre alphabétique
  alphabetical,
}

// ══════════════════════════════════════════════════════════════
// SUGGESTIONS INTELLIGENTES
// ══════════════════════════════════════════════════════════════

/// Types de suggestions intelligentes
/// 
/// TODO: Ces types seront enrichis par le moteur IA du backend
enum SuggestionType {
  /// Suggère d'alimenter une story inactive
  feedStory,
  /// Suggère d'ajouter des photos récentes à une story
  addPhotos,
  /// Indique qu'un nouveau chapitre peut être généré
  newChapter,
  /// Met en avant les stories populaires/actives
  popular,
  /// Rappel général pour capturer un moment
  captureReminder,
}

