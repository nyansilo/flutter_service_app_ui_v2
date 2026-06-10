import '../../domain/entities/favorite_entity.dart';
import '../../domain/entities/favorite_type.dart';

class FavoriteModel extends FavoriteEntity {
  const FavoriteModel({
    required super.id,
    required super.targetId,
    required super.title,
    super.imageUrl,
    required super.rating,
    super.price,
    required super.type,
    required super.createdAt,
  });

  /// Maps incoming data payloads cleanly, resolving polymorphic relations automatically
  factory FavoriteModel.fromJson(Map<String, dynamic> json) {
    // Dynamic matching depending on how your Laravel api packs polymorphic relations
    final typeStr = json['type'] ?? json['favoritable_type'] ?? 'service';
    final FavoriteType resolvedType = FavoriteType.fromString(typeStr);

    // Extracts structural values from nested 'service' or 'provider' morph objects if present
    final Map<String, dynamic> targetData = json['favoritable'] ?? json;

    return FavoriteModel(
      id: json['id']?.toString() ?? '',
      targetId: (targetData['id'] ?? json['target_id'])?.toString() ?? '',
      title: targetData['title'] ?? targetData['name'] ?? '',
      imageUrl: targetData['image_url'] ?? targetData['avatar_url'],
      // Type Protection: Shields fields against sudden whole number integer interpretations
      rating: (targetData['rating'] as num?)?.toDouble() ?? 0.0,
      price: (targetData['price'] as num?)?.toDouble(),
      type: resolvedType,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : DateTime.now(),
    );
  }

  /// Formats fields back into basic parameter sets ready for structural API requests
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'target_id': targetId,
      'title': title,
      'image_url': imageUrl,
      'rating': rating,
      'price': price,
      'type': type.name,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
