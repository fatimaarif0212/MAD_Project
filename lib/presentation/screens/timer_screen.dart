import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/spacing.dart';
import '../../app/theme.dart';
import '../../data/settings_notifier.dart';
import '../../data/tasks_notifier.dart';
import '../../data/timer_state.dart';
import '../widgets/screen_body.dart';

class TimerScreen extends ConsumerStatefulWidget {
  const TimerScreen({super.key});

  @override
  ConsumerState<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends ConsumerState<TimerScreen> {
  Timer? _ticker;
  int? _remaining; // null = not started (shows the full time from Settings)
  bool _onBreak = false;
  int _sessions = 3;

  bool get _running => _ticker != null;

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  int _totalSeconds(AppSettings s) =>
      (_onBreak ? s.breakMinutes : s.focusMinutes) * 60;

  String _mmss(int seconds) =>
      '${(seconds ~/ 60).toString().padLeft(2, '0')}:${(seconds % 60).toString().padLeft(2, '0')}';

  void _start() {
    if (_running) return;
    _remaining ??= _totalSeconds(ref.read(settingsProvider));
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      final next = (_remaining ?? 1) - 1;
      if (next <= 0) {
        _finish();
      } else {
        setState(() => _remaining = next);
      }
    });
    setState(() {});
  }

  void _pause() {
    _ticker?.cancel();
    setState(() => _ticker = null);
  }

  void _reset() {
    _ticker?.cancel();
    setState(() {
      _ticker = null;
      _remaining = null;
    });
  }

  void _finish() {
    _ticker?.cancel();
    final wasFocus = !_onBreak;
    setState(() {
      _ticker = null;
      _remaining = null;
      if (wasFocus) _sessions++;
      _onBreak = wasFocus;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(wasFocus
            ? 'Focus session complete! Time for a break.'
            : 'Break over. Ready to focus?'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final settings = ref.watch(settingsProvider);
    final tasks = ref.watch(tasksProvider);
    final selectedId = ref.watch(timerTaskProvider);

    final pending = tasks.where((t) => !t.done).toList();
    final task = tasks.where((t) => t.id == selectedId).firstOrNull ??
        pending.firstOrNull;

    final total = _totalSeconds(settings);
    final remaining = _remaining ?? total;
    var progress = total == 0 ? 0.0 : 1 - remaining / total;
    if (progress < 0) progress = 0;
    if (progress > 1) progress = 1;
    final dots = _sessions > 8 ? 8 : _sessions;

    return Scaffold(
      appBar: AppBar(title: const Text('Timer')),
      body: ScreenBody(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(Gap.m, Gap.s, Gap.m, Gap.l),
          child: Column(
            children: [
              // Task selector
              Material(
                color: appCardColor(context),
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(kRadius),
                  side: BorderSide(color: scheme.outlineVariant.withAlpha(150)),
                ),
                child: PopupMenuButton<int>(
                  enabled: pending.isNotEmpty,
                  tooltip: 'Choose task',
                  onSelected: (id) =>
                      ref.read(timerTaskProvider.notifier).select(id),
                  itemBuilder: (_) => [
                    for (final t in pending)
                      PopupMenuItem(value: t.id, child: Text(t.title)),
                  ],
                  child: Padding(
                    padding: const EdgeInsets.all(Gap.m),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: scheme.primary.withAlpha(34),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(Icons.task_alt_rounded, color: scheme.primary),
                        ),
                        const SizedBox(width: Gap.m),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                task == null ? 'No task to focus on' : 'Task: ${task.title}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: text.titleMedium
                                    ?.copyWith(fontWeight: FontWeight.w700),
                              ),
                              if (task != null)
                                Text(task.course,
                                    style: text.bodyMedium?.copyWith(
                                        color: scheme.onSurfaceVariant)),
                            ],
                          ),
                        ),
                        const Icon(Icons.arrow_drop_down_rounded, size: 30),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: Gap.l),
              // Focus ring with a soft glow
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
                          value: progress,
                          strokeWidth: 12,
                          strokeCap: StrokeCap.round,
                          color: scheme.primary,
                          backgroundColor: scheme.primaryContainer,
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(_mmss(remaining),
                              style: text.displayMedium?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  color: scheme.onSurface)),
                          Text(_onBreak ? 'Break Time' : 'Focus Time',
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
                    onPressed: _running ? null : _start,
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: Text(_remaining != null && !_running ? 'Resume' : 'Start'),
                  ),
                  FilledButton.tonalIcon(
                    onPressed: _running ? _pause : null,
                    icon: const Icon(Icons.pause_rounded),
                    label: const Text('Pause'),
                  ),
                  OutlinedButton.icon(
                    onPressed: _reset,
                    icon: const Icon(Icons.restart_alt_rounded),
                    label: const Text('Reset'),
                  ),
                ],
              ),
              const SizedBox(height: Gap.l),
              // Sessions today: dots + text
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: Gap.m, vertical: Gap.m),
                decoration: BoxDecoration(
                  color: scheme.secondaryContainer,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (var i = 0; i < dots; i++)
                      Padding(
                        padding: const EdgeInsets.only(right: Gap.s),
                        child: Icon(Icons.circle,
                            size: 12, color: scheme.onSecondaryContainer),
                      ),
                    Text('Sessions today: $_sessions',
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
