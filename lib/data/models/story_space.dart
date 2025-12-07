import 'moment.dart';
import 'generated_chapter.dart';
import '../../shared/enums.dart';

/// Représente un espace de story (voyage, événement, période de vie)
/// C'est le conteneur principal pour les moments et les chapitres générés
class StorySpace {
  final String id;
  final String title;
  final String? description;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? coverImageUrl;
  final List<Moment> moments;
  final List<GeneratedChapter> chapters;
  
  /// Indique si cette story est marquée comme favorite par l'utilisateur
  /// TODO: isFavorite sera synchronisé avec backend
  final bool isFavorite;
  
  const StorySpace({
    required this.id,
    required this.title,
    this.description,
    required this.createdAt,
    required this.updatedAt,
    this.coverImageUrl,
    this.moments = const [],
    this.chapters = const [],
    this.isFavorite = false,
  });
  
  // ══════════════════════════════════════════════════════════════
  // COMPTEURS DE BASE
  // ══════════════════════════════════════════════════════════════
  
  /// Nombre total de moments
  int get momentCount => moments.length;
  
  /// Nombre de chapitres générés
  int get chapterCount => chapters.length;
  
  // ══════════════════════════════════════════════════════════════
  // COMPTEURS DE MÉDIAS
  // ══════════════════════════════════════════════════════════════
  
  /// Nombre de moments audio (vocaux)
  int get audioCount => moments.where((m) => m.type == MomentType.audio).length;
  
  /// Nombre de moments photo
  int get photoCount => moments.where((m) => m.type == MomentType.photo).length;
  
  /// Nombre de moments vidéo
  int get videoCount => moments.where((m) => m.type == MomentType.video).length;
  
  /// Nombre de moments texte
  int get textCount => moments.where((m) => m.type == MomentType.text).length;
  
  /// Nombre total de médias (audio + photo + vidéo)
  int get mediaCount => audioCount + photoCount + videoCount;
  
  /// Indique si la story contient des médias
  bool get hasMedia => mediaCount > 0;
  
  /// Indique si la story contient des audios
  bool get hasAudio => audioCount > 0;
  
  /// Indique si la story contient des photos
  bool get hasPhotos => photoCount > 0;
  
  /// Indique si la story contient des vidéos
  bool get hasVideos => videoCount > 0;
  
  // ══════════════════════════════════════════════════════════════
  // DATES ET ACTIVITÉ
  // ══════════════════════════════════════════════════════════════
  
  /// Date du dernier moment ajouté
  DateTime? get lastMomentDate {
    if (moments.isEmpty) return null;
    return moments
        .map((m) => m.createdAt)
        .reduce((a, b) => a.isAfter(b) ? a : b);
  }
  
  /// Durée entre le premier et le dernier moment
  Duration? get timeSpan {
    if (moments.isEmpty) return null;
    final dates = moments.map((m) => m.createdAt).toList()..sort();
    return dates.last.difference(dates.first);
  }
  
  /// Nombre de jours depuis la dernière mise à jour
  int get daysSinceLastUpdate {
    return DateTime.now().difference(updatedAt).inDays;
  }
  
  /// Indique si la story est considérée comme inactive (plus de 7 jours sans activité)
  bool get isInactive => daysSinceLastUpdate > 7;
  
  /// Indique si la story a été récemment alimentée (moins de 3 jours)
  bool get isRecentlyFed => daysSinceLastUpdate <= 3;
  
  // ══════════════════════════════════════════════════════════════
  // MÉTHODES UTILITAIRES
  // ══════════════════════════════════════════════════════════════
  
  /// Copie avec modifications
  StorySpace copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? coverImageUrl,
    List<Moment>? moments,
    List<GeneratedChapter>? chapters,
    bool? isFavorite,
  }) {
    return StorySpace(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      coverImageUrl: coverImageUrl ?? this.coverImageUrl,
      moments: moments ?? this.moments,
      chapters: chapters ?? this.chapters,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
  
  /// Conversion depuis JSON (pour future API)
  factory StorySpace.fromJson(Map<String, dynamic> json) {
    return StorySpace(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      coverImageUrl: json['cover_image_url'] as String?,
      moments: (json['moments'] as List<dynamic>?)
          ?.map((e) => Moment.fromJson(e as Map<String, dynamic>))
          .toList() ?? [],
      chapters: (json['chapters'] as List<dynamic>?)
          ?.map((e) => GeneratedChapter.fromJson(e as Map<String, dynamic>))
          .toList() ?? [],
      isFavorite: json['is_favorite'] as bool? ?? false,
    );
  }
  
  /// Conversion vers JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'cover_image_url': coverImageUrl,
      'moments': moments.map((e) => e.toJson()).toList(),
      'chapters': chapters.map((e) => e.toJson()).toList(),
      'is_favorite': isFavorite,
    };
  }
  
  @override
  String toString() => 'StorySpace(id: $id, title: $title, moments: $momentCount)';
  
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is StorySpace && other.id == id;
  }
  
  @override
  int get hashCode => id.hashCode;
}
