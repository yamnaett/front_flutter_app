import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/theme.dart';

class ModernButton extends StatefulWidget {
  const ModernButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.isLoading = false,
    this.expand = true,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;
  final bool isLoading;
  final bool expand;

  @override
  State<ModernButton> createState() => _ModernButtonState();
}

class _ModernButtonState extends State<ModernButton> {
  double _scale = 1;

  void _setScale(double value) {
    if (!mounted) return;
    setState(() => _scale = value);
  }

  @override
  Widget build(BuildContext context) {
    final child = AnimatedContainer(
      duration: const Duration(milliseconds: 240),
      decoration: BoxDecoration(
        gradient: primaryGradient,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF667EEA).withValues(alpha: 0.35),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      child: Row(
        mainAxisSize: widget.expand ? MainAxisSize.max : MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (widget.icon != null && !widget.isLoading)
            Icon(widget.icon, color: Colors.white),
          if (widget.icon != null && !widget.isLoading)
            const SizedBox(width: 8),
          widget.isLoading
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : Text(
                  widget.label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
        ],
      ),
    );

    return MouseRegion(
      onEnter: (_) => _setScale(1.02),
      onExit: (_) => _setScale(1),
      child: GestureDetector(
        onTapDown: (_) => _setScale(0.98),
        onTapUp: (_) {
          _setScale(1);
          HapticFeedback.mediumImpact();
          widget.onPressed();
        },
        onTapCancel: () => _setScale(1),
        child: AnimatedScale(
          duration: const Duration(milliseconds: 150),
          scale: _scale,
          child: widget.expand ? SizedBox(width: double.infinity, child: child) : child,
        ),
      ),
    );
  }
}

