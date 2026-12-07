
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/item.dart';
import '../data/items_provider.dart';

class DetailScreen extends ConsumerStatefulWidget {
  final Item item;

  const DetailScreen({
    super.key,
    required this.item,
  });

  @override
  ConsumerState<DetailScreen> createState() =>
      _DetailScreenState();
}

class _DetailScreenState
    extends ConsumerState<DetailScreen> {

  late Item item;
  bool busy = false;

  @override
  void initState() {
    super.initState();
    item = widget.item;
  }

  Future<void> toggleItem() async {
    setState(() {
      busy = true;
    });

    try {
      await ref.read(itemsRepositoryProvider).toggle(item);

      if (!mounted) return;

      setState(() {
        item = Item(
          id: item.id,
          title: item.title,
          description: item.description,
          done: !item.done,
        );
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Toggle failed: $e'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          busy = false;
        });
      }
    }
  }

  Future<void> deleteItem() async {
    try {
      await ref.read(itemsRepositoryProvider).remove(item.id);

      if (!mounted) return;

      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Delete failed: $e'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Item Details'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(
              item.title,
              style: Theme.of(context).textTheme.headlineMedium,
            ),

            const SizedBox(height: 16),

            Text(item.description),

            const SizedBox(height: 20),

            Text(
              item.done ? 'Completed' : 'Not completed',
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: busy ? null : toggleItem,

              child: Text(
                item.done
                    ? 'Mark Incomplete'
                    : 'Mark Complete',
              ),
            ),

            const SizedBox(height: 12),

            ElevatedButton(
              onPressed: deleteItem,

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),

              child: const Text('Delete Item'),
            ),
          ],
        ),
      ),
    );
  }
}
