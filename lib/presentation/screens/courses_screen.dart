import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/spacing.dart';
import '../../data/courses_notifier.dart';
import '../../data/tasks_notifier.dart';
import '../widgets/app_card.dart';
import '../widgets/pattern_bar.dart';
import '../widgets/screen_body.dart';
import '../widgets/text_prompt_dialog.dart';

class CoursesScreen extends ConsumerWidget {
  const CoursesScreen({super.key});

  // "Add Course" alag screen nahi, chhota popup hai.
  Future<void> _showAddCourse(BuildContext context, WidgetRef ref) async {
    final notifier = ref.read(coursesProvider.notifier);
    final existing = ref.read(coursesProvider);
    final name = await promptText(
      context,
      title: 'Add Course',
      label: 'Course name',
      confirmLabel: 'Add',
      emptyMessage: 'Please enter a course name',
      existing: existing,
    );
    if (name != null) notifier.add(name);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final courses = ref.watch(coursesProvider);
    final tasks = ref.watch(tasksProvider);
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Courses')),
      body: ScreenBody(
        child: courses.isEmpty
            ? Center(
                child: Text('No courses yet. Tap + to add one.',
                    style: text.bodyLarge?.copyWith(color: scheme.onSurfaceVariant)),
              )
            : ListView(
                padding: const EdgeInsets.fromLTRB(Gap.m, Gap.s, Gap.m, Gap.m),
                children: [
                  // Same colour per course as in the Stats chart.
                  for (var i = 0; i < courses.length; i++)
                    Builder(builder: (context) {
                      final n = tasks.where((t) => t.course == courses[i]).length;
                      return AppCard(
                        title: courses[i],
                        icon: Icons.menu_book_rounded,
                        accent: kBarColors[i % kBarColors.length],
                        trailingText: '$n ${n == 1 ? 'task' : 'tasks'}',
                      );
                    }),
                  const SizedBox(height: Gap.l * 4),
                ],
              ),
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add course',
        onPressed: () => _showAddCourse(context, ref),
        child: const Icon(Icons.add_rounded, size: 30),
      ),
    );
  }
}
