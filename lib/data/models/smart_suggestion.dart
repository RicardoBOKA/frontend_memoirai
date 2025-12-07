import '../../shared/enums.dart';

/// Représente une suggestion intelligente pour l'utilisateur
/// 
/// Ces suggestions sont générées par le moteur IA du backend
/// pour encourager l'utilisateur à alimenter ses stories.
/// 
/// TODO: Suggestions fournies par moteur IA backend
class SmartSuggestion {
  /// Identifiant unique de la suggestion
  final String id;
  
  /// Type de suggestion
  final SuggestionType type;
  
  /// Message principal de la suggestion
  final String message;
  
  /// ID de la story concernée (si applicable)
  final String? storyId;
  
  /// Titre de la story concernée (pour affichage)
  final String? storyTitle;
  
  /// Données supplémentaires (ex: nombre de photos, jours d'inactivité)
  final Map<String, dynamic>? metadata;
  
  /// Date de création de la suggestion
  final DateTime createdAt;
  
  /// Priorité de la suggestion (plus haute = plus importante)
  final int priority;
  
  const SmartSuggestion({
    required this.id,
    required this.type,
    required this.message,
    this.storyId,
    this.storyTitle,
    this.metadata,
    required this.createdAt,
    this.priority = 0,
  });
  
  /// Indique si la suggestion est liée à une story spécifique
  bool get hasLinkedStory => storyId != null;
  
  /// Retourne le nombre de jours d'inactivité (si applicable)
  int? get inactiveDays => metadata?['inactive_days'] as int?;
  
  /// Retourne le nombre de médias concernés (si applicable)
  int? get mediaCount => metadata?['media_count'] as int?;
  
  /// Copie avec modifications
  SmartSuggestion copyWith({
    String? id,
    SuggestionType? type,
    String? message,
    String? storyId,
    String? storyTitle,
    Map<String, dynamic>? metadata,
    DateTime? createdAt,
    int? priority,
  }) {
    return SmartSuggestion(
      id: id ?? this.id,
      type: type ?? this.type,
      message: message ?? this.message,
      storyId: storyId ?? this.storyId,
      storyTitle: storyTitle ?? this.storyTitle,
      metadata: metadata ?? this.metadata,
      createdAt: createdAt ?? this.createdAt,
      priority: priority ?? this.priority,
    );
  }
  
  /// Conversion depuis JSON (pour future API)
  factory SmartSuggestion.fromJson(Map<String, dynamic> json) {
    return SmartSuggestion(
      id: json['id'] as String,
      type: SuggestionType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => SuggestionType.captureReminder,
      ),
      message: json['message'] as String,
      storyId: json['story_id'] as String?,
      storyTitle: json['story_title'] as String?,
      metadata: json['metadata'] as Map<String, dynamic>?,
      createdAt: DateTime.parse(json['created_at'] as String),
      priority: json['priority'] as int? ?? 0,
    );
  }
  
  /// Conversion vers JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type.name,
      'message': message,
      'story_id': storyId,
      'story_title': storyTitle,
      'metadata': metadata,
      'created_at': createdAt.toIso8601String(),
      'priority': priority,
    };
  }
  
  @override
  String toString() => 'SmartSuggestion(id: $id, type: $type, message: $message)';
  
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SmartSuggestion && other.id == id;
  }
  
  @override
  int get hashCode => id.hashCode;
}

