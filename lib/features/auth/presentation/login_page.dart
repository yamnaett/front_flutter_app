import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../core/constants.dart';
import '../../../providers/providers.dart';
import '../../../shared_widgets/gradient_background.dart';
import '../../../shared_widgets/modern_button.dart';
import '../../../shared_widgets/modern_input.dart';
import '../domain/user_model.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);

    return Scaffold(
      body: Stack(
        children: [
          const GradientMeshBackground(),
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
              child: Container(color: Colors.black.withValues(alpha: 0.02)),
            ),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Container(
                  width: 380,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(32),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
                  ),
                  padding: const EdgeInsets.all(28),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Bienvenue 👋',
                                style: Theme.of(context).textTheme.headlineLarge)
                            .animate()
                            .fade(duration: 400.ms)
                            .slide(begin: const Offset(0, 0.2)),
                        const SizedBox(height: 8),
                        Text(
                          'Connecte-toi pour suivre ta progression émotionnelle.',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: 24),
                        ModernInput(
                          controller: _emailController,
                          label: 'Email',
                          icon: LucideIcons.mail,
                          validator: (value) => value != null && value.contains('@')
                              ? null
                              : 'Email invalide',
                        ),
                        ModernInput(
                          controller: _passwordController,
                          label: 'Mot de passe',
                          icon: LucideIcons.lock,
                          obscure: true,
                          validator: (value) =>
                              value != null && value.length >= 6
                                  ? null
                                  : '6 caractères minimum',
                        ),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {},
                            child: const Text('Mot de passe oublié ?'),
                          ),
                        ),
                        const SizedBox(height: 8),
                        ModernButton(
                          label:
                              authState.isLoading ? 'Connexion...' : 'Se connecter',
                          icon: LucideIcons.arrowRight,
                          isLoading: authState.isLoading,
                          onPressed: authState.isLoading ? () {} : _onLoginPressed,
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: Divider(
                                color: Colors.white.withValues(alpha: 0.3),
                              ),
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 12),
                              child: Text('ou',
                                  style: TextStyle(color: Colors.white70)),
                            ),
                            Expanded(
                              child: Divider(
                                color: Colors.white.withValues(alpha: 0.3),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () {},
                                icon: Icon(LucideIcons.globe),
                                label: const Text('Google'),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.white,
                                  side: BorderSide(
                                    color: Colors.white.withValues(alpha: 0.5),
                                  ),
                                  padding: const EdgeInsets.symmetric(vertical: 14),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () {},
                                icon: Icon(LucideIcons.apple),
                                label: const Text('Apple'),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.white,
                                  side: BorderSide(
                                    color: Colors.white.withValues(alpha: 0.5),
                                  ),
                                  padding: const EdgeInsets.symmetric(vertical: 14),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Center(
                          child: TextButton(
                            onPressed: () => Navigator.pushReplacementNamed(
                                context, AppRoutes.signup),
                            child: const Text(
                              'Nouveau ? Créer un compte',
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ).animate().fade(duration: 500.ms).scale(
                      begin: const Offset(0.95, 0.95),
                    ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _onLoginPressed() async {
    if (!_formKey.currentState!.validate()) return;

    await ref
        .read(authControllerProvider.notifier)
        .login(_emailController.text.trim(), _passwordController.text.trim());

    final result = ref.read(authControllerProvider);
    result.whenOrNull(
      error: (error, _) => _showError(error.toString()),
      data: (user) => _navigate(user),
    );
  }

  void _navigate(UserModel? user) {
    if (user == null) return;
    final nextRoute =
        user.isProfessor ? AppRoutes.professorHome : AppRoutes.studentHome;
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, nextRoute);
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}

