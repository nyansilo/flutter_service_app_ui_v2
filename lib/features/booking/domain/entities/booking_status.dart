enum BookingStatus {
  pending,
  ongoing,
  completed,
  cancelled;

  /// Safely maps raw string parameters from your Laravel API into a strict type safety context
  static BookingStatus fromString(String value) {
    return BookingStatus.values.firstWhere(
      (element) => element.name == value.toLowerCase(),
      orElse: () => BookingStatus.pending,
    );
  }
}
