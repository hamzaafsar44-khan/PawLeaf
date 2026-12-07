
import 'item.dart';

abstract class ItemsRepository {
  Stream<List<Item>> watchAll();

  Future<void> add(String title, String description);

  Future<void> toggle(Item item);

  Future<void> remove(String id);
}
