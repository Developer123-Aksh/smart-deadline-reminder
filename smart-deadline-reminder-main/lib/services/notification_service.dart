import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  static bool _initialized = false;

  static Future<void> initialize() async {
    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');

    const initSettings = InitializationSettings(android: androidInit);

    await _notifications.initialize(initSettings);

    final androidPlugin = _notifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();

    if (androidPlugin != null) {
      await androidPlugin.createNotificationChannel(
        const AndroidNotificationChannel(
          'task_channel',
          'Task Notifications',
          description: 'Task related notifications',
          importance: Importance.max,
        ),
      );

      await androidPlugin.requestNotificationsPermission();
      await androidPlugin.requestExactAlarmsPermission();
    }

    _initialized = true;
  }

  /// 🎉 Welcome (works already)
  static Future<void> showWelcome() async {
    if (!_initialized) return;

    await _notifications.show(
      0,
      'Welcome',
      'Stay productive with Smart Deadline Reminder',
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'task_channel',
          'Task Notifications',
          importance: Importance.high,
          priority: Priority.high,
        ),
      ),
    );
  }

  /// ✅ Task added (DELAYED + SAFE)
  static Future<void> showTaskAdded({
    required int id,
    required String taskTitle,
  }) async {
    if (!_initialized) return;

    // 🔑 CRITICAL: delay so Android does not drop it
    await Future.delayed(const Duration(seconds: 1));

    await _notifications.show(
      id,
      'Deadline Added',
      'Your deadline "$taskTitle" was added successfully',
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'task_channel',
          'Task Notifications',
          importance: Importance.max,
          priority: Priority.high,
        ),
      ),
    );
  }

  /// ⏰ 5-minute reminder (WORKS AFTER TIMEZONE INIT)
  static Future<void> scheduleFiveMinReminder({
    required int id,
    required String taskTitle,
    required DateTime deadline,
  }) async {
    if (!_initialized) return;

    final reminderTime = deadline.subtract(const Duration(minutes: 5));
    if (reminderTime.isBefore(DateTime.now())) return;

    await _notifications.zonedSchedule(
      id,
      'Deadline Reminder',
      'Only 5 minutes left for "$taskTitle"',
      tz.TZDateTime.from(reminderTime, tz.local),
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'task_channel',
          'Task Notifications',
          importance: Importance.max,
          priority: Priority.high,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }
}
