import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'task.dart';

/// ALL changes to the task list happen in this one class.
/// Later (Drift / Firestore) only the inside of these methods changes.
class TasksNotifier extends Notifier<List<Task>> {
  int _nextId = 4;

  @override
  List<Task> build() => [
        Task(
          id: 1,
          title: 'Math quiz',
          course: 'Calculus',
          due: DateTime(2026, 11, 30, 9),
          notes: 'Chapters 3 and 4',
        ),
        Task(id: 2, title: 'OS report', course: 'OS', due: DateTime(2026, 12, 2, 17)),
        Task(
          id: 3,
          title: 'MAD lab',
          course: 'MAD',
          due: DateTime(2026, 11, 28, 12),
          done: true,
        ),
      ];

  void add({
    required String title,
    required String course,
    required DateTime due,
    String notes = '',
    bool reminder = true,
  }) {
    state = [
      ...state,
      Task(
        id: _nextId++,
        title: title,
        course: course,
        due: due,
        notes: notes,
        reminder: reminder,
      ),
    ];
  }

  void update(Task task) {
    state = [
      for (final t in state)
        if (t.id == task.id) task else t,
    ];
  }

  void toggle(int id) {
    state = [
      for (final t in state)
        if (t.id == id) t.copyWith(done: !t.done) else t,
    ];
  }

  void remove(int id) {
    state = state.where((t) => t.id != id).toList();
  }

  /// Puts a deleted task back (Undo).
  void restore(Task task, int index) {
    final list = [...state];
    final at = index < 0 ? 0 : (index > list.length ? list.length : index);
    list.insert(at, task);
    state = list;
  }
}

final tasksProvider =
    NotifierProvider<TasksNotifier, List<Task>>(TasksNotifier.new);
