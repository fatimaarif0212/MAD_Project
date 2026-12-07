import 'package:flutter/material.dart';

import '../../app/theme.dart';

/// Full-width button with the soft teal -> lavender brand gradient.
/// Still a real FilledButton underneath (ripple + accessibility intact).
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({super.key, required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;
    return SizedBox(
      width: double.infinity,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: brandGradient(s),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: s.primary.withAlpha(70),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: FilledButton(
          onPressed: onPressed,
          style: FilledButton.styleFrom(
            backgroundColor: Colors.transparent,
            foregroundColor: s.onPrimary,
            shadowColor: Colors.transparent,
          ),
          child: Text(label),
        ),
      ),
    );
  }
}
