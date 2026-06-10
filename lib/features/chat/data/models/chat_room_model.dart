import '../../domain/entities/chat_room_entity.dart';
import 'message_model.dart';

class ChatRoomModel extends ChatRoomEntity {
  const ChatRoomModel({
    required super.id,
    required super.participantId,
    required super.participantName,
    required super.participantAvatarUrl,
    super.lastMessage,
    required super.unreadCount,
    required super.updatedAt,
  });

  /// Decodes multi-layer nested room matrix configurations from your Laravel API response
  factory ChatRoomModel.fromJson(Map<String, dynamic> json) {
    return ChatRoomModel(
      id: json['id']?.toString() ?? '',
      participantId: json['participant_id']?.toString() ?? '',
      participantName: json['participant_name'] ?? 'Servico User',
      participantAvatarUrl: json['participant_avatar_url'] ?? '',
      unreadCount: (json['unread_count'] as num?)?.toInt() ?? 0,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : DateTime.now(),
      // ROBUST PARSING: Safely inspects and handles nested last message structures
      lastMessage: json['last_message'] != null
          ? MessageModel.fromJson(json['last_message'] as Map<String, dynamic>)
          : null,
    );
  }

  /// Encodes data map elements back down to base levels
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'participant_id': participantId,
      'participant_name': participantName,
      'participant_avatar_url': participantAvatarUrl,
      'unread_count': unreadCount,
      'updated_at': updatedAt.toIso8601String(),
      // Casts internal entity back to a functional data layer model representation for conversion
      'last_message': lastMessage != null
          ? (lastMessage as MessageModel).toJson()
          : null,
    };
  }
}
