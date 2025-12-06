import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/extensions/context_extensions.dart';

/// Barre d'input flottante pour ajouter des moments (texte, audio, photo)
class MomentInputBar extends StatefulWidget {
  final ValueChanged<String>? onTextSubmit;
  final VoidCallback? onAudioTap;
  final VoidCallback? onPhotoTap;
  final VoidCallback? onVideoTap;
  
  const MomentInputBar({
    super.key,
    this.onTextSubmit,
    this.onAudioTap,
    this.onPhotoTap,
    this.onVideoTap,
  });
  
  @override
  State<MomentInputBar> createState() => _MomentInputBarState();
}

class _MomentInputBarState extends State<MomentInputBar> {
  final _textController = TextEditingController();
  final _focusNode = FocusNode();
  bool _isExpanded = false;
  // ignore: unused_field
  final bool _isRecording = false;
  
  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChange);
  }
  
  @override
  void dispose() {
    _textController.dispose();
    _focusNode.dispose();
    super.dispose();
  }
  
  void _onFocusChange() {
    setState(() {
      _isExpanded = _focusNode.hasFocus;
    });
  }
  
  void _submitText() {
    if (_textController.text.trim().isNotEmpty) {
      widget.onTextSubmit?.call(_textController.text.trim());
      _textController.clear();
      _focusNode.unfocus();
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Barre principale
          AnimatedContainer(
            duration: AppDurations.normal,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            decoration: BoxDecoration(
              color: context.backgroundElevated,
              borderRadius: BorderRadius.circular(
                _isExpanded ? AppRadius.lg : AppRadius.full,
              ),
              border: Border.all(
                color: _isExpanded 
                    ? context.primaryPurple 
                    : context.glassBorder,
                width: _isExpanded ? 2 : 1,
              ),
              boxShadow: context.mediumShadow,
            ),
            child: Row(
              children: [
                // Champ de texte
                Expanded(
                  child: TextField(
                    controller: _textController,
                    focusNode: _focusNode,
                    style: context.bodyMedium.copyWith(
                      color: context.textPrimary,
                    ),
                    decoration: InputDecoration(
                      hintText: 'What happened?',
                      hintStyle: context.bodyMedium.copyWith(
                        color: context.textTertiary,
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                      ),
                    ),
                    maxLines: _isExpanded ? 3 : 1,
                    minLines: 1,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => _submitText(),
                  ),
                ),
                // Actions
                if (!_isExpanded) ...[
                  _ActionButton(
                    icon: LucideIcons.mic,
                    onTap: widget.onAudioTap,
                    isHighlighted: _isRecording,
                  ),
                  _ActionButton(
                    icon: LucideIcons.image,
                    onTap: widget.onPhotoTap,
                  ),
                ] else ...[
                  _ActionButton(
                    icon: LucideIcons.send,
                    onTap: _submitText,
                    isHighlighted: true,
                  ),
                ],
              ],
            ),
          ),
          // Actions étendues (quand pas de focus)
          if (!_isExpanded)
            Padding(
              padding: const EdgeInsets.only(top: AppSpacing.sm),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _QuickActionChip(
                    icon: LucideIcons.mic,
                    label: 'Voice',
                    onTap: widget.onAudioTap,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  _QuickActionChip(
                    icon: LucideIcons.image,
                    label: 'Photo',
                    onTap: widget.onPhotoTap,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  _QuickActionChip(
                    icon: LucideIcons.video,
                    label: 'Video',
                    onTap: widget.onVideoTap,
                  ),
                ],
              ).animate()
                .fadeIn(duration: 200.ms)
                .slideY(begin: -0.2, end: 0),
            ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final bool isHighlighted;
  
  const _ActionButton({
    required this.icon,
    this.onTap,
    this.isHighlighted = false,
  });
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: isHighlighted ? context.primaryGradient : null,
          color: isHighlighted ? null : context.surface,
        ),
        child: Center(
          child: Icon(
            icon,
            size: 20,
            color: isHighlighted 
                ? context.textOnGradient 
                : context.textSecondary,
          ),
        ),
      ),
    );
  }
}

class _QuickActionChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  
  const _QuickActionChip({
    required this.icon,
    required this.label,
    this.onTap,
  });
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: context.surface,
          borderRadius: AppRadius.largeBorderRadius,
          border: Border.all(
            color: context.glassBorder,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 16,
              color: context.textSecondary,
            ),
            const SizedBox(width: AppSpacing.xs),
            Text(
              label,
              style: context.labelSmall.copyWith(
                color: context.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Bouton flottant pour enregistrer un audio (style record button)
class RecordButton extends StatefulWidget {
  final VoidCallback? onTap;
  final VoidCallback? onLongPressStart;
  final VoidCallback? onLongPressEnd;
  final bool isRecording;
  
  const RecordButton({
    super.key,
    this.onTap,
    this.onLongPressStart,
    this.onLongPressEnd,
    this.isRecording = false,
  });
  
  @override
  State<RecordButton> createState() => _RecordButtonState();
}

class _RecordButtonState extends State<RecordButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  
  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );
  }
  
  @override
  void didUpdateWidget(RecordButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isRecording && !oldWidget.isRecording) {
      _pulseController.repeat(reverse: true);
    } else if (!widget.isRecording && oldWidget.isRecording) {
      _pulseController.stop();
      _pulseController.reset();
    }
  }
  
  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      onLongPressStart: (_) => widget.onLongPressStart?.call(),
      onLongPressEnd: (_) => widget.onLongPressEnd?.call(),
      child: AnimatedBuilder(
        animation: _pulseController,
        builder: (context, child) {
          return Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: context.accentGradient,
              boxShadow: [
                BoxShadow(
                  color: context.accentCoral.withValues(
                    alpha: 0.3 + (_pulseController.value * 0.2),
                  ),
                  blurRadius: 20 + (_pulseController.value * 10),
                  spreadRadius: _pulseController.value * 5,
                ),
              ],
            ),
            child: Center(
              child: AnimatedSwitcher(
                duration: AppDurations.fast,
                child: Icon(
                  widget.isRecording ? LucideIcons.square : LucideIcons.mic,
                  key: ValueKey(widget.isRecording),
                  size: 28,
                  color: context.textOnGradient,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
