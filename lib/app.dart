import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/theme/app_theme.dart';
import 'core/constants/app_constants.dart';
import 'core/providers/app_providers.dart';
import 'routing/app_router.dart';

/// Application principale MemoirAI
class MemoirAIApp extends ConsumerWidget {
  const MemoirAIApp({super.key});
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Récupère le router depuis le provider
    final router = ref.watch(routerProvider);
    
    // Récupère le mode du thème depuis le provider
    final appSettings = ref.watch(appSettingsProvider);
    final themeMode = appSettings.isDarkMode ? ThemeMode.dark : ThemeMode.light;
    
    return MaterialApp.router(
      // Configuration de base
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      
      // Theme - utilise le provider pour déterminer le mode
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      
      // Router
      routerConfig: router,
      
      // Builder pour appliquer des configurations globales
      builder: (context, child) {
        // Désactive le text scaling pour un contrôle précis de la typographie
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.noScaling,
          ),
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}

