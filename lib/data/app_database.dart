
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

@DataClassName('ReminderRow')
class ReminderRows extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get pet => text()();

  TextColumn get type => text()();

  TextColumn get title => text()();

  DateTimeColumn get date => dateTime()();

  TextColumn get time => text()();

  TextColumn get repeat => text()();

  BoolColumn get notify =>
      boolean().withDefault(const Constant(true))();

  BoolColumn get enabled =>
      boolean().withDefault(const Constant(true))();

  BoolColumn get done =>
      boolean().withDefault(const Constant(false))();
}

@DriftDatabase(tables: [ReminderRows])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;
}

QueryExecutor _openConnection() {
  return driftDatabase(
    name: 'pawleaf_reminders',
  );
}
