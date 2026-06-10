import 'package:equatable/equatable.dart';
import 'payment_method_type.dart';
import 'payment_status.dart';

class PaymentTransactionEntity extends Equatable {
  final String id;
  final String bookingId;
  final double amount;
  final String currency; // e.g., "TZS", "USD"
  final PaymentStatus status;
  final PaymentMethodType methodType;
  final String
  reference; // The external gateway receipt code (e.g., Stripe ID, TransID)
  final DateTime createdAt;

  const PaymentTransactionEntity({
    required this.id,
    required this.bookingId,
    required this.amount,
    required this.currency,
    required this.status,
    required this.methodType,
    required this.reference,
    required this.createdAt,
  });

  /// Business logic helper to verify clear settlement
  bool get isSuccessfullyPaid => status == PaymentStatus.completed;

  /// Business logic helper to verify if processing can be safely re-attempted
  bool get requiresReattempt => status == PaymentStatus.failed;

  @override
  List<Object?> get props => [
    id,
    bookingId,
    amount,
    currency,
    status,
    methodType,
    reference,
    createdAt,
  ];
}
