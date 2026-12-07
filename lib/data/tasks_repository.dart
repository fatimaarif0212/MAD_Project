import 'task.dart';

/// The contract. Screens only know THIS, never Drift (or Firestore / HTTP).
abstract class TasksRepository {
  Stream<List<Task>> watchAll();
  Future<void> add({
    required String title,
    required String course,
    required String due,
    String notes = '',
  });
  Future<void> toggle(Task task);
  Future<void> remove(String id);
}
