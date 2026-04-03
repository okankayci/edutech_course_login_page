import 'dart:math';
import 'package:flutter/material.dart';
import 'package:login_page/core/theme/app_theme.dart';

class SparkleParticle {
  final double x;
  final double y;
  final double size;
  final double opacity;
  final double speed;

  SparkleParticle({
    required this.x,
    required this.y,
    required this.size,
    required this.opacity,
    required this.speed,
  });
}

class SparkleEffect extends StatefulWidget {
  final Widget child;
  final int particleCount;

  const SparkleEffect({
    super.key,
    required this.child,
    this.particleCount = 30,
  });

  @override
  State<SparkleEffect> createState() => _SparkleEffectState();
}

class _SparkleEffectState extends State<SparkleEffect>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<SparkleParticle> _particles = [];
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
    _generateParticles();
  }

  void _generateParticles() {
    for (int i = 0; i < widget.particleCount; i++) {
      _particles.add(
        SparkleParticle(
          x: _random.nextDouble(),
          y: _random.nextDouble(),
          size: _random.nextDouble() * 3 + 1,
          opacity: _random.nextDouble() * 0.8 + 0.2,
          speed: _random.nextDouble() * 0.5 + 0.5,
        ),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,
        Positioned.fill(
          child: IgnorePointer(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return CustomPaint(
                  painter: SparklePainter(
                    particles: _particles,
                    animationValue: _controller.value,
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

class SparklePainter extends CustomPainter {
  final List<SparkleParticle> particles;
  final double animationValue;

  SparklePainter({required this.particles, required this.animationValue});

  @override
  void paint(Canvas canvas, Size size) {
    for (var particle in particles) {
      final yOffset = (animationValue * particle.speed) % 1.0;
      final opacity = (sin(animationValue * 2 * pi + particle.x * 10) + 1) / 2;

      final paint = Paint()
        ..color = AppTheme.primary.withValues(
          alpha: particle.opacity * opacity * 0.6,
        )
        ..style = PaintingStyle.fill;

      canvas.drawCircle(
        Offset(
          particle.x * size.width,
          (particle.y + yOffset) % 1.0 * size.height,
        ),
        particle.size,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant SparklePainter oldDelegate) {
    return oldDelegate.animationValue != animationValue;
  }
}
