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

class SignupPage extends ConsumerStatefulWidget {
  const SignupPage({super.key});

  @override
  ConsumerState<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends ConsumerState<SignupPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  UserRole _selectedRole = UserRole.student;

  @override
  void dispose() {
    _nameController.dispose();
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
              child: Container(color: Colors.black.withValues(alpha: 0.04)),
            ),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Container(
                  width: 380,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(32),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
                  ),
                  padding: const EdgeInsets.all(28),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Créer un compte ✨',
                                style: Theme.of(context).textTheme.headlineLarge)
                            .animate()
                            .fade(duration: 400.ms)
                            .slide(begin: const Offset(0, 0.2)),
                        const SizedBox(height: 8),
                        Text(
                          'Rejoins la plateforme pour suivre tes cours avec analyse émotionnelle.',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: 24),
                        ModernInput(
                          controller: _nameController,
                          label: 'Nom complet',
                          icon: LucideIcons.user,
                          validator: (value) =>
                              (value ?? '').isEmpty ? 'Nom requis' : null,
                        ),
                        ModernInput(
                          controller: _emailController,
                          label: 'Email',
                          icon: LucideIcons.mail,
                          validator: (value) =>
                              value != null && value.contains('@')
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
                        const SizedBox(height: 16),
                        Text('Je suis :',
                            style: Theme.of(context).textTheme.titleMedium),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 12,
                          children: UserRole.values.map((role) {
                            final selected = _selectedRole == role;
                            return ChoiceChip(
                              label: Text(
                                role == UserRole.student
                                    ? 'Étudiant'
                                    : 'Professeur',
                              ),
                              selected: selected,
                              onSelected: (_) =>
                                  setState(() => _selectedRole = role),
                              selectedColor: const Color(0xFF667EEA),
                              labelStyle: TextStyle(
                                color:
                                    selected ? Colors.white : Colors.white70,
                              ),
                              backgroundColor:
                                  Colors.white.withValues(alpha: 0.1),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 24),
                        ModernButton(
                          label: authState.isLoading ? 'Création...' : 'S’inscrire',
                          icon: LucideIcons.check,
                          isLoading: authState.isLoading,
                          onPressed:
                              authState.isLoading ? () {} : _onSignupPressed,
                        ),
                        const SizedBox(height: 16),
                        Center(
                          child: TextButton(
                            onPressed: () => Navigator.pushReplacementNamed(
                                context, AppRoutes.login),
                            child: const Text(
                              'Déjà un compte ? Se connecter',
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

  Future<void> _onSignupPressed() async {
    if (!_formKey.currentState!.validate()) return;
    await ref.read(authControllerProvider.notifier).signup(
          name: _nameController.text.trim(),
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
          role: _selectedRole,
        );

    final result = ref.read(authControllerProvider);
    result.whenOrNull(
      error: (error, _) => _showError(error.toString()),
      data: (_) {
        if (!mounted) return;
        Navigator.pushReplacementNamed(context, AppRoutes.login);
      },
    );
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}

