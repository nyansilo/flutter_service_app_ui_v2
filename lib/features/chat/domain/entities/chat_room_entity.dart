import 'package:equatable/equatable.dart';
import 'message_entity.dart';

class ChatRoomEntity extends Equatable {
  final String id;
  final String participantId; // The counter-party ID (Provider ID)
  final String participantName; // The name of the person you are talking to
  final String participantAvatarUrl; // Profile picture asset link
  final MessageEntity?
  lastMessage; // Nullable if the conversation room was just initialized
  final int
  unreadCount; // Tells your inbox badge how many notifications to light up
  final DateTime updatedAt;

  const ChatRoomEntity({
    required this.id,
    required this.participantId,
    required this.participantName,
    required this.participantAvatarUrl,
    this.lastMessage,
    required this.unreadCount,
    required this.updatedAt,
  });

  /// UI Helper: Quickly determines if a badge notification needs to render over the tile
  bool get hasUnreadMessages => unreadCount > 0;

  @override
  List<Object?> get props => [
    id,
    participantId,
    participantName,
    participantAvatarUrl,
    lastMessage,
    unreadCount,
    updatedAt,
  ];
}
