

import 'package:material_ui/material_ui.dart';

class TimePickerHelper {
  TimePickerHelper._();

  /// Opens time picker with 12-hour AM/PM format.
  static Future<TimeOfDay?> selectTime(
    BuildContext context, {
    TimeOfDay? initialTime,
  }) async {
    return showTimePicker(
      context: context,
      initialTime: initialTime ?? TimeOfDay.now(),
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
          child: child!,
        );
      },
    );
  }

  /// Converts TimeOfDay to API HH:mm format.
  static String formatTimeForApi(TimeOfDay time) {
    return '${time.hour.toString().padLeft(2, '0')}:'
        '${time.minute.toString().padLeft(2, '0')}';
  }

  /// Converts 12-hour or 24-hour time to API HH:mm format.
  static String? convertToApiFormat(String? time) {
    if (time == null || time.trim().isEmpty) {
      return null;
    }

    final value = time.trim();

    // Already in 24-hour format: 20:14
    final match24 = RegExp(r'^(\d{1,2}):(\d{2})$').firstMatch(value);

    if (match24 != null) {
      final hour = int.parse(match24.group(1)!);
      final minute = int.parse(match24.group(2)!);

      if (hour < 0 || hour > 23 || minute < 0 || minute > 59) {
        return null;
      }

      return '${hour.toString().padLeft(2, '0')}:'
          '${minute.toString().padLeft(2, '0')}';
    }

    // 12-hour format: 8:14 PM
    final match12 = RegExp(
      r'^(\d{1,2}):(\d{2})\s*(AM|PM)$',
      caseSensitive: false,
    ).firstMatch(value);

    if (match12 == null) return null;

    final hour = int.parse(match12.group(1)!);
    final minute = int.parse(match12.group(2)!);
    final period = match12.group(3)!.toUpperCase();

    if (hour < 1 || hour > 12 || minute < 0 || minute > 59) {
      return null;
    }

    final hour24 = (hour % 12) + (period == 'PM' ? 12 : 0);

    return '${hour24.toString().padLeft(2, '0')}:'
        '${minute.toString().padLeft(2, '0')}';
  }
}
