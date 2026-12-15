import 'package:intl/intl.dart';

abstract final class AppFormatUtils {
  AppFormatUtils._();

  // Number formatting

  static String number(num? value, {int decimalDigits = 0}) {
    if (value == null) return '';

    return NumberFormat.decimalPattern().format(value);
  }

  static String decimal(num? value, {int decimalDigits = 2}) {
    if (value == null) return '';

    return NumberFormat('#,##0.${'0' * decimalDigits}').format(value);
  }

  // Currency formatting

  static String currency(
    num? value, {
    String symbol = 'Rs.',
    int decimalDigits = 2,
  }) {
    if (value == null) return '';

    final formatter = NumberFormat.currency(
      symbol: '$symbol ',
      decimalDigits: decimalDigits,
    );

    return formatter.format(value);
  }

  // Percentage formatting

  static String percentage(num? value, {int decimalDigits = 1}) {
    if (value == null) return '';

    return '${value.toStringAsFixed(decimalDigits)}%';
  }

  // Text formatting

  static String capitalize(String? value) {
    if (value == null || value.trim().isEmpty) {
      return '';
    }

    final text = value.trim();

    return '${text[0].toUpperCase()}${text.substring(1)}';
  }

  static String titleCase(String? value) {
    if (value == null || value.trim().isEmpty) {
      return '';
    }

    return value.trim().split(RegExp(r'\s+')).map(capitalize).join(' ');
  }

  static String removeExtraSpaces(String? value) {
    if (value == null) return '';

    return value.trim().replaceAll(RegExp(r'\s+'), ' ');
  }

  static String truncate(
    String? value, {
    int maxLength = 30,
    String suffix = '...',
  }) {
    if (value == null) return '';

    if (value.length <= maxLength) return value;

    if (maxLength <= suffix.length) {
      return suffix.substring(0, maxLength);
    }

    return '${value.substring(0, maxLength - suffix.length)}$suffix';
  }

  // File size formatting

  static String fileSize(int? bytes) {
    if (bytes == null || bytes < 0) return '';

    if (bytes < 1024) return '$bytes B';

    if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(2)} KB';
    }

    if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(2)} MB';
    }

    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
  }
}
