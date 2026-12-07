import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/spacing.dart';
import '../../app/theme.dart';
import '../../data/sample_data.dart';
import '../../data/task.dart';
import '../../data/tasks_provider.dart';
import '../widgets/app_card.dart';
import '../widgets/primary_button.dart';
import '../widgets/screen_body.dart';
import '../widgets/section_title.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // AsyncValue<List<Task>>: loading / error / data mein se ek
    final async = ref.watch(tasksProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: ScreenBody(
        child: async.when(
          loading: () => const _Loading(),
          error: (e, _) => _Error(
            message: '$e',
            onRetry: () => ref.invalidate(tasksProvider), // dobara koshish
          ),
          data: (tasks) => tasks.isEmpty ? const _Empty() : _Data(tasks: tasks),
        ),
      ),
      floatingActionButton: async.hasValue
          ? FloatingActionButton(
              tooltip: 'Add task',
              onPressed: () => context.push('/task-form'),
              child: const Icon(Icons.add_rounded, size: 30),
            )
          : null,
    );
  }
}

class _Data extends ConsumerStatefulWidget {
  const _Data({required this.tasks});
  final List<Task> tasks;

  @override
  ConsumerState<_Data> createState() => _DataState();
}

class _DataState extends ConsumerState<_Data> {
  String _query = ''; // search text

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    // List ab database se aati hai (Home ne ref.watch kiya, yahan pass hui)
    final tasks = widget.tasks;

    final q = _query.trim().toLowerCase();
    final shown = tasks.where((t) => t.title.toLowerCase().contains(q)).toList();
    final doneCount = tasks.where((t) => t.done).length;

    return ListView(
      padding: const EdgeInsets.fromLTRB(Gap.m, Gap.s, Gap.m, Gap.m),
      children: [
        // Quote of the day
        Container(
          decoration: BoxDecoration(
            gradient: brandGradient(scheme),
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: scheme.primary.withAlpha(60),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: Stack(
              children: [
                Positioned(
                  right: -12,
                  top: -16,
                  child: Icon(Icons.format_quote_rounded,
                      size: 130, color: scheme.onPrimary.withAlpha(34)),
                ),
                Padding(
                  padding: const EdgeInsets.all(Gap.l),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.wb_sunny_rounded,
                          color: scheme.onPrimary.withAlpha(230), size: 22),
                      const SizedBox(height: Gap.s),
                      Text('"${sampleQuote.$1}"',
                          style: text.titleLarge?.copyWith(
                              fontStyle: FontStyle.italic,
                              fontWeight: FontWeight.w600,
                              height: 1.3,
                              color: scheme.onPrimary)),
                      const SizedBox(height: Gap.m),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text('- ${sampleQuote.$2}',
                            style: text.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: scheme.onPrimary.withAlpha(225))),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: Gap.m),
        // Progress: "1 of 3 tasks done"
        Material(
          color: appCardColor(context),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(kRadius),
            side: BorderSide(color: scheme.outlineVariant.withAlpha(150)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(Gap.m),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.trending_up_rounded, color: scheme.primary),
                    const SizedBox(width: Gap.s),
                    Expanded(
                      child: Text('$doneCount of ${tasks.length} tasks done',
                          style: text.titleSmall
                              ?.copyWith(fontWeight: FontWeight.w700)),
                    ),
                  ],
                ),
                const SizedBox(height: Gap.s),
                LinearProgressIndicator(
                  value: doneCount / tasks.length,
                  minHeight: 10,
                  borderRadius: BorderRadius.circular(8),
                  backgroundColor: scheme.primaryContainer,
                  color: scheme.primary,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: Gap.m),
        // Search: typing filters the list
        TextField(
          onChanged: (v) => setState(() => _query = v),
          decoration:
              appField(context, label: 'Search tasks', icon: Icons.search_rounded),
        ),
        const SectionTitle("Today's Tasks"),
        if (shown.isEmpty)
          Padding(
            padding: const EdgeInsets.all(Gap.l),
            child: Center(
              child: Text('No matching tasks',
                  style:
                      text.bodyLarge?.copyWith(color: scheme.onSurfaceVariant)),
            ),
          ),
        for (final t in shown)
          AppCard(
            title: t.title,
            subtitle: t.course,
            icon: t.done
                ? Icons.check_circle_rounded
                : Icons.radio_button_unchecked_rounded,
            accent: t.done ? scheme.primary : scheme.tertiary,
            done: t.done,
            trailingText: t.done ? 'Done' : 'Due: ${t.due}',
            // Har card apna id le kar Detail kholta hai
            onTap: () => context.push('/task/${t.id}'),
            // ref.read: button dabane par ek dafa (redraw nahi)
            onIconTap: () => ref.read(tasksRepositoryProvider).toggle(t),
            iconTapLabel: t.done ? 'Mark as pending' : 'Mark as done',
          ),
        const SizedBox(height: Gap.l * 4), // FAB ke neeche jagah
      ],
    );
  }
}

class _StateBadge extends StatelessWidget {
  const _StateBadge({required this.icon, required this.color});
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
        width: 128,
        height: 128,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color.withAlpha(30),
        ),
        child: Center(
          child: Container(
            width: 92,
            height: 92,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withAlpha(45),
            ),
            child: Icon(icon, size: 48, color: color),
          ),
        ),
      );
}

class _Loading extends StatelessWidget {
  const _Loading();

  @override
  Widget build(BuildContext context) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 56,
              height: 56,
              child: CircularProgressIndicator(
                strokeWidth: 6,
                strokeCap: StrokeCap.round,
                backgroundColor: Theme.of(context).colorScheme.primaryContainer,
              ),
            ),
            const SizedBox(height: Gap.m),
            Text('Loading tasks...',
                style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
      );
}

class _Empty extends StatelessWidget {
  const _Empty();

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(Gap.l),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _StateBadge(
                  icon: Icons.checklist_rounded,
                  color: Theme.of(context).colorScheme.secondary),
              const SizedBox(height: Gap.m),
              Text('No tasks yet!',
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: Gap.s),
              Text('Nothing here yet. Tap + to add one.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant)),
              const SizedBox(height: Gap.l),
              SizedBox(
                width: 200,
                child: PrimaryButton(
                    label: '+ Add Task', onPressed: () => context.push('/task-form')),
              ),
            ],
          ),
        ),
      );
}

class _Error extends StatelessWidget {
  const _Error({required this.onRetry, required this.message});
  final VoidCallback onRetry;
  final String message;

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(Gap.l),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _StateBadge(
                  icon: Icons.cloud_off_rounded,
                  color: Theme.of(context).colorScheme.error),
              const SizedBox(height: Gap.m),
              Text('Could not load',
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: Gap.s),
              Text(message, textAlign: TextAlign.center),
              const SizedBox(height: Gap.l),
              SizedBox(
                width: 200,
                child: PrimaryButton(label: 'Retry', onPressed: onRetry),
              ),
            ],
          ),
        ),
      );
}
