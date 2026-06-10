import 'package:intl/intl.dart';

extension DateFormatterX on DateTime {
  /// Converts DateTime to a clean readable format: "04 Jun 2026"
  String toStandardDate() {
    return DateFormat('dd MMM yyyy').format(this);
  }

  /// Converts DateTime to a detailed timestamp layout: "04 Jun 2026, 11:30 AM"
  String toDateTimeString() {
    return DateFormat('dd MMM yyyy, hh:mm a').format(this);
  }

  /// Converts DateTime to a digital transaction time format: "11:30:45 AM"
  String toTimeOnly() {
    return DateFormat('hh:mm:ss a').format(this);
  }
}
