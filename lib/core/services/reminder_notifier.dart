import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:pharos/core/utils/app_logger.dart';
import 'package:timezone/data/latest_all.dart' as timezone_data;
import 'package:timezone/timezone.dart' as timezone;

/// A ready-to-show notification: the text is already in the user's language.
class ReminderNotificationMessage {
  const ReminderNotificationMessage({required this.id, required this.showAt, required this.title, required this.body});

  final int id;
  final DateTime showAt;
  final String title;
  final String body;
}

abstract class ReminderNotifier {
  /// Replaces everything scheduled earlier with [messages] (an empty list removes all).
  Future<void> replaceAll(List<ReminderNotificationMessage> messages, {required String channelName});
}

/// Shows reminders as local notifications of the phone, so they work without a push server.
class LocalReminderNotifier implements ReminderNotifier {
  LocalReminderNotifier({FlutterLocalNotificationsPlugin? plugin}) : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  static const String _channelId = 'replacement_reminders';

  final FlutterLocalNotificationsPlugin _plugin;
  bool _isInitialized = false;

  Future<void> _initialize() async {
    if (_isInitialized) return;

    timezone_data.initializeTimeZones();
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
    );
    _isInitialized = true;
  }

  Future<void> _requestPermission() async {
    await _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()?.requestNotificationsPermission();
    await _plugin
        .resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(alert: true, badge: true, sound: true);
  }

  @override
  Future<void> replaceAll(List<ReminderNotificationMessage> messages, {required String channelName}) async {
    try {
      await _initialize();
      await _plugin.cancelAll();
      if (messages.isEmpty) return;

      await _requestPermission();

      final details = NotificationDetails(
        android: AndroidNotificationDetails(_channelId, channelName, importance: Importance.defaultImportance),
        iOS: const DarwinNotificationDetails(),
      );
      final now = DateTime.now();

      for (final message in messages) {
        // The instant is exact: "now" in UTC plus the wait, so the device time zone does not matter.
        final showAt = timezone.TZDateTime.now(timezone.UTC).add(message.showAt.difference(now));
        await _plugin.zonedSchedule(
          id: message.id,
          scheduledDate: showAt,
          notificationDetails: details,
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
          title: message.title,
          body: message.body,
        );
      }
    } catch (error) {
      // Notifications are a convenience: a failure must never break the app.
      AppLog.e('Reminder notifications failed: $error');
    }
  }
}
