import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart'; // build_runner isay banata hai

// Table ka naam TaskRows, taake generated class (TaskRow) hamare Task se na takraye.
@DataClassName('TaskRow')
class TaskRows extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get course => text()();
  TextColumn get due => text()();
  TextColumn get notes => text().withDefault(const Constant(''))();
  BoolColumn get done => boolean().withDefault(const Constant(false))();
}

@DriftDatabase(tables: [TaskRows])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1; // table badli? ise barhao aur migration likho
}

QueryExecutor _openConnection() => driftDatabase(
      name: 'study_planner_db',
      web: DriftWebOptions(
        sqlite3Wasm: Uri.parse('sqlite3.wasm'),
        driftWorker: Uri.parse('drift_worker.js'),
      ),
    );
