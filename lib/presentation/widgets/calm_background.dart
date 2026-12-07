import 'package:flutter/material.dart';

/// Soft gradient + two faint circles. Used behind the welcome / login /
/// sign-up screens to give a calm, airy feel.
class CalmBackground extends StatelessWidget {
  const CalmBackground({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;
    final dark = s.brightness == Brightness.dark;
    return Stack(
      children: [
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  s.primaryContainer.withAlpha(dark ? 90 : 210),
                  s.surface,
                  s.secondaryContainer.withAlpha(dark ? 70 : 160),
                ],
                stops: const [0.0, 0.55, 1.0],
              ),
            ),
          ),
        ),
        Positioned(top: -80, right: -60, child: _Blob(220, s.secondary.withAlpha(34))),
        Positioned(bottom: -110, left: -80, child: _Blob(280, s.primary.withAlpha(30))),
        Positioned.fill(child: child),
      ],
    );
  }
}

class _Blob extends StatelessWidget {
  const _Blob(this.size, this.color);
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      );
}
