import '../../shared/enums.dart';

/// Représente un chapitre d'histoire généré par l'IA
/// Contient le récit écrit basé sur les moments capturés
class GeneratedChapter {
  final String id;
  final String storySpaceId;
  final String title;
  final String content;
  final String? summary;
  final GenerationStatus status;
  final List<String> sourceMomentIds; // IDs des moments utilisés pour la génération
  final String? coverImageUrl;
  final String? audioNarrationUrl;
  final DateTime createdAt;
  final DateTime? generatedAt;
  final int chapterNumber;
  final Map<String, dynamic>? aiMetadata; // Paramètres IA utilisés
  
  const GeneratedChapter({
    required this.id,
    required this.storySpaceId,
    required this.title,
    required this.content,
    this.summary,
    required this.status,
    this.sourceMomentIds = const [],
    this.coverImageUrl,
    this.audioNarrationUrl,
    required this.createdAt,
    this.generatedAt,
    this.chapterNumber = 1,
    this.aiMetadata,
  });
  
  /// Est-ce que la génération est complète ?
  bool get isCompleted => status == GenerationStatus.completed;
  
  /// Est-ce en cours de traitement ?
  bool get isProcessing => status == GenerationStatus.processing;
  
  /// A-t-il une narration audio ?
  bool get hasAudioNarration => audioNarrationUrl != null;
  
  /// A-t-il une image de couverture ?
  bool get hasCoverImage => coverImageUrl != null;
  
  /// Nombre de mots dans le contenu
  int get wordCount => content.split(RegExp(r'\s+')).length;
  
  /// Temps de lecture estimé (mots/minute moyen = 200)
  Duration get estimatedReadTime {
    final minutes = (wordCount / 200).ceil();
    return Duration(minutes: minutes);
  }
  
  /// Copie avec modifications
  GeneratedChapter copyWith({
    String? id,
    String? storySpaceId,
    String? title,
    String? content,
    String? summary,
    GenerationStatus? status,
    List<String>? sourceMomentIds,
    String? coverImageUrl,
    String? audioNarrationUrl,
    DateTime? createdAt,
    DateTime? generatedAt,
    int? chapterNumber,
    Map<String, dynamic>? aiMetadata,
  }) {
    return GeneratedChapter(
      id: id ?? this.id,
      storySpaceId: storySpaceId ?? this.storySpaceId,
      title: title ?? this.title,
      content: content ?? this.content,
      summary: summary ?? this.summary,
      status: status ?? this.status,
      sourceMomentIds: sourceMomentIds ?? this.sourceMomentIds,
      coverImageUrl: coverImageUrl ?? this.coverImageUrl,
      audioNarrationUrl: audioNarrationUrl ?? this.audioNarrationUrl,
      createdAt: createdAt ?? this.createdAt,
      generatedAt: generatedAt ?? this.generatedAt,
      chapterNumber: chapterNumber ?? this.chapterNumber,
      aiMetadata: aiMetadata ?? this.aiMetadata,
    );
  }
  
  /// Conversion depuis JSON
  factory GeneratedChapter.fromJson(Map<String, dynamic> json) {
    return GeneratedChapter(
      id: json['id'] as String,
      storySpaceId: json['story_space_id'] as String,
      title: json['title'] as String,
      content: json['content'] as String,
      summary: json['summary'] as String?,
      status: GenerationStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => GenerationStatus.pending,
      ),
      sourceMomentIds: (json['source_moment_ids'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ?? [],
      coverImageUrl: json['cover_image_url'] as String?,
      audioNarrationUrl: json['audio_narration_url'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      generatedAt: json['generated_at'] != null
          ? DateTime.parse(json['generated_at'] as String)
          : null,
      chapterNumber: json['chapter_number'] as int? ?? 1,
      aiMetadata: json['ai_metadata'] as Map<String, dynamic>?,
    );
  }
  
  /// Conversion vers JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'story_space_id': storySpaceId,
      'title': title,
      'content': content,
      'summary': summary,
      'status': status.name,
      'source_moment_ids': sourceMomentIds,
      'cover_image_url': coverImageUrl,
      'audio_narration_url': audioNarrationUrl,
      'created_at': createdAt.toIso8601String(),
      'generated_at': generatedAt?.toIso8601String(),
      'chapter_number': chapterNumber,
      'ai_metadata': aiMetadata,
    };
  }
  
  @override
  String toString() => 'GeneratedChapter(id: $id, title: $title, status: $status)';
  
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is GeneratedChapter && other.id == id;
  }
  
  @override
  int get hashCode => id.hashCode;
}

