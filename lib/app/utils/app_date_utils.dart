abstract final class AppDateUtils {
  AppDateUtils._();

  static DateTime now() => DateTime.now();

  static DateTime today() {
    final date = now();
    return DateTime(date.year, date.month, date.day);
  }

  static DateTime? parse(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    return DateTime.tryParse(value);
  }

  static String format(DateTime? date, {String separator = '-'}) {
    if (date == null) return '';

    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');

    return '$day$separator$month$separator${date.year}';
  }

  static String formatDateTime(DateTime? date) {
    if (date == null) return '';

    return '${format(date)} ${formatTime(date)}';
  }

  static String formatTime(DateTime? date) {
    if (date == null) return '';

    final hour = date.hour.toString().padLeft(2, '0');
    final minute = date.minute.toString().padLeft(2, '0');

    return '$hour:$minute';
  }

  static String formatMonthYear(DateTime? date) {
    if (date == null) return '';

    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    return '${months[date.month - 1]} ${date.year}';
  }

  static int calculateAge(DateTime birthDate) {
    final currentDate = today();
    var age = currentDate.year - birthDate.year;

    final birthdayNotReached =
        currentDate.month < birthDate.month ||
        (currentDate.month == birthDate.month &&
            currentDate.day < birthDate.day);

    if (birthdayNotReached) age--;

    return age;
  }

  static bool isToday(DateTime date) {
    return date.year == today().year &&
        date.month == today().month &&
        date.day == today().day;
  }

  static bool isPast(DateTime date) => date.isBefore(now());

  static bool isFuture(DateTime date) => date.isAfter(now());

  static int daysBetween(DateTime start, DateTime end) {
    final first = DateTime(start.year, start.month, start.day);
    final second = DateTime(end.year, end.month, end.day);

    return second.difference(first).inDays;
  }

  static DateTime startOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  static DateTime endOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day, 23, 59, 59, 999);
  }
}
