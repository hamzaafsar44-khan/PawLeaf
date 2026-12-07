import 'package:flutter/material.dart';

import '../../data/sample_data.dart';

class ReminderCard extends StatelessWidget {
  const ReminderCard({
    super.key,
    required this.reminder,
    required this.onTap,
    this.onDone,
    this.onToggle,
  });

  final Reminder reminder;
  final VoidCallback onTap;
  final VoidCallback? onDone;
  final ValueChanged<bool>? onToggle;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFF3F3F3),
          child: Icon(
            reminder.type == 'Water'
                ? Icons.water_drop_outlined
                : reminder.type == 'Feed'
                ? Icons.restaurant_outlined
                : reminder.type == 'Vet visit'
                ? Icons.medical_services_outlined
                : Icons.notifications_outlined,
            color: const Color(0xFF252525),
          ),
        ),
        title: Text(
          reminder.title,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          '${reminder.pet} • ${reminder.time} • ${reminder.repeat}',
        ),
        trailing: onDone != null
            ? TextButton(onPressed: onDone, child: const Text('Done'))
            : onToggle != null
            ? Switch(value: reminder.enabled, onChanged: onToggle)
            : const Icon(Icons.chevron_right),
      ),
    );
  }
}
