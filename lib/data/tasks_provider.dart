import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_database.dart';
import 'drift_tasks_repository.dart';
import 'task.dart';
import 'tasks_repository.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

// THE ONE LINE jo data source badalne par change hoti hai
final tasksRepositoryProvider = Provider<TasksRepository>(
  (ref) => DriftTasksRepository(ref.watch(databaseProvider)),
);

// Screens ko AsyncValue<List<Task>> milti hai: loading / error / data
final tasksProvider = StreamProvider<List<Task>>(
  (ref) => ref.watch(tasksRepositoryProvider).watchAll(),
);
