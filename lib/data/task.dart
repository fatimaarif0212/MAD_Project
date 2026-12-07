/// One study task. Immutable: change it with copyWith (never edit in place).
class Task {
  const Task({
    required this.id,
    required this.title,
    required this.course,
    required this.due,
    this.notes = '',
    this.done = false,
    this.reminder = true,
  });

  final int id;
  final String title;
  final String course;
  final DateTime due;
  final String notes;
  final bool done;
  final bool reminder;

  Task copyWith({
    String? title,
    String? course,
    DateTime? due,
    String? notes,
    bool? done,
    bool? reminder,
  }) =>
      Task(
        id: id,
        title: title ?? this.title,
        course: course ?? this.course,
        due: due ?? this.due,
        notes: notes ?? this.notes,
        done: done ?? this.done,
        reminder: reminder ?? this.reminder,
      );
}
