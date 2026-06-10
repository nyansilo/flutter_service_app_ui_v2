import 'package:flutter/material.dart';
import '../../../domain/entities/booking_status.dart';

/// UI configuration mapping values attached strictly to the presentation layout layer
extension BookingStatusUiExtension on BookingStatus {
  /// Returns target localized contextual string titles
  String get displayLabel {
    switch (this) {
      case BookingStatus.pending:
        return 'Pending Confirmation';
      case BookingStatus.ongoing:
        return 'In Progress';
      case BookingStatus.completed:
        return 'Completed';
      case BookingStatus.cancelled:
        return 'Cancelled';
    }
  }

  /// Returns the corresponding thematic status layout colors matching your app tokens
  Color getStatusColor(BuildContext context) {
    switch (this) {
      case BookingStatus.pending:
        return Colors.orangeAccent;
      case BookingStatus.ongoing:
        return Colors.blueAccent;
      case BookingStatus.completed:
        return Colors.green;
      case BookingStatus.cancelled:
        return Colors.redAccent;
    }
  }
}
