import 'package:equatable/equatable.dart';

class MessageEntity extends Equatable {
  final String id;
  final String chatRoomId;
  final String senderId;
  final String text;
  final DateTime createdAt;
  final bool isRead;

  const MessageEntity({
    required this.id,
    required this.chatRoomId,
    required this.senderId,
    required this.text,
    required this.createdAt,
    required this.isRead,
  });

  /// UI Helper: Instantly flags if the chat bubble belongs on the right (true) or left (false)
  bool isSentByMe(String currentUserId) => senderId == currentUserId;

  @override
  List<Object?> get props => [
    id,
    chatRoomId,
    senderId,
    text,
    createdAt,
    isRead,
  ];
}
