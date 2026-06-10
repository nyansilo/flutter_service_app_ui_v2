import 'package:equatable/equatable.dart';

class ProviderLocationEntity extends Equatable {
  final double latitude;
  final double longitude;
  final double bearing; // Controls icon rotation angle on the map
  final DateTime updatedAt;

  const ProviderLocationEntity({
    required this.latitude,
    required this.longitude,
    required this.bearing,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [latitude, longitude, bearing, updatedAt];
}
