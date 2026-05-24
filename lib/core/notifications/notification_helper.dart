import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz_data;

class NotificationHelper {
  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  static bool _initialized = false;

  static Future<void> initialize() async {
    if (_initialized) return;

    tz_data.initializeTimeZones();

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    await _plugin.initialize(
      const InitializationSettings(android: androidSettings, iOS: iosSettings),
    );

    _initialized = true;
  }

  static Future<void> showNotification({
    required int id,
    required String title,
    required String body,
  }) async {
    const androidDetails = AndroidNotificationDetails(
      'leave_guard_channel',
      'LeaveGuard Notifications',
      channelDescription: 'Notifications for attendance and leave reminders',
      importance: Importance.high,
      priority: Priority.high,
    );

    const iosDetails = DarwinNotificationDetails();

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _plugin.show(id, title, body, details);
  }

  static Future<void> scheduleDaily({
    required int id,
    required String title,
    required String body,
    required int hour,
    required int minute,
  }) async {
    const androidDetails = AndroidNotificationDetails(
      'leave_guard_channel',
      'LeaveGuard Notifications',
      channelDescription: 'Notifications for attendance and leave reminders',
      importance: Importance.high,
      priority: Priority.high,
    );

    const iosDetails = DarwinNotificationDetails();

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _plugin.periodicallyShow(
      id,
      title,
      body,
      RepeatInterval.daily,
      details,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
    );
  }

  static Future<void> cancelNotification(int id) async {
    await _plugin.cancel(id);
  }

  static Future<void> cancelAll() async {
    await _plugin.cancelAll();
  }

  static Future<void> scheduleEntryReminder({
    int hour = 9,
    int minute = 0,
  }) async {
    await scheduleDaily(
      id: 1,
      title: 'Office Entry Reminder',
      body: 'Don\'t forget to mark your attendance entry!',
      hour: hour,
      minute: minute,
    );
  }

  static Future<void> scheduleExitReminder({
    int hour = 18,
    int minute = 0,
  }) async {
    await scheduleDaily(
      id: 2,
      title: 'Office Exit Reminder',
      body: 'Time to mark your exit and wrap up!',
      hour: hour,
      minute: minute,
    );
  }

  static Future<void> showLeaveBalanceAlert(int remaining) async {
    await showNotification(
      id: 3,
      title: 'Low Leave Balance!',
      body: 'You only have $remaining paid leaves remaining this year.',
    );
  }

  static Future<void> showSalaryDayReminder() async {
    await showNotification(
      id: 4,
      title: 'Salary Day Reminder',
      body: 'Your salary calculation is due tomorrow!',
    );
  }
}
