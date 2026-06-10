enum ReviewTargetType {
  service,
  provider;

  static ReviewTargetType fromString(String value) {
    switch (value.toLowerCase()) {
      case 'provider':
      case 'handyman':
        return ReviewTargetType.provider;
      case 'service':
      default:
        return ReviewTargetType.service;
    }
  }
}
