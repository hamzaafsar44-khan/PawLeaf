
import 'package:drift/drift.dart';

import 'app_database.dart';
import 'item.dart';
import 'items_repository.dart';

class DriftItemsRepository implements ItemsRepository {
  final AppDatabase _db;

  DriftItemsRepository(this._db);

  @override
  Stream<List<Item>> watchAll() {
    return (_db.select(_db.itemRows)
          ..orderBy([
            (t) => OrderingTerm.desc(t.id),
          ]))
        .watch()
        .map(
          (rows) => rows.map((r) {
            return Item(
              id: '${r.id}',
              title: r.title,
              description: r.description,
              done: r.done,
            );
          }).toList(),
        );
  }

  @override
  Future<void> add(
    String title,
    String description,
  ) async {
    await _db.into(_db.itemRows).insert(
          ItemRowsCompanion.insert(
            title: title,
            description: Value(description),
          ),
        );
  }

  @override
  Future<void> toggle(Item item) async {
    await (_db.update(_db.itemRows)
          ..where(
            (t) => t.id.equals(int.parse(item.id)),
          ))
        .write(
      ItemRowsCompanion(
        done: Value(!item.done),
      ),
    );
  }

  @override
  Future<void> remove(String id) async {
    await (_db.delete(_db.itemRows)
          ..where(
            (t) => t.id.equals(int.parse(id)),
          ))
        .go();
  }
}
