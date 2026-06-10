import '../../domain/entities/tracking_step_entity.dart';
import '../../domain/entities/tracking_step_status.dart';

class TrackingStepModel extends TrackingStepEntity {
  const TrackingStepModel({
    required super.id,
    required super.title,
    required super.description,
    required super.status,
    super.completedAt,
  });

  factory TrackingStepModel.fromJson(Map<String, dynamic> json) {
    return TrackingStepModel(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      status: TrackingStepStatus.fromString(json['status'] ?? 'pending'),
      completedAt: json['completed_at'] != null
          ? DateTime.parse(json['completed_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'status': status.name,
      'completed_at': completedAt?.toIso8601String(),
    };
  }
}
