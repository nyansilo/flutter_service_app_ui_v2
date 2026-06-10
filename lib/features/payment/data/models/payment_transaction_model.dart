import '../../domain/entities/payment_method_type.dart';
import '../../domain/entities/payment_status.dart';
import '../../domain/entities/payment_transaction_entity.dart';

class PaymentTransactionModel extends PaymentTransactionEntity {
  const PaymentTransactionModel({
    required super.id,
    required super.bookingId,
    required super.amount,
    required super.currency,
    required super.status,
    required super.methodType,
    required super.reference,
    required super.createdAt,
  });

  /// Maps incoming gateway/Laravel JSON structural responses into safe Dart types
  factory PaymentTransactionModel.fromJson(Map<String, dynamic> json) {
    return PaymentTransactionModel(
      id: json['id']?.toString() ?? '',
      bookingId: json['booking_id']?.toString() ?? '',
      // Guards against double-to-int parsing exceptions securely
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      currency: json['currency'] ?? 'TZS',
      status: PaymentStatus.fromString(json['status'] ?? 'pending'),
      methodType: PaymentMethodType.fromString(
        json['payment_method'] ?? 'cash',
      ),
      reference: json['transaction_reference'] ?? '',
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : DateTime.now(),
    );
  }

  /// Formats model configuration vectors out into standard Map streams for payload dispatches
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'booking_id': bookingId,
      'amount': amount,
      'currency': currency,
      'status': status.name,
      'payment_method': methodType.toBackendString,
      'transaction_reference': reference,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
