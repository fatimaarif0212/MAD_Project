import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/format.dart';
import '../../app/spacing.dart';
import '../../app/theme.dart';
import '../../data/task.dart';
import '../../data/tasks_notifier.dart';
import '../../data/timer_state.dart';
import '../widgets/primary_button.dart';
import '../widgets/screen_body.dart';

class TaskDetailScreen extends ConsumerWidget {
  const TaskDetailScreen({super.key, required this.id});

  /// Comes from the route: /task/:id
  final int id;

  Widget _row(BuildContext context, IconData icon, String label, String value,
      {bool pill = false}) {
    final s = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.all(Gap.m),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: s.primary.withAlpha(30),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 20, color: s.primary),
          ),
          const SizedBox(width: Gap.m),
          SizedBox(
            width: 88,
            child: Text(label,
                style: text.bodyMedium?.copyWith(color: s.onSurfaceVariant)),
          ),
          Expanded(
            child: pill
                ? Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: Gap.m, vertical: Gap.s),
                      decoration: BoxDecoration(
                        color: s.tertiaryContainer,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(value,
                          style: text.labelLarge?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: s.onTertiaryContainer)),
                    ),
                  )
                : Text(value,
                    style: text.bodyLarge?.copyWith(fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  /// Ask first, then leave the screen BEFORE removing the task.
  Future<void> _confirmDelete(BuildContext context, WidgetRef ref, Task task) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text('Delete this item?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(c, false), child: const Text('Cancel')),
          FilledButton(
              onPressed: () => Navigator.pop(c, true), child: const Text('Delete')),
        ],
      ),
    );
    if (ok == true && context.mounted) {
      final messenger = ScaffoldMessenger.of(context);
      final notifier = ref.read(tasksProvider.notifier);
      final index = ref.read(tasksProvider).indexWhere((t) => t.id == task.id);
      context.pop();
      notifier.remove(task.id);
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text('Deleted "${task.title}"'),
            action: SnackBarAction(
              label: 'Undo',
              onPressed: () => notifier.restore(task, index),
            ),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = Theme.of(context).colorScheme;
    final matches = ref.watch(tasksProvider).where((t) => t.id == id);
    final task = matches.isEmpty ? null : matches.first;

    if (task == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Task Detail')),
        body: ScreenBody(
          child: Center(
            child: Text('Item not found',
                style: Theme.of(context).textTheme.titleMedium),
          ),
        ),
      );
    }

    final divider = Divider(height: 1, indent: Gap.l * 3, color: s.outlineVariant);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task Detail'),
        actions: [
          IconButton(
            tooltip: 'Edit',
            icon: const Icon(Icons.edit_rounded),
            onPressed: () => context.push('/task-form', extra: task.id),
          ),
          IconButton(
            tooltip: 'Delete',
            icon: const Icon(Icons.delete_outline_rounded),
            onPressed: () => _confirmDelete(context, ref, task),
          ),
          const SizedBox(width: Gap.s),
        ],
      ),
      body: ScreenBody(
        child: Padding(
          padding: const EdgeInsets.all(Gap.m),
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  children: [
                    Material(
                      color: appCardColor(context),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(kRadius),
                        side: BorderSide(color: s.outlineVariant.withAlpha(150)),
                      ),
                      child: Column(
                        children: [
                          _row(context, Icons.title_rounded, 'Title', task.title),
                          divider,
                          _row(context, Icons.menu_book_rounded, 'Course', task.course),
                          divider,
                          _row(context, Icons.event_rounded, 'Deadline', dueShort(task.due)),
                          divider,
                          _row(context, Icons.flag_rounded, 'Status',
                              task.done ? 'Done' : 'Pending',
                              pill: true),
                          divider,
                          _row(context, Icons.notes_rounded, 'Notes',
                              task.notes.isEmpty ? '-' : task.notes),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: PrimaryButton(
                      label: 'Start Timer',
                      onPressed: () {
                        ref.read(timerTaskProvider.notifier).select(task.id);
                        context.go('/timer');
                      },
                    ),
                  ),
                  const SizedBox(width: Gap.m),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        ref.read(tasksProvider.notifier).toggle(task.id);
                        if (!task.done) {
                          ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Marked as done')));
                          context.pop();
                        }
                      },
                      child: Text(task.done ? 'Mark pending' : 'Done'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
