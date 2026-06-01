import 'package:intl/intl.dart';

/// Reusable utility helper to format numbers as currency.
class CurrencyHelper {
  CurrencyHelper._();

  /// Format value as Indian Rupees (INR).
  static String formatINR(double amount, {bool decimal = true}) {
    final format = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '₹',
      decimalDigits: decimal ? 2 : 0,
    );
    return format.format(amount);
  }

  /// Format value as US Dollars (USD).
  static String formatUSD(double amount, {bool decimal = true}) {
    final format = NumberFormat.currency(
      locale: 'en_US',
      symbol: '\$',
      decimalDigits: decimal ? 2 : 0,
    );
    return format.format(amount);
  }

  /// Format value with custom locale and symbol.
  static String formatCustom(
    double amount, {
    required String symbol,
    required String locale,
    int decimalDigits = 2,
  }) {
    final format = NumberFormat.currency(
      locale: locale,
      symbol: symbol,
      decimalDigits: decimalDigits,
    );
    return format.format(amount);
  }
}
