import 'package:go_router/go_router.dart';

import '../presentation/screens/reminders_screen.dart';
import '../presentation/screens/add_edit_reminder_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/reminders',
  routes: [
    GoRoute(
      path: '/reminders',
      builder: (context, state) => const RemindersScreen(),
    ),
    GoRoute(
      path: '/reminders/new',
      builder: (context, state) => const AddEditReminderScreen(),
    ),
    GoRoute(
      path: '/reminders/:id',
      builder: (context, state) =>
          AddEditReminderScreen(reminderId: state.pathParameters['id']),
    ),
  ],
);
