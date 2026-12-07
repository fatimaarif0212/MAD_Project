import 'package:flutter/material.dart';

import '../../app/spacing.dart';
import '../../app/theme.dart';
import '../../data/sample_data.dart';
import '../widgets/pattern_bar.dart';
import '../widgets/screen_body.dart';
import '../widgets/section_title.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  static const double _pxPerHour = 36;

  String _label(double h) => h == 0 ? '0' : '${h == h.roundToDouble() ? h.toInt() : h}h';

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final totalHours = sampleWeek.fold(
        0.0, (a, day) => a + day.fold(0.0, (b, e) => b + e.$2));
    final activeDays = sampleWeek.where((d) => d.isNotEmpty).length;

    return Scaffold(
      appBar: AppBar(title: const Text('Stats')),
      body: ScreenBody(
        child: ListView(
        padding: const EdgeInsets.fromLTRB(Gap.m, Gap.s, Gap.m, Gap.l),
        children: [
          // Summary tiles (calculated from the same sample data)
          Row(
            children: [
              Expanded(
                child: _SummaryTile(
                  icon: Icons.schedule_rounded,
                  value: _label(totalHours),
                  caption: 'This week',
                  color: scheme.primary,
                ),
              ),
              const SizedBox(width: Gap.m),
              Expanded(
                child: _SummaryTile(
                  icon: Icons.event_available_rounded,
                  value: '$activeDays/7',
                  caption: 'Active days',
                  color: scheme.secondary,
                ),
              ),
            ],
          ),
          const SectionTitle('Hours studied per day'),
          // Chart card: har din ka bar, upar total number
          Material(
            color: appCardColor(context),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(kRadius),
              side: BorderSide(color: scheme.outlineVariant.withAlpha(150)),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: Gap.s, vertical: Gap.m),
              child: Column(
                children: [
                  SizedBox(
                    height: 170,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        for (final day in sampleWeek)
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: Gap.s),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Text(
                                    _label(day.fold(0.0, (a, e) => a + e.$2)),
                                    textAlign: TextAlign.center,
                                    style: text.labelLarge
                                        ?.copyWith(fontWeight: FontWeight.w700),
                                  ),
                                  const SizedBox(height: Gap.s),
                                  ClipRRect(
                                    borderRadius: const BorderRadius.vertical(
                                        top: Radius.circular(10)),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        for (final seg in day.reversed)
                                          PatternBox(
                                              style: seg.$1,
                                              height: seg.$2 * _pxPerHour),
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
                  Divider(height: 1, color: scheme.outlineVariant),
                  const SizedBox(height: Gap.s),
                  Row(
                    children: [
                      for (final l in weekLetters)
                        Expanded(
                          child: Text(l,
                              textAlign: TextAlign.center,
                              style: text.labelLarge?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: scheme.onSurfaceVariant)),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SectionTitle('Legend'),
          Material(
            color: appCardColor(context),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(kRadius),
              side: BorderSide(color: scheme.outlineVariant.withAlpha(150)),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: Gap.m, vertical: Gap.s),
              child: Column(
                children: [
                  for (var i = 0; i < chartCourseNames.length; i++)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: Gap.s),
                      child: Row(
                        children: [
                          PatternBox(style: i, width: 32, height: 20, radius: 6),
                          const SizedBox(width: Gap.m),
                          Text('${chartCourseNames[i]} (${kPatternNames[i]})',
                              style: text.bodyLarge
                                  ?.copyWith(fontWeight: FontWeight.w600)),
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

class _SummaryTile extends StatelessWidget {
  const _SummaryTile({
    required this.icon,
    required this.value,
    required this.caption,
    required this.color,
  });

  final IconData icon;
  final String value;
  final String caption;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(Gap.m),
      decoration: BoxDecoration(
        color: color.withAlpha(s.brightness == Brightness.dark ? 45 : 30),
        borderRadius: BorderRadius.circular(kRadius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color),
          const SizedBox(height: Gap.s),
          Text(value,
              style: text.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800, color: s.onSurface)),
          Text(caption,
              style: text.bodyMedium?.copyWith(color: s.onSurfaceVariant)),
        ],
      ),
    );
  }
}
