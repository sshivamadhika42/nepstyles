
import 'package:intl/intl.dart';
import 'package:nepali_utils/nepali_utils.dart';

class BirthDateHelper {
  BirthDateHelper._();

  /// Converts a Gregorian DateTime to yyyy-MM-dd.
  static String formatAdDate(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(date);
  }

  /// Converts a BS date (yyyy-MM-dd) to Gregorian yyyy-MM-dd.
  static String bsToAd(String bsDate) {
    final parts = bsDate.split('-');

    if (parts.length != 3) {
      throw FormatException('Invalid BS date: $bsDate');
    }

    final year = int.parse(parts[0]);
    final month = int.parse(parts[1]);
    final day = int.parse(parts[2]);

    final nepaliDate = NepaliDateTime(year, month, day);
    final adDate = nepaliDate.toDateTime();

    return DateFormat('yyyy-MM-dd').format(adDate);
  }
}
