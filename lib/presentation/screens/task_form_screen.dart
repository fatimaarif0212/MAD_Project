import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/format.dart';
import '../../app/spacing.dart';
import '../../app/theme.dart';
import '../../data/courses_notifier.dart';
import '../../data/task.dart';
import '../../data/tasks_notifier.dart';
import '../widgets/primary_button.dart';
import '../widgets/screen_body.dart';

/// Ek hi screen Add Task aur Edit Task dono ke liye.
/// [taskId] null => Add, otherwise => Edit that task.
class TaskFormScreen extends ConsumerStatefulWidget {
  const TaskFormScreen({super.key, this.taskId});
  final int? taskId;

  @override
  ConsumerState<TaskFormScreen> createState() => _TaskFormScreenState();
}

class _TaskFormScreenState extends ConsumerState<TaskFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _title;
  late final TextEditingController _notes;
  Task? _editing;
  String? _course;
  late DateTime _due;
  bool _reminder = true;

  bool get _isEdit => _editing != null;

  @override
  void initState() {
    super.initState();
    final id = widget.taskId;
    if (id != null) {
      final match = ref.read(tasksProvider).where((t) => t.id == id);
      if (match.isNotEmpty) _editing = match.first;
    }
    _title = TextEditingController(text: _editing?.title ?? '');
    _notes = TextEditingController(text: _editing?.notes ?? '');
    _course = _editing?.course;
    final now = DateTime.now();
    _due = _editing?.due ?? DateTime(now.year, now.month, now.day + 1, 9);
    _reminder = _editing?.reminder ?? true;
  }

  @override
  void dispose() {
    _title.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _pickDeadline() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _due,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_due),
    );
    if (time == null || !mounted) return;
    setState(() {
      _due = DateTime(date.year, date.month, date.day, time.hour, time.minute);
    });
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return; // shows the red messages
    final notifier = ref.read(tasksProvider.notifier);
    final title = _title.text.trim();
    final notes = _notes.text.trim();
    if (_editing != null) {
      notifier.update(_editing!.copyWith(
        title: title,
        course: _course!,
        due: _due,
        notes: notes,
        reminder: _reminder,
      ));
    } else {
      notifier.add(
        title: title,
        course: _course!,
        due: _due,
        notes: notes,
        reminder: _reminder,
      );
    }
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Saved')));
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;
    final courses = ref.watch(coursesProvider);
    return Scaffold(
      appBar: AppBar(title: Text(_isEdit ? 'Edit Task' : 'Add Task')),
      body: ScreenBody(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(Gap.m),
            children: [
              TextFormField(
                controller: _title,
                textInputAction: TextInputAction.next,
                textCapitalization: TextCapitalization.sentences,
                decoration: appField(context, label: 'Title', icon: Icons.title_rounded),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Please enter a title' : null,
              ),
              const SizedBox(height: Gap.m),
              DropdownButtonFormField<String>(
                value: courses.contains(_course) ? _course : null,
                borderRadius: BorderRadius.circular(16),
                decoration:
                    appField(context, label: 'Course', icon: Icons.menu_book_rounded),
                items: [
                  for (final c in courses) DropdownMenuItem(value: c, child: Text(c)),
                ],
                onChanged: (v) => setState(() => _course = v),
                validator: (v) => v == null ? 'Please choose a course' : null,
              ),
              const SizedBox(height: Gap.m),
              InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: _pickDeadline,
                child: InputDecorator(
                  decoration: appField(
                    context,
                    label: 'Deadline',
                    icon: Icons.event_rounded,
                    suffix: const Icon(Icons.calendar_today_outlined),
                  ),
                  child: Text(dueLong(_due)),
                ),
              ),
              const SizedBox(height: Gap.m),
              Material(
                color: appCardColor(context),
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: s.outlineVariant),
                ),
                child: SwitchListTile(
                  secondary:
                      Icon(Icons.notifications_active_outlined, color: s.primary),
                  title: const Text('Reminder',
                      style: TextStyle(fontWeight: FontWeight.w600)),
                  value: _reminder,
                  onChanged: (v) => setState(() => _reminder = v),
                ),
              ),
              const SizedBox(height: Gap.m),
              TextFormField(
                controller: _notes,
                maxLines: 3,
                textCapitalization: TextCapitalization.sentences,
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
}
