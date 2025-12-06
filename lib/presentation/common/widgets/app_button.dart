import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/extensions/context_extensions.dart';

/// Types de boutons disponibles
enum AppButtonVariant {
  primary,    // Gradient principal
  secondary,  // Outlined
  ghost,      // Transparent avec hover
  accent,     // Coral pour CTA importants
}

/// Tailles de boutons
enum AppButtonSize {
  small,
  medium,
  large,
}

/// Bouton personnalisé avec différentes variantes
class AppButton extends StatefulWidget {
  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final AppButtonSize size;
  final IconData? leadingIcon;
  final IconData? trailingIcon;
  final bool isLoading;
  final bool fullWidth;
  
  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.size = AppButtonSize.medium,
    this.leadingIcon,
    this.trailingIcon,
    this.isLoading = false,
    this.fullWidth = false,
  });
  
  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  bool _isPressed = false;
  
  EdgeInsets get _padding {
    switch (widget.size) {
      case AppButtonSize.small:
        return const EdgeInsets.symmetric(horizontal: 12, vertical: 8);
      case AppButtonSize.medium:
        return const EdgeInsets.symmetric(horizontal: 20, vertical: 12);
      case AppButtonSize.large:
        return const EdgeInsets.symmetric(horizontal: 28, vertical: 16);
    }
  }
  
  double get _iconSize {
    switch (widget.size) {
      case AppButtonSize.small:
        return 16;
      case AppButtonSize.medium:
        return 20;
      case AppButtonSize.large:
        return 24;
    }
  }
  
  TextStyle _textStyle(BuildContext context) {
    switch (widget.size) {
      case AppButtonSize.small:
        return context.labelMedium;
      case AppButtonSize.medium:
        return context.labelLarge;
      case AppButtonSize.large:
        return context.titleSmall;
    }
  }
  
  @override
  Widget build(BuildContext context) {
    final isEnabled = widget.onPressed != null && !widget.isLoading;
    final textColor = _getTextColor(context);
    
    return GestureDetector(
      onTapDown: isEnabled ? (_) => setState(() => _isPressed = true) : null,
      onTapUp: isEnabled ? (_) => setState(() => _isPressed = false) : null,
      onTapCancel: isEnabled ? () => setState(() => _isPressed = false) : null,
      onTap: isEnabled ? widget.onPressed : null,
      child: AnimatedScale(
        scale: _isPressed ? 0.97 : 1.0,
        duration: AppDurations.instant,
        child: AnimatedOpacity(
          opacity: isEnabled ? 1.0 : 0.5,
          duration: AppDurations.fast,
          child: Container(
            width: widget.fullWidth ? double.infinity : null,
            padding: _padding,
            decoration: _buildDecoration(context),
            child: Row(
              mainAxisSize: widget.fullWidth ? MainAxisSize.max : MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (widget.isLoading)
                  SizedBox(
                    width: _iconSize,
                    height: _iconSize,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: textColor,
                    ),
                  )
                else ...[
                  if (widget.leadingIcon != null) ...[
                    Icon(
                      widget.leadingIcon,
                      size: _iconSize,
                      color: textColor,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                  ],
                  Text(
                    widget.label,
                    style: _textStyle(context).copyWith(color: textColor),
                  ),
                  if (widget.trailingIcon != null) ...[
                    const SizedBox(width: AppSpacing.sm),
                    Icon(
                      widget.trailingIcon,
                      size: _iconSize,
                      color: textColor,
                    ),
                  ],
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
  
  BoxDecoration _buildDecoration(BuildContext context) {
    switch (widget.variant) {
      case AppButtonVariant.primary:
        return BoxDecoration(
          gradient: context.primaryGradient,
          borderRadius: AppRadius.mediumBorderRadius,
          boxShadow: context.glowShadow(context.primaryPurple),
        );
      case AppButtonVariant.secondary:
        return BoxDecoration(
          color: Colors.transparent,
          borderRadius: AppRadius.mediumBorderRadius,
          border: Border.all(
            color: context.glassBorder,
            width: 1,
          ),
        );
      case AppButtonVariant.ghost:
        return BoxDecoration(
          color: _isPressed 
              ? context.glassWhite 
              : Colors.transparent,
          borderRadius: AppRadius.mediumBorderRadius,
        );
      case AppButtonVariant.accent:
        return BoxDecoration(
          gradient: context.accentGradient,
          borderRadius: AppRadius.mediumBorderRadius,
          boxShadow: context.glowShadow(context.accentCoral),
        );
    }
  }
  
  Color _getTextColor(BuildContext context) {
    switch (widget.variant) {
      case AppButtonVariant.primary:
      case AppButtonVariant.accent:
        return context.textOnGradient;
      case AppButtonVariant.secondary:
      case AppButtonVariant.ghost:
        return context.textSecondary;
    }
  }
}

/// Bouton icône circulaire
class AppIconButton extends StatefulWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final double size;
  final Color? color;
  final Color? backgroundColor;
  final bool showBorder;
  
  const AppIconButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.size = 44,
    this.color,
    this.backgroundColor,
    this.showBorder = true,
  });
  
  @override
  State<AppIconButton> createState() => _AppIconButtonState();
}

class _AppIconButtonState extends State<AppIconButton> {
  bool _isPressed = false;
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.onPressed,
      child: AnimatedScale(
        scale: _isPressed ? 0.9 : 1.0,
        duration: AppDurations.instant,
        child: Container(
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: widget.backgroundColor ?? context.glassWhite,
            border: widget.showBorder 
                ? Border.all(color: context.glassBorder)
                : null,
          ),
          child: Center(
            child: Icon(
              widget.icon,
              size: widget.size * 0.5,
              color: widget.color ?? context.textPrimary,
            ),
          ),
        ),
      ),
    ).animate(target: _isPressed ? 1 : 0)
      .shimmer(duration: 300.ms, color: context.primaryPurple.withValues(alpha: 0.3));
  }
}
