import 'package:flutter/material.dart';
import 'package:login_page/core/theme/app_theme.dart';

class AppHeader extends StatelessWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppTheme.primary.withValues(alpha: 0.05),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppTheme.primary.withValues(alpha: 0.3),
                blurRadius: 30,
                spreadRadius: 5,
              ),
            ],
          ),
          child: ShaderMask(
            shaderCallback: (bounds) => LinearGradient(
              colors: [
                AppTheme.primary,
                AppTheme.secondary.withValues(alpha: 0.8),
              ],
            ).createShader(bounds),
            child: const Icon(Icons.person, size: 96, color: Colors.white),
          ),
        ),
        const SizedBox(height: 24),
        ShaderMask(
          shaderCallback: (bounds) => LinearGradient(
            colors: [
              AppTheme.primary,
              AppTheme.secondary.withValues(alpha: 0.8),
            ],
          ).createShader(bounds),
          child: const Text(
            'LoginApp',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Devam etmek için bilgilerinizi girin',
          style: TextStyle(color: AppTheme.secondary.withValues(alpha: 0.7)),
        ),
      ],
    );
  }
}
