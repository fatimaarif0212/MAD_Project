import 'package:flutter/material.dart';

import '../../app/spacing.dart';
import '../../app/theme.dart';
import '../widgets/screen_body.dart';

/// Timer abhi sirf design hai (countdown agli labs mein).
class TimerScreen extends StatelessWidget {
  const TimerScreen({super.key});

  static const int _sessionsToday = 3;

  void _soon(BuildContext context) => ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Timer will work in a later lab')),
      );

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Timer')),
      body: ScreenBody(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(Gap.m, Gap.s, Gap.m, Gap.l),
          child: Column(
            children: [
              Material(
                color: appCardColor(context),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(kRadius),
                  side: BorderSide(color: scheme.outlineVariant.withAlpha(150)),
                ),
                child: ListTile(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(kRadius)),
                  leading: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: scheme.primary.withAlpha(34),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(Icons.task_alt_rounded, color: scheme.primary),
                  ),
                  title: Text('Task: Math quiz',
                      style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                  subtitle: const Text('Calculus'),
                  trailing: const Icon(Icons.arrow_drop_down_rounded, size: 30),
                ),
              ),
              const SizedBox(height: Gap.l),
              Container(
                width: 270,
                height: 270,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: appCardColor(context),
                  boxShadow: [
                    BoxShadow(
                      color: scheme.primary.withAlpha(45),
                      blurRadius: 40,
                      spreadRadius: 4,
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(Gap.m),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox.expand(
                        child: CircularProgressIndicator(
                          value: 0.0,
                          strokeWidth: 12,
                          strokeCap: StrokeCap.round,
                          color: scheme.primary,
                          backgroundColor: scheme.primaryContainer,
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('24:59',
                              style: text.displayMedium?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  color: scheme.onSurface)),
                          Text('Focus Time',
                              style: text.titleMedium?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                  fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: Gap.l),
              Wrap(
                spacing: Gap.m,
                runSpacing: Gap.s,
                alignment: WrapAlignment.center,
                children: [
                  FilledButton.icon(
                    onPressed: () => _soon(context),
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: const Text('Start'),
                  ),
                  FilledButton.tonalIcon(
                    onPressed: () => _soon(context),
                    icon: const Icon(Icons.pause_rounded),
                    label: const Text('Pause'),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => _soon(context),
                    icon: const Icon(Icons.restart_alt_rounded),
                    label: const Text('Reset'),
                  ),
                ],
              ),
              const SizedBox(height: Gap.l),
              Container(
                padding: const EdgeInsets.all(Gap.m),
                decoration: BoxDecoration(
                  color: scheme.secondaryContainer,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (var i = 0; i < _sessionsToday; i++)
                      Padding(
                        padding: const EdgeInsets.only(right: Gap.s),
                        child: Icon(Icons.circle,
                            size: 12, color: scheme.onSecondaryContainer),
                      ),
                    Text('Sessions today: $_sessionsToday',
                        style: text.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: scheme.onSecondaryContainer)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
