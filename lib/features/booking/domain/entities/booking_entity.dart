import 'package:equatable/equatable.dart';
import 'booking_status.dart';

class BookingEntity extends Equatable {
  final String id;
  final String providerId;
  final String providerName;
  final String serviceName;
  final DateTime scheduledAt;
  final double totalPrice;
  final BookingStatus status;

  const BookingEntity({
    required this.id,
    required this.providerId,
    required this.providerName,
    required this.serviceName,
    required this.scheduledAt,
    required this.totalPrice,
    required this.status,
  });

  /// ROBUST CHECK: Business rule defining when a customer can abort an assignment
  bool get isCancellable => status == BookingStatus.pending;

  /// UI Helper check to see if work execution is underway
  bool get isCurrentlyActive => status == BookingStatus.ongoing;

  @override
  List<Object?> get props => [
    id,
    providerId,
    providerName,
    serviceName,
    scheduledAt,
    totalPrice,
    status,
  ];
}
