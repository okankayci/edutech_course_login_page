import 'package:flutter/material.dart';

class GlowCircle extends StatelessWidget {
  final Color color;
  final double size;
  final double blur;
  final double spread;

  const GlowCircle({
    super.key,
    required this.color,
    required this.size,
    this.blur = 200,
    this.spread = 50,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(color: color, blurRadius: blur, spreadRadius: spread),
        ],
      ),
    );
  }
}
