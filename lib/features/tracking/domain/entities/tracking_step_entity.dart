import 'package:equatable/equatable.dart';
import 'tracking_step_status.dart';

class TrackingStepEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final TrackingStepStatus status;
  final DateTime? completedAt; // Nullable if the step hasn't been completed yet

  const TrackingStepEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    this.completedAt,
  });

  /// UI Helper flag to check if this milestone needs highlighting
  bool get isCurrentStep => status == TrackingStepStatus.active;

  @override
  List<Object?> get props => [id, title, description, status, completedAt];
}
