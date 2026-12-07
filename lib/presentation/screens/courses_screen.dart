import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/spacing.dart';
import '../../app/theme.dart';
import '../../data/sample_data.dart';
import '../../data/tasks_provider.dart';
import '../widgets/app_card.dart';
import '../widgets/pattern_bar.dart';
import '../widgets/screen_body.dart';

class CoursesScreen extends ConsumerWidget {
  const CoursesScreen({super.key});

  // "Add Course" alag screen nahi, chhota popup hai.
  void _showAddCourse(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text('Add Course'),
        content: TextField(
          autofocus: true,
          decoration: appField(ctx, label: 'Course name'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(ctx), child: const Text('Add')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(tasksProvider).value ?? []; // counts database se
    return Scaffold(
      appBar: AppBar(title: const Text('Courses')),
      body: ScreenBody(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(Gap.m, Gap.s, Gap.m, Gap.m),
          children: [
            // Stats chart wala same colour har course ka
            for (var i = 0; i < sampleCourses.length; i++)
              AppCard(
                title: sampleCourses[i].$1,
                icon: Icons.menu_book_rounded,
                accent: kBarColors[i % kBarColors.length],
                trailingText: () {
                  final n = tasks.where((t) => t.course == sampleCourses[i].$1).length;
                  return '$n ${n == 1 ? 'task' : 'tasks'}';
                }(),
              ),
            const SizedBox(height: Gap.l * 4),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add course',
        onPressed: () => _showAddCourse(context),
        child: const Icon(Icons.add_rounded, size: 30),
      ),
    );
  }
}
