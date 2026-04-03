import 'package:flutter/material.dart';
import 'package:login_page/core/theme/app_theme.dart';
import 'package:login_page/core/utils/validators.dart';
import 'package:login_page/presentation/widgets/app_header.dart';
import 'package:login_page/presentation/widgets/glass_container.dart';
import 'package:login_page/presentation/widgets/custom_text_field.dart';
import 'package:login_page/presentation/widgets/submit_button.dart';
import 'package:login_page/presentation/widgets/welcome_card.dart';
import 'package:login_page/presentation/widgets/glow_circle.dart';
import 'package:login_page/presentation/widgets/sparkle_effect.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isObscure = true;
  bool _isLoggedIn = false;
  String _welcomeEmail = '';
  final _passwordFocusNode = FocusNode();

  void _handleLogin() {
    FocusManager.instance.primaryFocus?.unfocus();

    if (_formKey.currentState!.validate()) {
      setState(() {
        _welcomeEmail = _emailController.text;
        _isLoggedIn = true;
        _emailController.clear();
        _passwordController.clear();
        _formKey.currentState!.reset();
      });
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SparkleEffect(
        child: Stack(
          children: [
            // Arka plandaki glow efektleri
            Positioned(
              top: -100,
              right: -100,
              child: GlowCircle(
                color: AppTheme.primary.withValues(alpha: 0.3),
                size: 300,
              ),
            ),
            Positioned(
              bottom: -50,
              left: -50,
              child: GlowCircle(
                color: AppTheme.secondary.withValues(alpha: 0.2),
                size: 300,
              ),
            ),
            Positioned(
              top: 100,
              left: -80,
              child: GlowCircle(
                color: AppTheme.primary.withValues(alpha: 0.15),
                size: 180,
                blur: 150,
              ),
            ),

            SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Uygulama header
                      const AppHeader(),
                      const SizedBox(height: 48),
                      // Giriş formu
                      GlassContainer(
                        child: Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              // E-posta alanı
                              CustomTextField(
                                keyboardType: TextInputType.emailAddress,
                                controller: _emailController,
                                hint: 'E-posta Adresi',
                                icon: Icons.alternate_email_rounded,
                                validator: validateEmail,
                              ),
                              const SizedBox(height: 20),
                              // Şifre alanı
                              CustomTextField(
                                keyboardType: TextInputType.visiblePassword,
                                controller: _passwordController,
                                focusNode: _passwordFocusNode,
                                hint: 'Şifre',
                                icon: Icons.lock_outline_rounded,
                                isPassword: true,
                                isObscure: _isObscure,
                                onToggleObscure: () =>
                                    setState(() => _isObscure = !_isObscure),
                                validator: validatePassword,
                              ),
                              const SizedBox(height: 32),
                              // Giriş butonu
                              SubmitButton(onTap: _handleLogin),
                            ],
                          ),
                        ),
                      ),

                      // Giriş başarılıysa hoş geldin mesajını göster
                      if (_isLoggedIn) ...[
                        const SizedBox(height: 32),
                        WelcomeCard(email: _welcomeEmail),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
