enum PaymentMethodType {
  cash,
  card,
  mobileMoney;

  /// VASTLY BETTER: Safely normalizes both generic terms and local East African operators
  static PaymentMethodType fromString(String value) {
    switch (value.toLowerCase().replaceAll(' ', '')) {
      case 'cash':
        return PaymentMethodType.cash;
      case 'card':
      case 'credit_card':
      case 'stripe':
      case 'mastercard':
      case 'visa':
        return PaymentMethodType.card;
      case 'mobile_money':
      case 'momo':
      case 'mpesa':
      case 'tigopesa':
      case 'airtelmoney':
      case 'halopesa':
        return PaymentMethodType.mobileMoney;
      default:
        return PaymentMethodType.cash;
    }
  }

  /// MANDATORY: Translates the enum back into the exact snake_case string Laravel expects
  String get toBackendString {
    switch (this) {
      case PaymentMethodType.cash:
        return 'cash';
      case PaymentMethodType.card:
        return 'card';
      case PaymentMethodType.mobileMoney:
        return 'mobile_money';
    }
  }
}
