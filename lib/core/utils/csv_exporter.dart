import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../../features/attendance/domain/entities/attendance_entity.dart';

class CsvExporter {
  static Future<File> exportAttendance({
    required List<AttendanceEntity> records,
    required int month,
    required int year,
  }) async {
    final buffer = StringBuffer();
    buffer.writeln('Date,Entry Time,Exit Time,Total Hours,Status,Notes');

    for (final record in records) {
      buffer.writeln(
        '${record.date},'
        '${record.entryTime ?? ""},'
        '${record.exitTime ?? ""},'
        '${record.totalHours?.toStringAsFixed(1) ?? ""},'
        '${record.status},'
        '${record.notes ?? ""}',
      );
    }

    final dir = await getApplicationDocumentsDirectory();
    final monthStr = month.toString().padLeft(2, '0');
    final file = File(
      '${dir.path}/attendance_${year}_$monthStr.csv',
    );
    await file.writeAsString(buffer.toString());
    return file;
  }

  static Future<void> shareAttendance({
    required List<AttendanceEntity> records,
    required int month,
    required int year,
  }) async {
    final file = await exportAttendance(
      records: records,
      month: month,
      year: year,
    );
    await Share.shareXFiles(
      [XFile(file.path)],
      text: 'Attendance Report - $month/$year',
    );
  }
}
