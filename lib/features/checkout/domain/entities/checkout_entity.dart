import 'package:equatable/equatable.dart';
import '../../../address/domain/entities/address_entity.dart';
import '../../../payment/domain/entities/payment_method_type.dart';
import 'checkout_status.dart';

class CheckoutEntity extends Equatable {
  final String id;
  final String bookingId;
  final AddressEntity?
  selectedAddress; // Nullable if user hasn't selected an address yet
  final PaymentMethodType selectedPaymentMethod;
  final double subtotal;
  final double serviceFee;
  final double discount;
  final double totalAmount;
  final CheckoutStatus status;

  const CheckoutEntity({
    required this.id,
    required this.bookingId,
    this.selectedAddress,
    required this.selectedPaymentMethod,
    required this.subtotal,
    required this.serviceFee,
    required this.discount,
    required this.totalAmount,
    required this.status,
  });

  /// Business Logic: Ensures checkout has everything required before hitting 'Submit'
  bool get isValidForSubmission =>
      selectedAddress != null && bookingId.isNotEmpty && totalAmount > 0;

  @override
  List<Object?> get props => [
    id,
    bookingId,
    selectedAddress,
    selectedPaymentMethod,
    subtotal,
    serviceFee,
    discount,
    totalAmount,
    status,
  ];
}
