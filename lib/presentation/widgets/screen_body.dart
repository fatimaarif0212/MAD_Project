import 'package:flutter/material.dart';

/// Wrap every screen body in this: keeps content readable on wide windows
/// (max 600 px by default; Home passes a wider value for its grid).
class ScreenBody extends StatelessWidget {
  const ScreenBody({super.key, required this.child, this.maxWidth = 600});

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) => SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: child,
          ),
        ),
      );
}
