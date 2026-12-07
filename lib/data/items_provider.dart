
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_database.dart';
import 'item.dart';
import 'items_repository.dart';
import 'drift_items_repository.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();

  ref.onDispose(db.close);

  return db;
});

final itemsRepositoryProvider =
    Provider<ItemsRepository>((ref) {
  return DriftItemsRepository(
    ref.watch(databaseProvider),
  );
});

final itemsProvider =
    StreamProvider<List<Item>>((ref) {
  return ref
      .watch(itemsRepositoryProvider)
      .watchAll();
});
