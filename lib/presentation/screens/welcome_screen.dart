import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/spacing.dart';
import '../../app/theme.dart';
import '../widgets/calm_background.dart';
import '../widgets/primary_button.dart';
import '../widgets/screen_body.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      body: CalmBackground(
        child: ScreenBody(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(Gap.l),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Container(
                      width: 168,
                      height: 168,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: scheme.primary.withAlpha(26),
                      ),
                      child: Center(
                        child: Container(
                          width: 126,
                          height: 126,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: brandGradient(scheme),
                            boxShadow: [
                              BoxShadow(
                                color: scheme.primary.withAlpha(80),
                                blurRadius: 28,
                                offset: const Offset(0, 12),
                              ),
                            ],
                          ),
                          child: Icon(Icons.school_rounded,
                              size: 66, color: scheme.onPrimary),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: Gap.l),
                  Text('Study Planner',
                      textAlign: TextAlign.center,
                      style: text.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w800, letterSpacing: -0.5)),
                  const SizedBox(height: Gap.s),
                  Text('Plan tasks, focus and build your streak.',
                      textAlign: TextAlign.center,
                      style: text.bodyLarge
                          ?.copyWith(color: scheme.onSurfaceVariant)),
                  const SizedBox(height: Gap.l),
                  const Wrap(
                    alignment: WrapAlignment.center,
                    spacing: Gap.s,
                    runSpacing: Gap.s,
                    children: [
                      _FeatureChip(Icons.checklist_rounded, 'Plan'),
                      _FeatureChip(Icons.timer_outlined, 'Focus'),
                      _FeatureChip(Icons.local_fire_department_outlined, 'Streak'),
                    ],
                  ),
                  const SizedBox(height: Gap.l),
                  const SizedBox(height: Gap.m),
                  PrimaryButton(label: 'Login', onPressed: () => context.go('/login')),
                  const SizedBox(height: Gap.m),
                  OutlinedButton(
                    onPressed: () => context.go('/signup'),
                    child: const Text('Sign up'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FeatureChip extends StatelessWidget {
  const _FeatureChip(this.icon, this.label);
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: Gap.m, vertical: Gap.s),
      decoration: BoxDecoration(
        color: appCardColor(context),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: s.outlineVariant),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: s.primary),
          const SizedBox(width: Gap.s),
          Text(label,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w700, color: s.onSurface)),
        ],
      ),
    );
  }
}
