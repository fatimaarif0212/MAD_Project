import 'package:flutter/material.dart';

import '../../app/spacing.dart';
import '../../app/theme.dart';
import '../../data/sample_data.dart';
import '../widgets/screen_body.dart';
import '../widgets/section_title.dart';

class StreakScreen extends StatelessWidget {
  const StreakScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Streak')),
      body: ScreenBody(
        child: ListView(
        padding: const EdgeInsets.fromLTRB(Gap.m, Gap.s, Gap.m, Gap.l),
        children: [
          // Hero card
          Container(
            padding: const EdgeInsets.symmetric(vertical: Gap.l, horizontal: Gap.m),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [scheme.tertiaryContainer, scheme.secondaryContainer],
              ),
              borderRadius: BorderRadius.circular(28),
            ),
            child: Column(
              children: [
                Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: appCardColor(context),
                    boxShadow: [
                      BoxShadow(
                        color: scheme.tertiary.withAlpha(70),
                        blurRadius: 28,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Icon(Icons.local_fire_department_rounded,
                      size: 58, color: scheme.tertiary),
                ),
                const SizedBox(height: Gap.m),
                Text('Current: 5 days',
                    textAlign: TextAlign.center,
                    style: text.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w800, color: scheme.onSurface)),
                const SizedBox(height: Gap.s),
                Text('Best: 12 days',
                    textAlign: TextAlign.center,
                    style: text.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: scheme.onSurfaceVariant)),
              ],
            ),
          ),
          const SectionTitle('This week'),
          // Week row: symbol (✔ ✘ -) is kept so it reads without colour too
          Material(
            color: appCardColor(context),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(kRadius),
              side: BorderSide(color: scheme.outlineVariant.withAlpha(150)),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: Gap.m, horizontal: Gap.s),
              child: Row(
                children: [
                  for (var i = 0; i < 7; i++)
                    Expanded(
                      child: Column(
                        children: [
                          Text(weekLetters[i],
                              style: text.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: scheme.onSurfaceVariant)),
                          const SizedBox(height: Gap.s),
                          _DayBubble(mark: sampleStreakMarks[i]),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
      ),
    );
  }
}

class _DayBubble extends StatelessWidget {
  const _DayBubble({required this.mark});
  final String mark;

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;
    final studied = mark == '✔';
    final missed = mark == '✘';
    final bg = studied
        ? s.primary
        : missed
            ? s.errorContainer
            : s.surfaceContainerHighest;
    final fg = studied
        ? s.onPrimary
        : missed
            ? s.onErrorContainer
            : s.onSurfaceVariant;
    return Container(
      width: 38,
      height: 38,
      alignment: Alignment.center,
      decoration: BoxDecoration(shape: BoxShape.circle, color: bg),
      child: Text(mark,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800, color: fg)),
    );
  }
}
