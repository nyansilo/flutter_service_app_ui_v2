import 'package:equatable/equatable.dart';
import 'reward_status.dart';
import 'reward_type.dart';

class RewardEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final int pointsRequired; // The amount of loyalty points needed to unlock
  final double
  valueValue; // The monetary value, e.g., 5000.0 TZS or 15.0% discount
  final String? promoCode; // Nullable until the reward is explicitly claimed
  final RewardType type;
  final RewardStatus status;
  final DateTime expiryDate;

  const RewardEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.pointsRequired,
    required this.valueValue,
    this.promoCode,
    required this.type,
    required this.status,
    required this.expiryDate,
  });

  /// Business Logic: Evaluates whether a user has accumulated enough points to claim this tier
  bool canUserAfford(int userCurrentPoints) =>
      userCurrentPoints >= pointsRequired;

  /// Business Logic: Checks if the reward can still be legally processed
  bool get isValid =>
      status == RewardStatus.available && DateTime.now().isBefore(expiryDate);

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    pointsRequired,
    valueValue,
    promoCode,
    type,
    status,
    expiryDate,
  ];
}
