import 'package:drift/drift.dart';

import 'app_database.dart';
import 'task.dart';
import 'tasks_repository.dart';

/// Sirf yehi file Drift ke baare mein jaanti hai.
class DriftTasksRepository implements TasksRepository {
  DriftTasksRepository(this._db);
  final AppDatabase _db;

  @override
  Stream<List<Task>> watchAll() =>
      (_db.select(_db.taskRows)..orderBy([(t) => OrderingTerm.desc(t.id)]))
          .watch() // har change ke BAAD dobara emit hota hai
          .map((rows) => rows
              .map((r) => Task(
                    id: '${r.id}',
                    title: r.title,
                    course: r.course,
                    due: r.due,
                    notes: r.notes,
                    done: r.done,
                  ))
              .toList());

  @override
  Future<void> add({
    required String title,
    required String course,
    required String due,
    String notes = '',
  }) =>
      _db.into(_db.taskRows).insert(TaskRowsCompanion.insert(
            title: title,
            course: course,
            due: due,
            notes: Value(notes),
          ));

  @override
  Future<void> toggle(Task task) =>
      (_db.update(_db.taskRows)..where((t) => t.id.equals(int.parse(task.id))))
          .write(TaskRowsCompanion(done: Value(!task.done)));

  @override
  Future<void> remove(String id) =>
      (_db.delete(_db.taskRows)..where((t) => t.id.equals(int.parse(id)))).go();
}
