import '../../domain/entities/reward_entity.dart';
import '../../domain/entities/reward_status.dart';
import '../../domain/entities/reward_type.dart';

class RewardModel extends RewardEntity {
  const RewardModel({
    required super.id,
    required super.title,
    required super.description,
    required super.pointsRequired,
    required super.valueValue,
    super.promoCode,
    required super.type,
    required super.status,
    required super.expiryDate,
  });

  /// Maps incoming database values safely, shielding against typical num-to-double parsing issues
  factory RewardModel.fromJson(Map<String, dynamic> json) {
    return RewardModel(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      pointsRequired: (json['points_required'] as num?)?.toInt() ?? 0,
      valueValue: (json['value'] as num?)?.toDouble() ?? 0.0,
      promoCode: json['promo_code'],
      type: RewardType.fromString(json['type'] ?? 'voucher'),
      status: RewardStatus.fromString(json['status'] ?? 'available'),
      expiryDate: json['expiry_date'] != null
          ? DateTime.parse(json['expiry_date'])
          : DateTime.now().add(const Duration(days: 30)),
    );
  }

  /// Transforms internal configurations into structural payload vectors for API submissions
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'points_required': pointsRequired,
      'value': valueValue,
      'promo_code': promoCode,
      'type': type.name,
      'status': status.name,
      'expiry_date': expiryDate.toIso8601String(),
    };
  }

  /// Simplifies local list mutations inside BLoCs when a redemption event occurs successfully
  RewardModel copyWith({RewardStatus? status, String? promoCode}) {
    return RewardModel(
      id: id,
      title: title,
      description: description,
      pointsRequired: pointsRequired,
      valueValue: valueValue,
      promoCode: promoCode ?? this.promoCode,
      type: type,
      status: status ?? this.status,
      expiryDate: expiryDate,
    );
  }
}
