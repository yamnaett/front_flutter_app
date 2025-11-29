import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class ModernInput extends StatelessWidget {
  const ModernInput({
    super.key,
    required this.controller,
    required this.label,
    this.icon,
    this.obscure = false,
    this.validator,
  });

  final TextEditingController controller;
  final String label;
  final IconData? icon;
  final bool obscure;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return _AnimatedField(
      validator: validator,
      builder: (context, onValidate) {
        return TextFormField(
          controller: controller,
          obscureText: obscure,
          validator: (value) {
            final error = validator?.call(value);
            if (error != null) onValidate();
            return error;
          },
          decoration: InputDecoration(
            labelText: label,
            prefixIcon: icon != null ? Icon(icon) : null,
            suffixIcon: obscure
                ? IconButton(
                    icon: const Icon(Icons.remove_red_eye_outlined),
                    onPressed: () {},
                  )
                : null,
          ),
        );
      },
    );
  }
}

class _AnimatedField extends StatefulWidget {
  const _AnimatedField({
    required this.builder,
    this.validator,
  });

  final Widget Function(BuildContext, VoidCallback onValidate) builder;
  final String? Function(String?)? validator;

  @override
  State<_AnimatedField> createState() => _AnimatedFieldState();
}

class _AnimatedFieldState extends State<_AnimatedField> {
  bool _shake = false;

  void _triggerShake() {
    setState(() => _shake = true);
    Future.delayed(const Duration(milliseconds: 450), () {
      if (mounted) setState(() => _shake = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return widget.builder(context, _triggerShake)
        .animate(target: _shake ? 1 : 0)
        .shake(hz: 5, curve: Curves.easeInOut);
  }
}

