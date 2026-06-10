enum SearchResultType {
  service,
  provider,
  category;

  static SearchResultType fromString(String value) {
    switch (value.toLowerCase()) {
      case 'provider':
      case 'handyman':
      case 'vendor':
        return SearchResultType.provider;
      case 'category':
      case 'group':
        return SearchResultType.category;
      case 'service':
      default:
        return SearchResultType.service;
    }
  }
}
