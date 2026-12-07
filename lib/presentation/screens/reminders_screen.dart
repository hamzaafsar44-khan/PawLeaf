import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../data/sample_data.dart';
import '../widgets/reminder_card.dart';

class RemindersScreen extends StatefulWidget {
  const RemindersScreen({super.key});

  @override
  State<RemindersScreen> createState() => _RemindersScreenState();
}

class _RemindersScreenState extends State<RemindersScreen> {
  bool showDone = false;

  bool sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = today.add(const Duration(days: 1));

    final reminders = sampleReminders.where((r) => r.done == showDone).toList();

    final overdue = reminders.where((r) {
      final date = DateTime(r.date.year, r.date.month, r.date.day);
      return date.isBefore(today);
    }).toList();

    final todayList = reminders.where((r) => sameDay(r.date, today)).toList();
    final tomorrowList = reminders
        .where((r) => sameDay(r.date, tomorrow))
        .toList();

    final later = reminders.where((r) {
      final date = DateTime(r.date.year, r.date.month, r.date.day);
      return date.isAfter(tomorrow);
    }).toList();

    Widget section(
      String title,
      List<Reminder> items, {
      bool allowDone = false,
    }) {
      if (items.isEmpty) return const SizedBox.shrink();

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Text(
              title,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
          ),
          ...items.map(
            (r) => ReminderCard(
              reminder: r,
              onTap: () => context.push('/reminders/${r.id}'),
              onDone: allowDone ? () => setState(() => r.done = true) : null,
              onToggle: allowDone
                  ? null
                  : (value) => setState(() => r.enabled = value),
            ),
          ),
        ],
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Reminders',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () => context.push('/reminders/new'),
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          Row(
            children: [
              ChoiceChip(
                label: const Text('Upcoming'),
                selected: !showDone,
                onSelected: (_) => setState(() => showDone = false),
              ),
              const SizedBox(width: 10),
              ChoiceChip(
                label: const Text('Done'),
                selected: showDone,
                onSelected: (_) => setState(() => showDone = true),
              ),
            ],
          ),
          if (!showDone) ...[
            section('Overdue (${overdue.length})', overdue, allowDone: true),
            section('Today', todayList),
            section('Tomorrow', tomorrowList),
            section('Later', later),
          ] else
            section('Completed reminders', reminders),
          const SizedBox(height: 20),
          const Divider(),
          const ListTile(
            leading: Icon(Icons.notifications_active_outlined),
            title: Text('Notifications'),
            subtitle: Text('Reminder notifications are enabled'),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {},
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.spa_outlined),
            label: 'My Care',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_outlined),
            label: 'Reminders',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.explore_outlined),
            label: 'Discover',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
