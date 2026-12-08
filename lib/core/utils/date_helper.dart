import 'package:intl/intl.dart';

class DateHelper {
  DateHelper._();

  static final DateFormat _displayFormat = DateFormat('MMM dd, yyyy');
  static final DateFormat _shortFormat = DateFormat('MM/dd/yyyy');

  static String formatDisplay(DateTime date) {
    return _displayFormat.format(date);
  }

  static String formatShort(DateTime date) {
    return _shortFormat.format(date);
  }

  static DateTime addMonths(DateTime date, int months) {
    final int targetYear = date.year + ((date.month + months - 1) ~/ 12);
    final int targetMonth = ((date.month + months - 1) % 12) + 1;
    final int lastDayOfTargetMonth = DateTime(
      targetYear,
      targetMonth + 1,
      0,
    ).day;
    final int targetDay = date.day > lastDayOfTargetMonth
        ? lastDayOfTargetMonth
        : date.day;

    return DateTime(targetYear, targetMonth, targetDay, date.hour, date.minute);
  }

  static int daysUntil(DateTime targetDate) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final target = DateTime(targetDate.year, targetDate.month, targetDate.day);
    return target.difference(today).inDays;
  }
}
