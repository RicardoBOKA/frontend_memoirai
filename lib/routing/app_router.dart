import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'route_names.dart';
import '../presentation/features/home/home_screen.dart';
import '../presentation/features/memory_hub/memory_hub_screen.dart';
import '../presentation/features/ai_settings/ai_settings_screen.dart';
import '../presentation/features/story_details/story_details_screen.dart';
import '../presentation/features/story_generated/story_generated_screen.dart';
import '../presentation/common/widgets/main_scaffold.dart';

/// Provider pour le router de l'application
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: RouteNames.homePath,
    debugLogDiagnostics: true,
    routes: [
      // Shell route pour la bottom navigation
      ShellRoute(
        builder: (context, state, child) {
          return MainScaffold(child: child);
        },
        routes: [
          // Home - Story Spaces Overview
          GoRoute(
            path: RouteNames.homePath,
            name: RouteNames.home,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: HomeScreen(),
            ),
          ),
          // Memory Hub
          GoRoute(
            path: RouteNames.memoryHubPath,
            name: RouteNames.memoryHub,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: MemoryHubScreen(),
            ),
          ),
          // AI Settings
          GoRoute(
            path: RouteNames.aiSettingsPath,
            name: RouteNames.aiSettings,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: AiSettingsScreen(),
            ),
          ),
        ],
      ),
      // Story Details (hors shell pour plein écran)
      GoRoute(
        path: RouteNames.storyDetailsPath,
        name: RouteNames.storyDetails,
        pageBuilder: (context, state) {
          final storyId = state.pathParameters['id']!;
          return MaterialPage(
            child: StoryDetailsScreen(storyId: storyId),
          );
        },
      ),
      // Story Generated / Chapter View
      GoRoute(
        path: RouteNames.storyGeneratedPath,
        name: RouteNames.storyGenerated,
        pageBuilder: (context, state) {
          final storyId = state.pathParameters['storyId']!;
          final chapterId = state.pathParameters['chapterId']!;
          return MaterialPage(
            child: StoryGeneratedScreen(
              storyId: storyId,
              chapterId: chapterId,
            ),
          );
        },
      ),
    ],
    errorPageBuilder: (context, state) => MaterialPage(
      child: Scaffold(
        body: Center(
          child: Text('Page non trouvée: ${state.uri}'),
        ),
      ),
    ),
  );
});

