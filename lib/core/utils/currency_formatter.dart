import 'package:intl/intl.dart';
import 'package:garage_log/core/constants/app_constants.dart';

class CurrencyFormatter {
  CurrencyFormatter._();

  static String format(
    double amount, {
    String symbol = AppConstants.defaultCurrencySymbol,
  }) {
    final formatter = NumberFormat.currency(
      locale: 'en_US',
      symbol: symbol,
      decimalDigits: amount % 1 == 0 ? 0 : 2,
    );
    return formatter.format(amount);
  }

  static String formatDistance(
    int distance, {
    String unit = AppConstants.defaultDistanceUnit,
  }) {
    final formatter = NumberFormat('#,###', 'en_US');
    return '${formatter.format(distance)} $unit';
  }
}
