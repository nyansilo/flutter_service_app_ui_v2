import '../../domain/entities/provider_location_entity.dart';

class ProviderLocationModel extends ProviderLocationEntity {
  const ProviderLocationModel({
    required super.latitude,
    required super.longitude,
    required super.bearing,
    required super.updatedAt,
  });

  /// Parses coordinate streams pushed via WebSockets/Pusher from your Laravel backend
  factory ProviderLocationModel.fromJson(Map<String, dynamic> json) {
    return ProviderLocationModel(
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
      bearing: (json['bearing'] as num?)?.toDouble() ?? 0.0,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'latitude': latitude,
      'longitude': longitude,
      'bearing': bearing,
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}
