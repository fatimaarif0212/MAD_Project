import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/spacing.dart';
import '../../app/theme.dart';
import '../../data/sample_data.dart';
import '../../data/tasks_provider.dart';
import '../widgets/primary_button.dart';
import '../widgets/screen_body.dart';

/// Add Task: form jo input check karta hai (validation).
class TaskFormScreen extends ConsumerStatefulWidget {
  const TaskFormScreen({super.key});

  @override
  ConsumerState<TaskFormScreen> createState() => _TaskFormScreenState();
}

class _TaskFormScreenState extends ConsumerState<TaskFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController(); // dispose() mein band karna zaroori
  final _due = TextEditingController();
  final _notes = TextEditingController();
  String? _course;

  @override
  void dispose() {
    _title.dispose();
    _due.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return; // red messages dikhata hai
    try {
      // Notifier nahi, ab repository (database mein likhta hai)
      await ref.read(tasksRepositoryProvider).add(
            title: _title.text.trim(),
            course: _course!,
            due: _due.text.trim(),
            notes: _notes.text.trim(),
          );
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Saved')));
      context.pop();
    } catch (e) {
      // Save fail: form khula rahe, message dikhao
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Could not save: $e')));
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Add Task')),
        body: ScreenBody(
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(Gap.m),
              children: [
                TextFormField(
                  controller: _title,
                  textInputAction: TextInputAction.next,
                  decoration:
                      appField(context, label: 'Title', icon: Icons.title_rounded),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Please enter a title' : null,
                ),
                const SizedBox(height: Gap.m),
                DropdownButtonFormField<String>(
                  value: _course,
                  borderRadius: BorderRadius.circular(16),
                  decoration: appField(context,
                      label: 'Course', icon: Icons.menu_book_rounded),
                  items: [
                    for (final c in sampleCourses)
                      DropdownMenuItem(value: c.$1, child: Text(c.$1)),
                  ],
                  onChanged: (v) => setState(() => _course = v),
                  validator: (v) => v == null ? 'Please choose a course' : null,
                ),
                const SizedBox(height: Gap.m),
                TextFormField(
                  controller: _due,
                  textInputAction: TextInputAction.next,
                  decoration: appField(context,
                      label: 'Deadline (e.g. Mon 9 AM)', icon: Icons.event_rounded),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Please enter a deadline'
                      : null,
                ),
                const SizedBox(height: Gap.m),
                TextFormField(
                  controller: _notes,
                  maxLines: 3,
                  decoration: appField(context,
                      label: 'Notes', icon: Icons.notes_rounded, alignHint: true),
                ),
                const SizedBox(height: Gap.l),
                Row(
                  children: [
                    Expanded(child: PrimaryButton(label: 'Save', onPressed: _save)),
                    const SizedBox(width: Gap.m),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => context.pop(),
                        child: const Text('Cancel'),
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
