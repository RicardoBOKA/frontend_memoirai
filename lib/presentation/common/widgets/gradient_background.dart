import 'package:flutter/material.dart';
import '../../../core/extensions/context_extensions.dart';

/// Fond avec dégradé animé subtil pour les écrans principaux
class GradientBackground extends StatelessWidget {
  final Widget child;
  final bool showOrbs; // Orbes lumineux animés
  
  const GradientBackground({
    super.key,
    required this.child,
    this.showOrbs = true,
  });
  
  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    
    return Container(
      decoration: BoxDecoration(
        gradient: context.backgroundGradient,
      ),
      child: Stack(
        children: [
          // Orbes lumineux de fond (effet subtil)
          if (showOrbs) ...[
            Positioned(
              top: -100,
              right: -100,
              child: _GlowOrb(
                color: context.primaryPurple.withValues(alpha: isDark ? 0.15 : 0.1),
                size: 300,
              ),
            ),
            Positioned(
              bottom: 100,
              left: -150,
              child: _GlowOrb(
                color: context.primaryBlue.withValues(alpha: isDark ? 0.1 : 0.08),
                size: 350,
              ),
            ),
            Positioned(
              top: MediaQuery.of(context).size.height * 0.4,
              right: -80,
              child: _GlowOrb(
                color: context.accentCyan.withValues(alpha: isDark ? 0.08 : 0.06),
                size: 200,
              ),
            ),
          ],
          // Contenu
          child,
        ],
      ),
    );
  }
}

/// Orbe lumineux pour effet de profondeur
class _GlowOrb extends StatelessWidget {
  final Color color;
  final double size;
  
  const _GlowOrb({
    required this.color,
    required this.size,
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            color,
            color.withValues(alpha: 0),
          ],
          stops: const [0.0, 1.0],
        ),
      ),
    );
  }
}

/// Version animée du gradient background avec orbes qui bougent
class AnimatedGradientBackground extends StatefulWidget {
  final Widget child;
  
  const AnimatedGradientBackground({
    super.key,
    required this.child,
  });
  
  @override
  State<AnimatedGradientBackground> createState() => _AnimatedGradientBackgroundState();
}

class _AnimatedGradientBackgroundState extends State<AnimatedGradientBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 10),
      vsync: this,
    )..repeat(reverse: true);
  }
  
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    
    return Container(
      decoration: BoxDecoration(
        gradient: context.backgroundGradient,
      ),
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Stack(
            children: [
              // Orbe animé 1
              Positioned(
                top: -100 + (_controller.value * 50),
                right: -100 + (_controller.value * 30),
                child: _GlowOrb(
                  color: context.primaryPurple.withValues(alpha: isDark ? 0.15 : 0.1),
                  size: 300,
                ),
              ),
              // Orbe animé 2
              Positioned(
                bottom: 100 - (_controller.value * 40),
                left: -150 + (_controller.value * 20),
                child: _GlowOrb(
                  color: context.primaryBlue.withValues(alpha: isDark ? 0.1 : 0.08),
                  size: 350,
                ),
              ),
              // Contenu
              widget.child,
            ],
          );
        },
      ),
    );
  }
}
