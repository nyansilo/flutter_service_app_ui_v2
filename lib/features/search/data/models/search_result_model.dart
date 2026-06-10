import '../../domain/entities/search_result_entity.dart';
import '../../domain/entities/search_result_type.dart';

class SearchResultModel extends SearchResultEntity {
  const SearchResultModel({
    required super.id,
    required super.title,
    required super.description,
    super.imageUrl,
    required super.type,
    super.rating,
    super.metadata,
  });

  /// Translates multi-layered json payloads reliably into flat entity layers
  factory SearchResultModel.fromJson(Map<String, dynamic> json) {
    return SearchResultModel(
      id: json['id']?.toString() ?? '',
      // Handles fallback mapping names gracefully depending on polymorphic source layouts
      title: json['title'] ?? json['name'] ?? '',
      description: json['description'] ?? json['bio'] ?? '',
      imageUrl: json['image_url'] ?? json['avatar_url'],
      type: SearchResultType.fromString(
        json['type'] ?? json['searchable_type'] ?? 'service',
      ),
      // Type Protection: Guards double interpretations cleanly
      rating: (json['rating'] as num?)?.toDouble(),
      metadata: json['metadata'] is Map<String, dynamic>
          ? json['metadata'] as Map<String, dynamic>
          : null,
    );
  }

  /// Transforms structural instances into simple request map bodies
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'image_url': imageUrl,
      'type': type.name,
      'rating': rating,
      'metadata': metadata,
    };
  }
}
