enum FavoriteType {
  service,
  provider;

  static FavoriteType fromString(String value) {
    switch (value.toLowerCase()) {
      case 'provider':
      case 'vendor':
        return FavoriteType.provider;
      case 'service':
      default:
        return FavoriteType.service;
    }
  }
}
