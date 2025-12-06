import '../../shared/enums.dart';

/// Représente un moment capturé (note vocale, photo, vidéo, texte)
/// C'est l'unité de base du contenu créé par l'utilisateur
class Moment {
  final String id;
  final String storySpaceId;
  final MomentType type;
  final String? title;
  final String? textContent;
  final String? audioUrl;
  final String? transcription;
  final List<String> mediaUrls;
  final DateTime createdAt;
  final DateTime? capturedAt; // Date réelle du moment (peut être différente de createdAt)
  final Map<String, dynamic>? metadata;
  
  const Moment({
    required this.id,
    required this.storySpaceId,
    required this.type,
    this.title,
    this.textContent,
    this.audioUrl,
    this.transcription,
    this.mediaUrls = const [],
    required this.createdAt,
    this.capturedAt,
    this.metadata,
  });
  
  /// Retourne le contenu principal selon le type
  String? get mainContent {
    switch (type) {
      case MomentType.text:
        return textContent;
      case MomentType.audio:
        return transcription ?? 'Audio non transcrit';
      case MomentType.photo:
      case MomentType.video:
        return title ?? 'Média ajouté';
    }
  }
  
  /// A-t-il des médias ?
  bool get hasMedia => mediaUrls.isNotEmpty;
  
  /// A-t-il un audio ?
  bool get hasAudio => audioUrl != null;
  
  /// Est-ce transcrit ?
  bool get isTranscribed => transcription != null;
  
  /// Durée de l'audio (si disponible dans metadata)
  Duration? get audioDuration {
    final seconds = metadata?['duration_seconds'] as int?;
    return seconds != null ? Duration(seconds: seconds) : null;
  }
  
  /// Copie avec modifications
  Moment copyWith({
    String? id,
    String? storySpaceId,
    MomentType? type,
    String? title,
    String? textContent,
    String? audioUrl,
    String? transcription,
    List<String>? mediaUrls,
    DateTime? createdAt,
    DateTime? capturedAt,
    Map<String, dynamic>? metadata,
  }) {
    return Moment(
      id: id ?? this.id,
      storySpaceId: storySpaceId ?? this.storySpaceId,
      type: type ?? this.type,
      title: title ?? this.title,
      textContent: textContent ?? this.textContent,
      audioUrl: audioUrl ?? this.audioUrl,
      transcription: transcription ?? this.transcription,
      mediaUrls: mediaUrls ?? this.mediaUrls,
      createdAt: createdAt ?? this.createdAt,
      capturedAt: capturedAt ?? this.capturedAt,
      metadata: metadata ?? this.metadata,
    );
  }
  
  /// Conversion depuis JSON
  factory Moment.fromJson(Map<String, dynamic> json) {
    return Moment(
      id: json['id'] as String,
      storySpaceId: json['story_space_id'] as String,
      type: MomentType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => MomentType.text,
      ),
      title: json['title'] as String?,
      textContent: json['text_content'] as String?,
      audioUrl: json['audio_url'] as String?,
      transcription: json['transcription'] as String?,
      mediaUrls: (json['media_urls'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ?? [],
      createdAt: DateTime.parse(json['created_at'] as String),
      capturedAt: json['captured_at'] != null 
          ? DateTime.parse(json['captured_at'] as String)
          : null,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );
  }
  
  /// Conversion vers JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'story_space_id': storySpaceId,
      'type': type.name,
      'title': title,
      'text_content': textContent,
      'audio_url': audioUrl,
      'transcription': transcription,
      'media_urls': mediaUrls,
      'created_at': createdAt.toIso8601String(),
      'captured_at': capturedAt?.toIso8601String(),
      'metadata': metadata,
    };
  }
  
  @override
  String toString() => 'Moment(id: $id, type: $type, title: $title)';
  
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Moment && other.id == id;
  }
  
  @override
  int get hashCode => id.hashCode;
}

