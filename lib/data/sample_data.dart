class Reminder {
  Reminder({
    required this.id,
    required this.pet,
    required this.type,
    required this.title,
    required this.date,
    required this.time,
    required this.repeat,
    this.notify = true,
    this.enabled = true,
    this.done = false,
  });

  final String id;
  String pet;
  String type;
  String title;
  DateTime date;
  String time;
  String repeat;
  bool notify;
  bool enabled;
  bool done;
}

final List<Reminder> sampleReminders = [
  Reminder(
    id: '1',
    pet: 'Fern (Plant)',
    type: 'Water',
    title: 'Water Fern',
    date: DateTime(2026, 11, 22),
    time: '09:00',
    repeat: 'Never',
  ),
  Reminder(
    id: '2',
    pet: 'Monty (Dog)',
    type: 'Feed',
    title: 'Feed Monty',
    date: DateTime(2026, 11, 23),
    time: '08:00',
    repeat: 'Daily',
  ),
  Reminder(
    id: '3',
    pet: 'Monstera (Plant)',
    type: 'Water',
    title: 'Water Monstera',
    date: DateTime(2026, 11, 23),
    time: '09:00',
    repeat: 'Every 7 days',
  ),
  Reminder(
    id: '4',
    pet: 'Fern (Plant)',
    type: 'Other',
    title: 'Fertilize Fern',
    date: DateTime(2026, 11, 24),
    time: '18:00',
    repeat: 'Monthly',
  ),
  Reminder(
    id: '5',
    pet: 'Luna (Cat)',
    type: 'Vet visit',
    title: 'Vet visit - Luna',
    date: DateTime(2026, 12, 12),
    time: '10:30',
    repeat: 'Never',
  ),
];
