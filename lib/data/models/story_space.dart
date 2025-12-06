import 'moment.dart';
import 'generated_chapter.dart';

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
  
  const StorySpace({
    required this.id,
    required this.title,
    this.description,
    required this.createdAt,
    required this.updatedAt,
    this.coverImageUrl,
    this.moments = const [],
    this.chapters = const [],
  });
  
  /// Nombre total de moments
  int get momentCount => moments.length;
  
  /// Nombre de chapitres générés
  int get chapterCount => chapters.length;
  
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

