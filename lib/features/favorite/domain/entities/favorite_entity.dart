import 'package:equatable/equatable.dart';
import 'favorite_type.dart';

class FavoriteEntity extends Equatable {
  final String id; // The unique ID of the favorite record itself
  final String targetId; // The underlying Laravel ID of the Service or Provider
  final String title; // Name of service or provider displayed on the card
  final String? imageUrl; // Thumbnail image
  final double rating; // Average rating for display preview
  final double?
  price; // Price snippet (nullable since providers might not have flat rates)
  final FavoriteType type;
  final DateTime createdAt;

  const FavoriteEntity({
    required this.id,
    required this.targetId,
    required this.title,
    this.imageUrl,
    required this.rating,
    this.price,
    required this.type,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    targetId,
    title,
    imageUrl,
    rating,
    price,
    type,
    createdAt,
  ];
}
