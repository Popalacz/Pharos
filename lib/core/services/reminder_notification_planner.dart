import 'package:pharos/data/models/reminder_model.dart';

/// One local notification that should be shown on [showAt] about [reminder].
class PlannedReminderNotification {
  const PlannedReminderNotification({required this.reminder, required this.showAt, required this.isDueDay});

  final ReminderModel reminder;
  final DateTime showAt;

  /// True when the notification is shown on the due date itself, false when it is the earlier heads-up.
  final bool isDueDay;

  /// The product id keeps the notification id stable, so scheduling it again replaces the old one.
  int get id => reminder.product.id;
}

/// Decides when each reminder is announced on the phone: a week before the due date, or on the due date
/// when the week before has already passed. Reminders that are already overdue are only shown in the list.
class ReminderNotificationPlanner {
  const ReminderNotificationPlanner();

  static const int leadDays = 7;
  static const int showAtHour = 9;

  List<PlannedReminderNotification> plan(List<ReminderModel> reminders, DateTime now) {
    final planned = <PlannedReminderNotification>[];

    for (final reminder in reminders) {
      final headsUp = _atShowHour(reminder.dueDate.subtract(const Duration(days: leadDays)));
      if (headsUp.isAfter(now)) {
        planned.add(PlannedReminderNotification(reminder: reminder, showAt: headsUp, isDueDay: false));
        continue;
      }

      final dueDay = _atShowHour(reminder.dueDate);
      if (dueDay.isAfter(now)) {
        planned.add(PlannedReminderNotification(reminder: reminder, showAt: dueDay, isDueDay: true));
      }
    }

    return planned;
  }

  DateTime _atShowHour(DateTime day) => DateTime(day.year, day.month, day.day, showAtHour);
}
