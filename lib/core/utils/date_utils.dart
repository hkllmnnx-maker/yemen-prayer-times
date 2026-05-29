import 'package:intl/intl.dart';

/// Small helper utilities for formatting dates and times.
class AppDateUtils {
  AppDateUtils._();

  /// Formats a [DateTime] into a 12-hour clock string, e.g. "5:23 AM".
  static String formatTime(DateTime time) {
    return DateFormat('h:mm a').format(time);
  }

  /// Formats a [DateTime] into a readable date, e.g. "Mon, 12 May 2025".
  static String formatDate(DateTime date) {
    return DateFormat('EEE, d MMM yyyy').format(date);
  }
}
