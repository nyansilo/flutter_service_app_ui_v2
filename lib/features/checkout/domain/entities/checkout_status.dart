enum CheckoutStatus {
  draft,
  processing,
  completed,
  failed;

  static CheckoutStatus fromString(String value) {
    return CheckoutStatus.values.firstWhere(
      (element) => element.name == value.toLowerCase(),
      orElse: () => CheckoutStatus.draft,
    );
  }
}
