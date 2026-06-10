import '../../domain/entities/review_entity.dart';
import '../../domain/entities/review_target_type.dart';

class ReviewModel extends ReviewEntity {
  const ReviewModel({
    required super.id,
    required super.bookingId,
    required super.reviewerName,
    super.reviewerAvatarUrl,
    required super.rating,
    required super.comment,
    required super.targetType,
    required super.createdAt,
  });

  /// Maps incoming database records securely into clean architecture entities
  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      id: json['id']?.toString() ?? '',
      bookingId: json['booking_id']?.toString() ?? '',
      // Grabs reviewer info out of nested user relationship structures if applicable
      reviewerName:
          json['reviewer_name'] ?? json['user']?['name'] ?? 'Anonymous',
      reviewerAvatarUrl:
          json['reviewer_avatar_url'] ?? json['user']?['avatar_url'],
      // Type Protection: Securely forces numbers like 4 or 5 into 4.0 or 5.0
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      comment: json['comment'] ?? '',
      targetType: ReviewTargetType.fromString(json['target_type'] ?? 'service'),
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : DateTime.now(),
    );
  }

  /// Packages fields into raw payloads ready to be sent to your Laravel store methods
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'booking_id': bookingId,
      'rating': rating,
      'comment': comment,
      'target_type': targetType.name,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
