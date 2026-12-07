import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/format.dart';
import '../../app/spacing.dart';
import '../../app/theme.dart';
import '../../data/sample_data.dart';
import '../../data/task.dart';
import '../../data/tasks_notifier.dart';
import '../widgets/app_card.dart';
import '../widgets/primary_button.dart';
import '../widgets/screen_body.dart';
import '../widgets/section_title.dart';

/// Home ki 4 states: loading / empty / error / data.
/// AppBar ke menu se state badal kar dekh sakte hain (sirf demo ke liye).
enum HomeViewState { loading, empty, error, data }

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  HomeViewState _state = HomeViewState.data;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('Home'),
          actions: [
            PopupMenuButton<HomeViewState>(
              tooltip: 'Demo: change state',
              icon: const Icon(Icons.visibility_outlined),
              onSelected: (s) => setState(() => _state = s),
              itemBuilder: (_) => [
                for (final s in HomeViewState.values)
                  PopupMenuItem(value: s, child: Text(s.name)),
              ],
            ),
            const SizedBox(width: Gap.s),
          ],
        ),
        // Wider than other screens so the list can become a grid.
        body: ScreenBody(
          maxWidth: 1100,
          child: switch (_state) {
            HomeViewState.loading => const _Loading(),
            HomeViewState.empty => const _Empty(),
            HomeViewState.error =>
              _Error(onRetry: () => setState(() => _state = HomeViewState.data)),
            HomeViewState.data => const _Data(),
          },
        ),
        floatingActionButton: _state == HomeViewState.data
            ? FloatingActionButton(
                tooltip: 'Add task',
                onPressed: () => context.push('/task-form'),
                child: const Icon(Icons.add_rounded, size: 30),
              )
            : null,
      );
}

class _Data extends ConsumerStatefulWidget {
  const _Data();

  @override
  ConsumerState<_Data> createState() => _DataState();
}

class _DataState extends ConsumerState<_Data> {
  String _query = '';

  /// Swipe-to-delete with Undo.
  void _delete(Task t) {
    final notifier = ref.read(tasksProvider.notifier);
    final index = ref.read(tasksProvider).indexWhere((x) => x.id == t.id);
    notifier.remove(t.id);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Deleted "${t.title}"'),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () => notifier.restore(t, index),
          ),
        ),
      );
  }

  Widget _card(Task t) {
    final scheme = Theme.of(context).colorScheme;
    return Dismissible(
      key: ValueKey(t.id),
      direction: DismissDirection.endToStart,
      background: Container(
        margin: const EdgeInsets.only(bottom: Gap.s),
        padding: const EdgeInsets.only(right: Gap.l),
        alignment: Alignment.centerRight,
        decoration: BoxDecoration(
          color: scheme.errorContainer,
          borderRadius: BorderRadius.circular(kRadius),
        ),
        child: Icon(Icons.delete_rounded, color: scheme.onErrorContainer),
      ),
      onDismissed: (_) => _delete(t),
      child: AppCard(
        title: t.title,
        subtitle: t.course,
        icon: t.done
            ? Icons.check_circle_rounded
            : Icons.radio_button_unchecked_rounded,
        accent: t.done ? scheme.primary : scheme.tertiary,
        done: t.done,
        trailingText: t.done ? 'Done' : 'Due: ${shortDay(t.due)}',
        onTap: () => context.push('/task/${t.id}'),
        onIconTap: () => ref.read(tasksProvider.notifier).toggle(t.id),
        iconTapLabel: t.done ? 'Mark as pending' : 'Mark as done',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final tasks = ref.watch(tasksProvider); // rebuilds when the list changes
    if (tasks.isEmpty) return const _Empty();

    final q = _query.trim().toLowerCase();
    final shown = tasks.where((t) => t.title.toLowerCase().contains(q)).toList();
    final doneCount = tasks.where((t) => t.done).length;

    final header = <Widget>[
      // Quote of the day: calm gradient hero card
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
      // Progress summary (calculated from the real task list)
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
        decoration: appField(context, label: 'Search tasks', icon: Icons.search_rounded),
      ),
      const SectionTitle("Today's Tasks"),
    ];

    return LayoutBuilder(builder: (context, c) {
      final cols = c.maxWidth > 900 ? 3 : c.maxWidth > 600 ? 2 : 1;
      return CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(Gap.m, Gap.s, Gap.m, 0),
            sliver: SliverList(delegate: SliverChildListDelegate(header)),
          ),
          if (shown.isEmpty)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(Gap.l),
                child: Center(
                  child: Text('No matching tasks',
                      style: text.bodyLarge
                          ?.copyWith(color: scheme.onSurfaceVariant)),
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: Gap.m),
              sliver: cols == 1
                  ? SliverList.builder(
                      itemCount: shown.length,
                      itemBuilder: (context, i) => _card(shown[i]),
                    )
                  : SliverGrid.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: cols,
                        crossAxisSpacing: Gap.m,
                        mainAxisExtent: 96,
                      ),
                      itemCount: shown.length,
                      itemBuilder: (context, i) => _card(shown[i]),
                    ),
            ),
          const SliverToBoxAdapter(child: SizedBox(height: Gap.l * 4)), // FAB ke neeche jagah
        ],
      );
    });
  }
}

/// Big soft circle that holds the icon of the loading / empty / error states.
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
  const _Error({required this.onRetry});
  final VoidCallback onRetry;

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
