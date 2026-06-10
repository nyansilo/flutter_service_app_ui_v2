import '../../domain/entities/booking_entity.dart';
import '../../domain/entities/booking_status.dart';

class BookingModel extends BookingEntity {
  const BookingModel({
    required super.id,
    required super.providerId,
    required super.providerName,
    required super.serviceName,
    required super.scheduledAt,
    required super.totalPrice,
    required super.status,
  });

  /// Decodes Incoming JSON map configurations from the Laravel API endpoint architecture
  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['id']?.toString() ?? '',
      providerId: json['provider_id']?.toString() ?? '',
      providerName: json['provider_name'] ?? 'Unknown Provider',
      serviceName: json['service_name'] ?? 'Service Assignment',
      scheduledAt: json['scheduled_at'] != null
          ? DateTime.parse(json['scheduled_at'])
          : DateTime.now(),
      // Safely parsing numeric variants to avoid standard double matching errors
      totalPrice: (json['total_price'] as num?)?.toDouble() ?? 0.0,
      status: BookingStatus.fromString(json['status'] ?? 'pending'),
    );
  }

  /// Encodes entity configurations to a JSON format payload for outgoing update requests
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'provider_id': providerId,
      'provider_name': providerName,
      'service_name': serviceName,
      'scheduled_at': scheduledAt.toIso8601String(),
      'total_price': totalPrice,
      'status': status
          .name, // Pass the exact clean string parameter back ('pending', etc.)
    };
  }
}
