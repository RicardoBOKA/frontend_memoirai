import '../models/story_space.dart';
import '../models/moment.dart';
import '../models/generated_chapter.dart';
import '../models/smart_suggestion.dart';
import '../../shared/enums.dart';

/// Repository avec des données mockées pour développer l'UI
/// Sera remplacé par un vrai repository connecté au backend
class MockRepository {
  // ══════════════════════════════════════════════════════════════
  // STORY SPACES MOCKÉS
  // ══════════════════════════════════════════════════════════════
  
  static List<StorySpace> getMockStorySpaces() {
    final now = DateTime.now();
    
    return [
      StorySpace(
        id: 'ss-1',
        title: 'Voyage au Japon 🇯🇵',
        description: 'Deux semaines inoubliables à travers Tokyo, Kyoto et Osaka',
        createdAt: DateTime(2024, 3, 15),
        updatedAt: now.subtract(const Duration(days: 12)), // Inactive
        coverImageUrl: 'https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e?w=400',
        moments: _getMockMomentsForJapan(),
        chapters: _getMockChaptersForJapan(),
        isFavorite: true,
      ),
      StorySpace(
        id: 'ss-2',
        title: 'Mon premier marathon',
        description: 'De la préparation à la ligne d\'arrivée',
        createdAt: DateTime(2024, 1, 10),
        updatedAt: now.subtract(const Duration(days: 1)), // Recently fed
        coverImageUrl: 'https://images.unsplash.com/photo-1552674605-db6ffd4facb5?w=400',
        moments: _getMockMomentsForMarathon(),
        chapters: [],
        isFavorite: false,
      ),
      StorySpace(
        id: 'ss-3',
        title: 'Rénovation de l\'appartement',
        description: 'Journal de notre grand projet déco',
        createdAt: DateTime(2024, 2, 1),
        updatedAt: now.subtract(const Duration(days: 20)), // Very inactive
        coverImageUrl: 'https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=400',
        moments: _getMockMomentsForRenovation(),
        chapters: [],
        isFavorite: false,
      ),
      StorySpace(
        id: 'ss-4',
        title: 'Été 2024 en famille',
        description: null,
        createdAt: DateTime(2024, 6, 1),
        updatedAt: now.subtract(const Duration(hours: 5)), // Recently fed
        coverImageUrl: null,
        moments: [],
        chapters: [],
        isFavorite: true,
      ),
    ];
  }
  
  static List<Moment> _getMockMomentsForRenovation() {
    return [
      Moment(
        id: 'm-20',
        storySpaceId: 'ss-3',
        type: MomentType.photo,
        title: 'Avant travaux - salon',
        mediaUrls: ['https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=400'],
        createdAt: DateTime(2024, 2, 1, 10, 0),
        capturedAt: DateTime(2024, 2, 1, 10, 0),
      ),
      Moment(
        id: 'm-21',
        storySpaceId: 'ss-3',
        type: MomentType.video,
        title: 'Time-lapse peinture',
        mediaUrls: ['https://example.com/video.mp4'],
        createdAt: DateTime(2024, 2, 15, 14, 0),
        capturedAt: DateTime(2024, 2, 15, 14, 0),
      ),
      Moment(
        id: 'm-22',
        storySpaceId: 'ss-3',
        type: MomentType.audio,
        title: 'Réflexions sur le projet',
        transcription: 'Après deux semaines de travaux, on commence à voir le résultat...',
        createdAt: DateTime(2024, 2, 20, 20, 0),
        capturedAt: DateTime(2024, 2, 20, 20, 0),
        metadata: {'duration_seconds': 120},
      ),
    ];
  }
  
  static List<Moment> _getMockMomentsForJapan() {
    return [
      Moment(
        id: 'm-1',
        storySpaceId: 'ss-1',
        type: MomentType.audio,
        title: 'Arrivée à l\'aéroport de Narita',
        transcription: 'On vient d\'atterrir au Japon, je n\'arrive pas à y croire ! '
            'L\'aéroport est immense et tellement propre. On va prendre le Narita Express '
            'pour rejoindre Shibuya. J\'ai hâte de voir le fameux passage piéton !',
        createdAt: DateTime(2024, 3, 15, 14, 30),
        capturedAt: DateTime(2024, 3, 15, 14, 30),
        metadata: {'duration_seconds': 45},
      ),
      Moment(
        id: 'm-2',
        storySpaceId: 'ss-1',
        type: MomentType.photo,
        title: 'Shibuya Crossing',
        mediaUrls: ['https://images.unsplash.com/photo-1542051841857-5f90071e7989?w=400'],
        createdAt: DateTime(2024, 3, 15, 19, 0),
        capturedAt: DateTime(2024, 3, 15, 19, 0),
      ),
      Moment(
        id: 'm-3',
        storySpaceId: 'ss-1',
        type: MomentType.text,
        title: 'Réflexions sur la culture',
        textContent: 'Ce qui me frappe le plus au Japon, c\'est le respect. '
            'Les gens font la queue, personne ne parle fort dans le métro, '
            'et même les enfants sont incroyablement polis. '
            'Je comprends pourquoi on dit que c\'est un choc culturel.',
        createdAt: DateTime(2024, 3, 16, 22, 15),
        capturedAt: DateTime(2024, 3, 16, 22, 15),
      ),
      Moment(
        id: 'm-4',
        storySpaceId: 'ss-1',
        type: MomentType.audio,
        title: 'Temple Senso-ji à Asakusa',
        transcription: 'On est au temple Senso-ji, le plus vieux temple de Tokyo. '
            'L\'atmosphère est magique avec l\'encens qui flotte partout. '
            'J\'ai tiré un omikuji, ma fortune pour l\'année : grande chance ! '
            'Marie a eu malchance mais elle l\'a attaché aux fils comme le veut la tradition.',
        createdAt: DateTime(2024, 3, 17, 10, 30),
        capturedAt: DateTime(2024, 3, 17, 10, 30),
        metadata: {'duration_seconds': 62},
      ),
      Moment(
        id: 'm-5',
        storySpaceId: 'ss-1',
        type: MomentType.photo,
        title: 'Cerisiers en fleurs à Ueno',
        mediaUrls: [
          'https://images.unsplash.com/photo-1522383225653-ed111181a951?w=400',
          'https://images.unsplash.com/photo-1545569341-9eb8b30979d9?w=400',
        ],
        createdAt: DateTime(2024, 3, 18, 15, 0),
        capturedAt: DateTime(2024, 3, 18, 15, 0),
      ),
    ];
  }
  
  static List<Moment> _getMockMomentsForMarathon() {
    return [
      Moment(
        id: 'm-10',
        storySpaceId: 'ss-2',
        type: MomentType.audio,
        title: 'Décision de courir un marathon',
        transcription: 'Ça y est, je me suis inscrit au marathon de Paris. '
            'C\'est complètement fou, je n\'ai jamais couru plus de 10km de ma vie. '
            'Mais bon, j\'ai 4 mois pour me préparer. Challenge accepted !',
        createdAt: DateTime(2024, 1, 10, 20, 0),
        capturedAt: DateTime(2024, 1, 10, 20, 0),
        metadata: {'duration_seconds': 35},
      ),
      Moment(
        id: 'm-11',
        storySpaceId: 'ss-2',
        type: MomentType.text,
        title: 'Première sortie longue',
        textContent: '15km ce matin. Mes jambes sont en compote mais j\'ai réussi. '
            'Le plus dur c\'est le mental après le km 10.',
        createdAt: DateTime(2024, 2, 3, 11, 30),
        capturedAt: DateTime(2024, 2, 3, 11, 30),
      ),
    ];
  }
  
  static List<GeneratedChapter> _getMockChaptersForJapan() {
    return [
      GeneratedChapter(
        id: 'ch-1',
        storySpaceId: 'ss-1',
        title: 'L\'envol vers le Soleil Levant',
        content: '''Le 15 mars 2024 restera gravé dans ma mémoire comme le jour où un rêve s'est enfin réalisé. Après des mois d'anticipation, les roues de l'avion ont touché le tarmac de l'aéroport de Narita, et mon cœur s'est emballé.

L'aéroport était exactement comme je l'avais imaginé, et pourtant totalement différent. Cette propreté impeccable, ces panneaux en japonais, ces annonces mélodieuses... chaque détail me rappelait que j'étais vraiment là, au Japon.

Le Narita Express nous a emportés vers Tokyo, glissant silencieusement à travers la banlieue japonaise. Par la fenêtre, je découvrais ces maisons traditionnelles côtoyant des immeubles modernes, ces champs de riz parfaitement alignés, ces passages à niveau où les voitures attendent patiemment.

Puis Shibuya. Le fameux passage piéton. J'en avais vu des centaines de photos et de vidéos, mais rien ne m'avait préparé à cette sensation d'être au milieu de ce flux humain parfaitement orchestré. Des milliers de personnes, traversant dans toutes les directions, et pourtant pas un seul accrochage. C'est le Japon en une image : l'harmonie dans le chaos apparent.

Ce premier soir, épuisés par le décalage horaire mais incapables de dormir tant l'excitation était grande, nous avons erré dans les rues illuminées de néons. Le voyage ne faisait que commencer.''',
        summary: 'Arrivée au Japon et premières impressions de Tokyo',
        status: GenerationStatus.completed,
        sourceMomentIds: ['m-1', 'm-2'],
        createdAt: DateTime(2024, 3, 20),
        generatedAt: DateTime(2024, 3, 20),
        chapterNumber: 1,
      ),
    ];
  }
  
  // ══════════════════════════════════════════════════════════════
  // MÉTHODES SIMULANT L'API
  // ══════════════════════════════════════════════════════════════
  
  /// Simule un délai réseau
  static Future<T> _simulateNetworkDelay<T>(T result, {int milliseconds = 500}) async {
    await Future.delayed(Duration(milliseconds: milliseconds));
    return result;
  }
  
  /// Récupère tous les story spaces
  static Future<List<StorySpace>> getStorySpaces() {
    return _simulateNetworkDelay(getMockStorySpaces());
  }
  
  /// Récupère un story space par ID
  static Future<StorySpace?> getStorySpaceById(String id) {
    final spaces = getMockStorySpaces();
    final space = spaces.where((s) => s.id == id).firstOrNull;
    return _simulateNetworkDelay(space);
  }
  
  /// Récupère les moments d'un story space
  static Future<List<Moment>> getMomentsForStorySpace(String storySpaceId) {
    final spaces = getMockStorySpaces();
    final space = spaces.where((s) => s.id == storySpaceId).firstOrNull;
    return _simulateNetworkDelay(space?.moments ?? []);
  }
  
  /// Récupère les chapitres d'un story space
  static Future<List<GeneratedChapter>> getChaptersForStorySpace(String storySpaceId) {
    final spaces = getMockStorySpaces();
    final space = spaces.where((s) => s.id == storySpaceId).firstOrNull;
    return _simulateNetworkDelay(space?.chapters ?? []);
  }
  
  // ══════════════════════════════════════════════════════════════
  // SUGGESTIONS INTELLIGENTES (MOCK)
  // ══════════════════════════════════════════════════════════════
  
  /// Génère des suggestions mockées basées sur les stories actuelles
  /// TODO: Remplacer par appel API au moteur IA backend
  static Future<List<SmartSuggestion>> getSuggestions(List<StorySpace> stories) async {
    final suggestions = <SmartSuggestion>[];
    final now = DateTime.now();
    
    // Suggestion pour stories inactives
    for (final story in stories) {
      if (story.isInactive) {
        suggestions.add(SmartSuggestion(
          id: 'sug-inactive-${story.id}',
          type: SuggestionType.feedStory,
          message: 'Vous n\'avez rien ajouté à "${story.title}" depuis ${story.daysSinceLastUpdate} jours',
          storyId: story.id,
          storyTitle: story.title,
          metadata: {'inactive_days': story.daysSinceLastUpdate},
          createdAt: now,
          priority: story.daysSinceLastUpdate > 14 ? 2 : 1,
        ));
      }
    }
    
    // Suggestion pour ajouter des photos
    final storiesWithPhotoPotential = stories.where((s) => s.photoCount < 3 && s.momentCount > 0);
    if (storiesWithPhotoPotential.isNotEmpty) {
      final story = storiesWithPhotoPotential.first;
      suggestions.add(SmartSuggestion(
        id: 'sug-photos-${story.id}',
        type: SuggestionType.addPhotos,
        message: 'Ajoutez des photos à "${story.title}" pour enrichir votre histoire',
        storyId: story.id,
        storyTitle: story.title,
        createdAt: now,
        priority: 1,
      ));
    }
    
    // Suggestion pour générer un chapitre
    final storiesReadyForChapter = stories.where((s) => s.momentCount >= 3 && s.chapterCount == 0);
    for (final story in storiesReadyForChapter.take(1)) {
      suggestions.add(SmartSuggestion(
        id: 'sug-chapter-${story.id}',
        type: SuggestionType.newChapter,
        message: '"${story.title}" a ${story.momentCount} moments - prêt pour un chapitre !',
        storyId: story.id,
        storyTitle: story.title,
        metadata: {'moment_count': story.momentCount},
        createdAt: now,
        priority: 2,
      ));
    }
    
    // Suggestion générale de capture
    suggestions.add(SmartSuggestion(
      id: 'sug-capture-reminder',
      type: SuggestionType.captureReminder,
      message: 'Qu\'avez-vous vécu aujourd\'hui ? Capturez ce moment !',
      createdAt: now,
      priority: 0,
    ));
    
    // Trier par priorité
    suggestions.sort((a, b) => b.priority.compareTo(a.priority));
    
    return _simulateNetworkDelay(suggestions, milliseconds: 200);
  }
}

