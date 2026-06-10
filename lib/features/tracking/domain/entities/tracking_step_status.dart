enum TrackingStepStatus {
  completed, // Milestone passed successfully
  active, // Milestone currently in progress
  pending; // Future upcoming milestone

  static TrackingStepStatus fromString(String value) {
    return TrackingStepStatus.values.firstWhere(
      (element) => element.name == value.toLowerCase(),
      orElse: () => TrackingStepStatus.pending,
    );
  }
}
