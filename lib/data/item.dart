
class Item {
  final String id;
  final String title;
  final String description;
  final bool done;

  const Item({
    required this.id,
    required this.title,
    this.description = '',
    this.done = false,
  });
}
