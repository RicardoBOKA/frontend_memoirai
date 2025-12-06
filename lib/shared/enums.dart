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

