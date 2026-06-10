enum PaymentStatus {
  pending,
  completed,
  failed,
  refunded;

  static PaymentStatus fromString(String value) {
    return PaymentStatus.values.firstWhere(
      (element) => element.name == value.toLowerCase(),
      orElse: () => PaymentStatus.pending,
    );
  }
}
