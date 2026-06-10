import '../../domain/entities/payment_method_type.dart';

extension PaymentMethodTypeUiExtension on PaymentMethodType {
  String get displayName {
    switch (this) {
      case PaymentMethodType.cash:
        return 'Pay with Cash';
      case PaymentMethodType.card:
        return 'Credit/Debit Card';
      case PaymentMethodType.mobileMoney:
        return 'Mobile Money (M-Pesa / Tigo Pesa / Airtel)';
    }
  }
}
