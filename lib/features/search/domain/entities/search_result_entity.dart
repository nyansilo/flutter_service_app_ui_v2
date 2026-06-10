import 'package:equatable/equatable.dart';
import 'search_result_type.dart';

class SearchResultEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final String? imageUrl;
  final SearchResultType type;
  final double? rating; // Optional: specific to services and providers
  /// Flexible meta-payload map for routing context identifiers (e.g., {'slug': 'plumbing-care'})
  final Map<String, dynamic>? metadata;

  const SearchResultEntity({
    required this.id,
    required this.title,
    required this.description,
    this.imageUrl,
    required this.type,
    this.rating,
    this.metadata,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    imageUrl,
    type,
    rating,
    metadata,
  ];
}
