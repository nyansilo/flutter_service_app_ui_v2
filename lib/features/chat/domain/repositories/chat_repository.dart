// domain/repositories/chat_repository.dart
import '../entities/chat_room_entity.dart';
import '../entities/message_entity.dart';

abstract class ChatRepository {
  /// Pulls standard high-level channel components via basic network requests
  Future<List<ChatRoomEntity>> getChatRooms();

  /// Hooks straight into live event sockets to continuously append message maps
  Stream<List<MessageEntity>> streamMessages(String chatRoomId);

  /// Standard dispatch operation trigger
  //Future<void> sendMessage(SendMessageParams params);
}
