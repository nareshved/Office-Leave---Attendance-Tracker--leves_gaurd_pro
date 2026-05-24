import 'package:intl/intl.dart';
import '../constants/app_constants.dart';

class AppDateUtils {
  static String formatDate(DateTime date) {
    return DateFormat(AppConstants.dateFormat).format(date);
  }

  static String formatDateTime(DateTime dateTime) {
    return DateFormat(AppConstants.dateTimeFormat).format(dateTime);
  }

  static String formatTime(DateTime dateTime) {
    return DateFormat(AppConstants.timeFormat).format(dateTime);
  }

  static String formatMonthYear(int month, int year) {
    return DateFormat('MMM yyyy').format(DateTime(year, month));
  }

  static String getMonthName(int month) {
    return DateFormat('MMMM').format(DateTime(0, month));
  }

  static DateTime parseDate(String dateString) {
    return DateFormat(AppConstants.dateFormat).parse(dateString);
  }

  static DateTime parseDateTime(String dateTimeString) {
    return DateFormat(AppConstants.dateTimeFormat).parse(dateTimeString);
  }

  static String getTodayDateString() {
    return formatDate(DateTime.now());
  }

  static String getCurrentDateTimeString() {
    return formatDateTime(DateTime.now());
  }

  static double calculateHoursBetween(DateTime entry, DateTime exit) {
    return exit.difference(entry).inMinutes / 60.0;
  }

  static bool isWeekend(DateTime date) {
    return date.weekday == DateTime.saturday || date.weekday == DateTime.sunday;
  }

  static int getWorkingDaysInMonth(int month, int year) {
    final daysInMonth = DateTime(year, month + 1, 0).day;
    int workingDays = 0;
    for (int day = 1; day <= daysInMonth; day++) {
      final date = DateTime(year, month, day);
      if (!isWeekend(date)) {
        workingDays++;
      }
    }
    return workingDays;
  }
}
