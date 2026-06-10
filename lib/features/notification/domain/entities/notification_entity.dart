import 'package:equatable/equatable.dart';
import 'notification_type.dart';

class NotificationEntity extends Equatable {
  final String id;
  final String title;
  final String body;
  final NotificationType type;
  final bool isRead;
  final DateTime createdAt;

  /// Holds open key-value maps (e.g., {'booking_id': '45'}) used by routers for deep linking
  final Map<String, dynamic>? payload;

  const NotificationEntity({
    required this.id,
    required this.title,
    required this.body,
    required this.type,
    required this.isRead,
    required this.createdAt,
    this.payload,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    body,
    type,
    isRead,
    createdAt,
    payload,
  ];
}
