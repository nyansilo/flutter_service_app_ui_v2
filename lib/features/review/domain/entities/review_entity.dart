import 'package:equatable/equatable.dart';
import 'review_target_type.dart';

class ReviewEntity extends Equatable {
  final String id;
  final String bookingId;
  final String reviewerName;
  final String?
  reviewerAvatarUrl; // Nullable in case the user has no profile photo
  final double rating; // e.g., 4.5
  final String comment;
  final ReviewTargetType targetType;
  final DateTime createdAt;

  const ReviewEntity({
    required this.id,
    required this.bookingId,
    required this.reviewerName,
    this.reviewerAvatarUrl,
    required this.rating,
    required this.comment,
    required this.targetType,
    required this.createdAt,
  });

  /// Business Logic: Checks if the review contains meaningful text content
  bool get hasComment => comment.trim().isNotEmpty;

  /// Business Logic: Identifies a highly positive structural response
  bool get isExcellent => rating >= 4.5;

  @override
  List<Object?> get props => [
    id,
    bookingId,
    reviewerName,
    reviewerAvatarUrl,
    rating,
    comment,
    targetType,
    createdAt,
  ];
}
