import '../../domain/entities/address_entity.dart';

class AddressModel extends AddressEntity {
  const AddressModel({
    required super.id,
    required super.title,
    required super.streetAddress,
    required super.apartmentRoom,
    required super.city,
    required super.latitude,
    required super.longitude,
    required super.isDefault,
  });

  /// Decodes incoming backend JSON payloads into data layer models safely
  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? 'Saved Location',
      streetAddress: json['street_address'] ?? '',
      apartmentRoom: json['apartment_room'] ?? '',
      city: json['city'] ?? '',
      // Strictly casting geospatial values to doubles to mitigate standard JSON type mismatches
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
      isDefault: json['is_default'] == true || json['is_default'] == 1,
    );
  }

  /// Encodes parameters to a standard JSON map formatting string payload for API requests
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'street_address': streetAddress,
      'apartment_room': apartmentRoom,
      'city': city,
      'latitude': latitude,
      'longitude': longitude,
      'is_default': isDefault,
    };
  }

  /// Enables quick instance updates within your local address repositories
  AddressModel copyWith({
    String? title,
    String? streetAddress,
    String? apartmentRoom,
    String? city,
    double? latitude,
    double? longitude,
    bool? isDefault,
  }) {
    return AddressModel(
      id: id,
      title: title ?? this.title,
      streetAddress: streetAddress ?? this.streetAddress,
      apartmentRoom: apartmentRoom ?? this.apartmentRoom,
      city: city ?? this.city,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      isDefault: isDefault ?? this.isDefault,
    );
  }
}
