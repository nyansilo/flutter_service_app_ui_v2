import '../../../address/data/models/address_model.dart';
import '../../../payment/domain/entities/payment_method_type.dart';
import '../../domain/entities/checkout_entity.dart';
import '../../domain/entities/checkout_status.dart';

class CheckoutModel extends CheckoutEntity {
  const CheckoutModel({
    required super.id,
    required super.bookingId,
    super.selectedAddress,
    required super.selectedPaymentMethod,
    required super.subtotal,
    required super.serviceFee,
    required super.discount,
    required super.totalAmount,
    required super.status,
  });

  /// Decodes highly nested calculation maps from your API responses safely
  factory CheckoutModel.fromJson(Map<String, dynamic> json) {
    return CheckoutModel(
      id: json['id']?.toString() ?? '',
      bookingId: json['booking_id']?.toString() ?? '',
      // Recursively parses the AddressModel if the server sends back full address details
      selectedAddress: json['address'] != null
          ? AddressModel.fromJson(json['address'] as Map<String, dynamic>)
          : null,
      selectedPaymentMethod: PaymentMethodType.fromString(
        json['payment_method'] ?? 'cash',
      ),
      // Type Protection: Converts numerical JSON elements safely into strict doubles
      subtotal: (json['subtotal'] as num?)?.toDouble() ?? 0.0,
      serviceFee: (json['service_fee'] as num?)?.toDouble() ?? 0.0,
      discount: (json['discount'] as num?)?.toDouble() ?? 0.0,
      totalAmount: (json['total_amount'] as num?)?.toDouble() ?? 0.0,
      status: CheckoutStatus.fromString(json['status'] ?? 'draft'),
    );
  }

  /// Encodes parameters into a standardized Map format ready for backend database execution
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'booking_id': bookingId,
      'address_id': selectedAddress
          ?.id, // Typically backends prefer the ID reference on write
      'payment_method': selectedPaymentMethod.toBackendString,
      'subtotal': subtotal,
      'service_fee': serviceFee,
      'discount': discount,
      'total_amount': totalAmount,
      'status': status.name,
    };
  }

  /// Essential for BLoC state manipulation when users toggle addresses or payment methods locally
  CheckoutModel copyWith({
    AddressModel? selectedAddress,
    PaymentMethodType? selectedPaymentMethod,
    double? subtotal,
    double? serviceFee,
    double? discount,
    double? totalAmount,
    CheckoutStatus? status,
  }) {
    return CheckoutModel(
      id: id,
      bookingId: bookingId,
      selectedAddress: selectedAddress ?? this.selectedAddress,
      selectedPaymentMethod:
          selectedPaymentMethod ?? this.selectedPaymentMethod,
      subtotal: subtotal ?? this.subtotal,
      serviceFee: serviceFee ?? this.serviceFee,
      discount: discount ?? this.discount,
      totalAmount: totalAmount ?? this.totalAmount,
      status: status ?? this.status,
    );
  }
}
