class FilterServicesParams {
  final String? searchKeyword;
  final String? categoryId;
  final double? maxPrice;
  final double? minimumRating;
  final int page; // For lazy loading / infinite scroll pagination

  const FilterServicesParams({
    this.searchKeyword,
    this.categoryId,
    this.maxPrice,
    this.minimumRating,
    this.page = 1,
  });
}
