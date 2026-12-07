/// Ek study task. id String hai: Drift, Firestore aur REST sab ke liye chalta hai.
class Task {
  const Task({
    required this.id,
    required this.title,
    required this.course,
    required this.due,
    this.notes = '',
    this.done = false,
  });

  final String id;
  final String title;
  final String course;
  final String due; // e.g. "Mon 9 AM"
  final String notes;
  final bool done;
}
