import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/providers/app_providers.dart';
import '../../../shared/enums.dart';
import '../../common/widgets/glass_card.dart';

/// Écran des paramètres IA pour la génération d'histoires
class AiSettingsScreen extends ConsumerStatefulWidget {
  const AiSettingsScreen({super.key});
  
  @override
  ConsumerState<AiSettingsScreen> createState() => _AiSettingsScreenState();
}

class _AiSettingsScreenState extends ConsumerState<AiSettingsScreen> {
  // Settings state
  NarrativeTone _selectedTone = NarrativeTone.casual;
  NarrativePerspective _selectedPerspective = NarrativePerspective.firstPerson;
  DetailLevel _selectedDetailLevel = DetailLevel.standard;
  bool _includeEmotions = true;
  bool _generateImages = true;
  bool _enableNarration = false;
  double _creativityLevel = 0.7;
  
  @override
  Widget build(BuildContext context) {
    final appSettings = ref.watch(appSettingsProvider);
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          // Header
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'AI Settings',
                    style: context.displaySmall,
                  ).animate()
                    .fadeIn(duration: 500.ms)
                    .slideX(begin: -0.1, end: 0),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Customize how AI writes your stories',
                    style: context.bodyMedium,
                  ).animate()
                    .fadeIn(delay: 100.ms, duration: 500.ms),
                ],
              ),
            ),
          ),
          // Appearance section
          SliverToBoxAdapter(
            child: _AppearanceSection(
              isDarkMode: appSettings.isDarkMode,
              onThemeChanged: (isDark) {
                ref.read(appSettingsProvider.notifier).toggleDarkMode();
              },
            ),
          ),
          // Settings sections
          SliverToBoxAdapter(
            child: _NarrativeStyleSection(
              selectedTone: _selectedTone,
              onToneChanged: (tone) => setState(() => _selectedTone = tone),
            ),
          ),
          SliverToBoxAdapter(
            child: _PerspectiveSection(
              selectedPerspective: _selectedPerspective,
              onPerspectiveChanged: (p) => setState(() => _selectedPerspective = p),
            ),
          ),
          SliverToBoxAdapter(
            child: _DetailLevelSection(
              selectedLevel: _selectedDetailLevel,
              onLevelChanged: (level) => setState(() => _selectedDetailLevel = level),
            ),
          ),
          SliverToBoxAdapter(
            child: _CreativitySlider(
              value: _creativityLevel,
              onChanged: (value) => setState(() => _creativityLevel = value),
            ),
          ),
          SliverToBoxAdapter(
            child: _ToggleSettingsSection(
              includeEmotions: _includeEmotions,
              generateImages: _generateImages,
              enableNarration: _enableNarration,
              onIncludeEmotionsChanged: (v) => setState(() => _includeEmotions = v),
              onGenerateImagesChanged: (v) => setState(() => _generateImages = v),
              onEnableNarrationChanged: (v) => setState(() => _enableNarration = v),
            ),
          ),
          SliverToBoxAdapter(
            child: _VoiceSettingsSection(
              enabled: _enableNarration,
            ),
          ),
          // Bottom padding
          const SliverToBoxAdapter(
            child: SizedBox(height: 120),
          ),
        ],
      ),
    );
  }
}

class _AppearanceSection extends StatelessWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;
  
  const _AppearanceSection({
    required this.isDarkMode,
    required this.onThemeChanged,
  });
  
  @override
  Widget build(BuildContext context) {
    return _SettingsSection(
      title: 'Appearance',
      subtitle: 'Customize the look and feel',
      icon: LucideIcons.palette,
      delay: 150,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        child: GlassCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              _ThemeToggleItem(
                isDarkMode: isDarkMode,
                onChanged: onThemeChanged,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ThemeToggleItem extends StatelessWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onChanged;
  
  const _ThemeToggleItem({
    required this.isDarkMode,
    required this.onChanged,
  });
  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: context.surface,
              borderRadius: AppRadius.mediumBorderRadius,
            ),
            child: Center(
              child: Icon(
                isDarkMode ? LucideIcons.moon : LucideIcons.sun,
                size: 20,
                color: context.primaryPurple,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Dark Mode',
                  style: context.titleSmall,
                ),
                Text(
                  isDarkMode ? 'Currently using dark theme' : 'Currently using light theme',
                  style: context.bodySmall,
                ),
              ],
            ),
          ),
          Switch(
            value: isDarkMode,
            onChanged: onChanged,
            activeTrackColor: context.primaryPurple.withValues(alpha: 0.5),
            activeThumbColor: context.primaryPurple,
          ),
        ],
      ),
    );
  }
}

class _NarrativeStyleSection extends StatelessWidget {
  final NarrativeTone selectedTone;
  final ValueChanged<NarrativeTone> onToneChanged;
  
  const _NarrativeStyleSection({
    required this.selectedTone,
    required this.onToneChanged,
  });
  
  @override
  Widget build(BuildContext context) {
    return _SettingsSection(
      title: 'Narrative Style',
      subtitle: 'Choose the tone of your stories',
      icon: LucideIcons.penTool,
      delay: 200,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        child: Row(
          children: NarrativeTone.values.map((tone) {
            return Padding(
              padding: const EdgeInsets.only(right: AppSpacing.sm),
              child: _ToneChip(
                tone: tone,
                isSelected: selectedTone == tone,
                onTap: () => onToneChanged(tone),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class _ToneChip extends StatelessWidget {
  final NarrativeTone tone;
  final bool isSelected;
  final VoidCallback onTap;
  
  const _ToneChip({
    required this.tone,
    required this.isSelected,
    required this.onTap,
  });
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppDurations.fast,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          gradient: isSelected ? context.primaryGradient : null,
          color: isSelected ? null : context.surface,
          borderRadius: AppRadius.largeBorderRadius,
          border: Border.all(
            color: isSelected ? Colors.transparent : context.glassBorder,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              _getIcon(),
              size: 18,
              color: isSelected ? context.textOnGradient : context.textSecondary,
            ),
            const SizedBox(width: AppSpacing.sm),
            Text(
              _getLabel(),
              style: context.labelMedium.copyWith(
                color: isSelected ? context.textOnGradient : context.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  IconData _getIcon() {
    switch (tone) {
      case NarrativeTone.casual:
        return LucideIcons.smile;
      case NarrativeTone.poetic:
        return LucideIcons.feather;
      case NarrativeTone.journalistic:
        return LucideIcons.newspaper;
      case NarrativeTone.intimate:
        return LucideIcons.heart;
      case NarrativeTone.dramatic:
        return LucideIcons.flame;
    }
  }
  
  String _getLabel() {
    switch (tone) {
      case NarrativeTone.casual:
        return 'Casual';
      case NarrativeTone.poetic:
        return 'Poetic';
      case NarrativeTone.journalistic:
        return 'Journalistic';
      case NarrativeTone.intimate:
        return 'Intimate';
      case NarrativeTone.dramatic:
        return 'Dramatic';
    }
  }
}

class _PerspectiveSection extends StatelessWidget {
  final NarrativePerspective selectedPerspective;
  final ValueChanged<NarrativePerspective> onPerspectiveChanged;
  
  const _PerspectiveSection({
    required this.selectedPerspective,
    required this.onPerspectiveChanged,
  });
  
  @override
  Widget build(BuildContext context) {
    return _SettingsSection(
      title: 'Perspective',
      subtitle: 'Point of view for narration',
      icon: LucideIcons.eye,
      delay: 300,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        child: Row(
          children: [
            Expanded(
              child: _PerspectiveOption(
                label: 'First Person',
                example: '"I walked through..."',
                isSelected: selectedPerspective == NarrativePerspective.firstPerson,
                onTap: () => onPerspectiveChanged(NarrativePerspective.firstPerson),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: _PerspectiveOption(
                label: 'Third Person',
                example: '"She walked through..."',
                isSelected: selectedPerspective == NarrativePerspective.thirdPerson,
                onTap: () => onPerspectiveChanged(NarrativePerspective.thirdPerson),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PerspectiveOption extends StatelessWidget {
  final String label;
  final String example;
  final bool isSelected;
  final VoidCallback onTap;
  
  const _PerspectiveOption({
    required this.label,
    required this.example,
    required this.isSelected,
    required this.onTap,
  });
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppDurations.fast,
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          gradient: isSelected ? context.primaryGradient : null,
          color: isSelected ? null : context.surface,
          borderRadius: AppRadius.largeBorderRadius,
          border: Border.all(
            color: isSelected ? Colors.transparent : context.glassBorder,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: context.titleSmall.copyWith(
                color: isSelected ? context.textOnGradient : context.textSecondary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              example,
              style: context.bodySmall.copyWith(
                fontStyle: FontStyle.italic,
                color: isSelected 
                    ? context.textOnGradient.withValues(alpha: 0.8) 
                    : context.textTertiary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailLevelSection extends StatelessWidget {
  final DetailLevel selectedLevel;
  final ValueChanged<DetailLevel> onLevelChanged;
  
  const _DetailLevelSection({
    required this.selectedLevel,
    required this.onLevelChanged,
  });
  
  @override
  Widget build(BuildContext context) {
    return _SettingsSection(
      title: 'Detail Level',
      subtitle: 'How much detail to include',
      icon: LucideIcons.layers,
      delay: 400,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        child: GlassCard(
          padding: const EdgeInsets.all(AppSpacing.sm),
          child: Row(
            children: DetailLevel.values.map((level) {
              final isSelected = selectedLevel == level;
              return Expanded(
                child: GestureDetector(
                  onTap: () => onLevelChanged(level),
                  child: AnimatedContainer(
                    duration: AppDurations.fast,
                    padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                    decoration: BoxDecoration(
                      gradient: isSelected ? context.primaryGradient : null,
                      borderRadius: AppRadius.mediumBorderRadius,
                    ),
                    child: Center(
                      child: Text(
                        _getLevelLabel(level),
                        style: context.labelMedium.copyWith(
                          color: isSelected 
                              ? context.textOnGradient 
                              : context.textSecondary,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
  
  String _getLevelLabel(DetailLevel level) {
    switch (level) {
      case DetailLevel.brief:
        return 'Brief';
      case DetailLevel.standard:
        return 'Standard';
      case DetailLevel.detailed:
        return 'Detailed';
    }
  }
}

class _CreativitySlider extends StatelessWidget {
  final double value;
  final ValueChanged<double> onChanged;
  
  const _CreativitySlider({
    required this.value,
    required this.onChanged,
  });
  
  @override
  Widget build(BuildContext context) {
    return _SettingsSection(
      title: 'Creativity Level',
      subtitle: 'How creative vs factual the AI should be',
      icon: LucideIcons.sparkles,
      delay: 500,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        child: GlassCard(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Factual', style: context.labelSmall),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      gradient: context.primaryGradient,
                      borderRadius: AppRadius.smallBorderRadius,
                    ),
                    child: Text(
                      '${(value * 100).toInt()}%',
                      style: context.labelSmall.copyWith(
                        color: context.textOnGradient,
                      ),
                    ),
                  ),
                  Text('Creative', style: context.labelSmall),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  trackHeight: 6,
                  thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
                  overlayShape: const RoundSliderOverlayShape(overlayRadius: 20),
                ),
                child: Slider(
                  value: value,
                  onChanged: onChanged,
                  activeColor: context.primaryPurple,
                  inactiveColor: context.surface,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ToggleSettingsSection extends StatelessWidget {
  final bool includeEmotions;
  final bool generateImages;
  final bool enableNarration;
  final ValueChanged<bool> onIncludeEmotionsChanged;
  final ValueChanged<bool> onGenerateImagesChanged;
  final ValueChanged<bool> onEnableNarrationChanged;
  
  const _ToggleSettingsSection({
    required this.includeEmotions,
    required this.generateImages,
    required this.enableNarration,
    required this.onIncludeEmotionsChanged,
    required this.onGenerateImagesChanged,
    required this.onEnableNarrationChanged,
  });
  
  @override
  Widget build(BuildContext context) {
    return _SettingsSection(
      title: 'Features',
      subtitle: 'Enable or disable AI features',
      icon: LucideIcons.settings,
      delay: 600,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        child: GlassCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              _ToggleItem(
                icon: LucideIcons.heart,
                title: 'Include Emotions',
                subtitle: 'AI analyzes and includes emotional context',
                value: includeEmotions,
                onChanged: onIncludeEmotionsChanged,
              ),
              Divider(height: 1, color: context.glassBorder),
              _ToggleItem(
                icon: LucideIcons.image,
                title: 'Generate Images',
                subtitle: 'Create AI illustrations for chapters',
                value: generateImages,
                onChanged: onGenerateImagesChanged,
              ),
              Divider(height: 1, color: context.glassBorder),
              _ToggleItem(
                icon: LucideIcons.headphones,
                title: 'Audio Narration',
                subtitle: 'Generate voice narration for stories',
                value: enableNarration,
                onChanged: onEnableNarrationChanged,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ToggleItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;
  
  const _ToggleItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });
  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: context.surface,
              borderRadius: AppRadius.mediumBorderRadius,
            ),
            child: Center(
              child: Icon(icon, size: 20, color: context.primaryPurple),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: context.titleSmall),
                Text(subtitle, style: context.bodySmall),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeTrackColor: context.primaryPurple.withValues(alpha: 0.5),
            activeThumbColor: context.primaryPurple,
          ),
        ],
      ),
    );
  }
}

class _VoiceSettingsSection extends StatelessWidget {
  final bool enabled;
  
  const _VoiceSettingsSection({required this.enabled});
  
  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: enabled ? 1.0 : 0.5,
      duration: AppDurations.normal,
      child: _SettingsSection(
        title: 'Voice Settings',
        subtitle: 'Configure narration voice',
        icon: LucideIcons.mic,
        delay: 700,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: GlassCard(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Voice Type',
                  style: context.labelMedium,
                ),
                const SizedBox(height: AppSpacing.sm),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _VoiceOption(
                        label: 'Warm Female',
                        isSelected: true,
                        enabled: enabled,
                      ),
                      _VoiceOption(
                        label: 'Deep Male',
                        isSelected: false,
                        enabled: enabled,
                      ),
                      _VoiceOption(
                        label: 'Neutral',
                        isSelected: false,
                        enabled: enabled,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Row(
                  children: [
                    Icon(
                      LucideIcons.music,
                      size: 16,
                      color: enabled ? context.textSecondary : context.textTertiary,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Text(
                      'Background Music',
                      style: context.bodySmall.copyWith(
                        color: enabled ? context.textSecondary : context.textTertiary,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      'Ambient',
                      style: context.labelSmall.copyWith(
                        color: context.primaryPurple,
                      ),
                    ),
                    Icon(
                      LucideIcons.chevronRight,
                      size: 16,
                      color: context.textTertiary,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _VoiceOption extends StatelessWidget {
  final String label;
  final bool isSelected;
  final bool enabled;
  
  const _VoiceOption({
    required this.label,
    required this.isSelected,
    required this.enabled,
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: AppSpacing.sm),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        gradient: isSelected && enabled ? context.primaryGradient : null,
        color: isSelected && enabled ? null : context.surface,
        borderRadius: AppRadius.mediumBorderRadius,
        border: Border.all(
          color: isSelected && enabled ? Colors.transparent : context.glassBorder,
        ),
      ),
      child: Text(
        label,
        style: context.labelMedium.copyWith(
          color: isSelected && enabled 
              ? context.textOnGradient 
              : context.textTertiary,
        ),
      ),
    );
  }
}

class _SettingsSection extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final int delay;
  final Widget child;
  
  const _SettingsSection({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.delay,
    required this.child,
  });
  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: context.surface,
                    borderRadius: AppRadius.smallBorderRadius,
                  ),
                  child: Icon(icon, size: 14, color: context.primaryPurple),
                ),
                const SizedBox(width: AppSpacing.sm),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: context.titleSmall),
                    Text(subtitle, style: context.bodySmall),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          child,
        ],
      ),
    ).animate()
      .fadeIn(delay: delay.ms, duration: 400.ms)
      .slideY(begin: 0.05, end: 0, delay: delay.ms);
  }
}
