import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provider pour le mode du thème (pour future implémentation light/dark toggle)
final themeModeProvider = StateProvider<bool>((ref) => true); // true = dark mode

/// Provider pour les paramètres globaux de l'application
class AppSettings {
  final bool isDarkMode;
  final String locale;
  final bool hapticFeedback;
  
  const AppSettings({
    this.isDarkMode = true,
    this.locale = 'en',
    this.hapticFeedback = true,
  });
  
  AppSettings copyWith({
    bool? isDarkMode,
    String? locale,
    bool? hapticFeedback,
  }) {
    return AppSettings(
      isDarkMode: isDarkMode ?? this.isDarkMode,
      locale: locale ?? this.locale,
      hapticFeedback: hapticFeedback ?? this.hapticFeedback,
    );
  }
}

class AppSettingsNotifier extends StateNotifier<AppSettings> {
  AppSettingsNotifier() : super(const AppSettings());
  
  void toggleDarkMode() {
    state = state.copyWith(isDarkMode: !state.isDarkMode);
  }
  
  void setLocale(String locale) {
    state = state.copyWith(locale: locale);
  }
  
  void toggleHapticFeedback() {
    state = state.copyWith(hapticFeedback: !state.hapticFeedback);
  }
}

final appSettingsProvider = StateNotifierProvider<AppSettingsNotifier, AppSettings>((ref) {
  return AppSettingsNotifier();
});

