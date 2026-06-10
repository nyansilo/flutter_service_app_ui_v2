import '../../domain/entities/message_entity.dart';

class MessageModel extends MessageEntity {
  const MessageModel({
    required super.id,
    required super.chatRoomId,
    required super.senderId,
    required super.text,
    required super.createdAt,
    required super.isRead,
  });

  /// Decodes stream/HTTP JSON payloads arriving from your Laravel API endpoints
  factory MessageModel.fromJson(Map<String, dynamic> json) {
    return MessageModel(
      id: json['id']?.toString() ?? '',
      chatRoomId: json['chat_room_id']?.toString() ?? '',
      senderId: json['sender_id']?.toString() ?? '',
      text: json['text'] ?? '',
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : DateTime.now(),
      // Handle potential variants where Laravel returns tinyints (0/1) or strict booleans
      isRead: json['is_read'] == true || json['is_read'] == 1,
    );
  }

  /// Encodes message payloads to JSON for real-time WebSocket socket transmissions
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'chat_room_id': chatRoomId,
      'sender_id': senderId,
      'text': text,
      'created_at': createdAt.toIso8601String(),
      'is_read': isRead,
    };
  }
}
