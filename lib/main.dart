import 'package:flutter/material.dart';
import 'core/di/service_locator.dart';
import 'core/notifications/notification_helper.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initDependencies();

  await NotificationHelper.scheduleEntryReminder();
  await NotificationHelper.scheduleExitReminder();

  runApp(const LeaveGuardApp());
}
