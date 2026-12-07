import 'package:flutter/material.dart';

import '../../data/sample_data.dart';
import '../widgets/primary_button.dart';

class AddEditReminderScreen extends StatefulWidget {
  const AddEditReminderScreen({super.key, this.reminderId});

  final String? reminderId;

  @override
  State<AddEditReminderScreen> createState() => _AddEditReminderScreenState();
}

class _AddEditReminderScreenState extends State<AddEditReminderScreen> {
  final titleController = TextEditingController();

  String pet = 'Monty (Dog)';
  String type = 'Water';
  String repeat = 'Every 7 days';
  DateTime selectedDate = DateTime(2026, 11, 15);
  TimeOfDay selectedTime = const TimeOfDay(hour: 9, minute: 0);
  bool notify = true;

  Reminder? get existing {
    for (final r in sampleReminders) {
      if (r.id == widget.reminderId) return r;
    }
    return null;
  }

  @override
  void initState() {
    super.initState();

    final r = existing;
    if (r != null) {
      titleController.text = r.title;
      pet = r.pet;
      type = r.type;
      repeat = r.repeat;
      selectedDate = r.date;
      notify = r.notify;

      final parts = r.time.split(':');
      selectedTime = TimeOfDay(
        hour: int.parse(parts[0]),
        minute: int.parse(parts[1]),
      );
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    super.dispose();
  }

  String get dateText =>
      '${selectedDate.day.toString().padLeft(2, '0')}/'
      '${selectedDate.month.toString().padLeft(2, '0')}/'
      '${selectedDate.year}';

  String get timeText =>
      '${selectedTime.hour.toString().padLeft(2, '0')}:'
      '${selectedTime.minute.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.reminderId != null;

    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? 'Edit Reminder' : 'Add Reminder')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('For pet'),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            initialValue: pet,
            items: const [
              DropdownMenuItem(
                value: 'Monty (Dog)',
                child: Text('Monty (Dog)'),
              ),
              DropdownMenuItem(value: 'Luna (Cat)', child: Text('Luna (Cat)')),
              DropdownMenuItem(
                value: 'Fern (Plant)',
                child: Text('Fern (Plant)'),
              ),
              DropdownMenuItem(
                value: 'Monstera (Plant)',
                child: Text('Monstera (Plant)'),
              ),
            ],
            onChanged: (v) => setState(() => pet = v!),
          ),
          const SizedBox(height: 20),
          const Text('Reminder type'),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: ['Water', 'Feed', 'Vet visit', 'Other'].map((t) {
              return ChoiceChip(
                label: Text(t),
                selected: type == t,
                onSelected: (_) => setState(() => type = t),
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          const Text('Title'),
          const SizedBox(height: 8),
          TextField(
            controller: titleController,
            decoration: const InputDecoration(hintText: 'Enter reminder title'),
          ),
          const SizedBox(height: 20),
          const Text('Date'),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () async {
              final result = await showDatePicker(
                context: context,
                initialDate: selectedDate,
                firstDate: DateTime(2020),
                lastDate: DateTime(2035),
              );
              if (result != null) {
                setState(() => selectedDate = result);
              }
            },
            icon: const Icon(Icons.calendar_today_outlined),
            label: Text(dateText),
          ),
          const SizedBox(height: 20),
          const Text('Time'),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () async {
              final result = await showTimePicker(
                context: context,
                initialTime: selectedTime,
              );
              if (result != null) {
                setState(() => selectedTime = result);
              }
            },
            icon: const Icon(Icons.access_time),
            label: Text(timeText),
          ),
          const SizedBox(height: 20),
          const Text('Repeat'),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
          initialValue: repeat,
            items: [
              'Never',
              'Daily',
              'Every 7 days',
              'Monthly',
            ].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
            onChanged: (v) => setState(() => repeat = v!),
          ),
          const SizedBox(height: 12),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Notify me'),
            value: notify,
            onChanged: (v) => setState(() => notify = v),
          ),
          const Text(
            'Notifications require permission from your device settings.',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 24),
          PrimaryButton(
            text: 'Save reminder',
            onPressed: () {
              if (titleController.text.trim().isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Please enter a title')),
                );
                return;
              }

              if (isEditing) {
                final r = existing!;
                r.pet = pet;
                r.type = type;
                r.title = titleController.text.trim();
                r.date = selectedDate;
                r.time = timeText;
                r.repeat = repeat;
                r.notify = notify;
              } else {
                sampleReminders.add(
                  Reminder(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    pet: pet,
                    type: type,
                    title: titleController.text.trim(),
                    date: selectedDate,
                    time: timeText,
                    repeat: repeat,
                    notify: notify,
                  ),
                );
              }

              Navigator.pop(context);
            },
          ),
          if (isEditing) ...[
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () {
                sampleReminders.remove(existing);
                Navigator.pop(context);
              },
              child: const Text('Delete reminder'),
            ),
          ],
        ],
      ),
    );
  }
}
