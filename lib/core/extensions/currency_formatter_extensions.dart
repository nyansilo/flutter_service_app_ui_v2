import 'package:intl/intl.dart';

extension CurrencyExtensions on num? {
  /// Converts a nullable number to a clean Tanzanian Shilling format.
  /// Handles null values safely by returning a fallback structure.
  ///
  /// Examples:
  /// * `150000.toTzs()` -> "TZS 150,000"
  /// * `150000.toTzs(symbol: "TSh")` -> "TSh 150,000"
  /// * `null.toTzs()` -> "TZS 0"
  String toTzs({String symbol = 'TZS ', bool includeSymbol = true}) {
    if (this == null) {
      return includeSymbol ? '${symbol.trim()} 0' : '0';
    }

    final formatter = NumberFormat.currency(
      locale: 'en_TZ',
      symbol: includeSymbol ? '$symbol ' : '',
      decimalDigits:
          0, // TZS typically doesn't display minor cents in standard UI blocks
    );

    // Clean up any double spaces created by the symbol injection
    return formatter.format(this).replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  /// Converts a number to standard financial decimal format: "2,500.00"
  String toFinancialDisplay() {
    if (this == null) return '0.00';
    return NumberFormat('#,##0.00', 'en_US').format(this);
  }
}

extension StringCurrencyExtensions on String? {
  /// Safely parses a nullable string number and converts it to TZS currency format.
  String toTzs({String symbol = 'TZS ', bool includeSymbol = true}) {
    if (this == null || this!.isEmpty) {
      return includeSymbol ? '${symbol.trim()} 0' : '0';
    }
    final parsedNum = num.tryParse(this!);
    return parsedNum.toTzs(symbol: symbol, includeSymbol: includeSymbol);
  }
}
