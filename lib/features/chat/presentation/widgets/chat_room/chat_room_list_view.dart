import 'package:flutter/material.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart';
import '../inbox/chat_room_tile.dart';
import '../../screens/inbox_screen.dart';

class ChatRoomListView extends StatelessWidget {
  final List<Map<String, dynamic>> chatSource;

  const ChatRoomListView({super.key, required this.chatSource});

  @override
  Widget build(BuildContext context) {
    if (chatSource.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.chat_bubble_outline_rounded,
              size: AppDimensions.iconL * 2,
              color: context.colorScheme.outline,
            ),
            AppDimensions.gapM,
            Text(
              'No conversations found',
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.outline,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: AppDimensions.paddingS),
      itemCount: chatSource.length,
      separatorBuilder: (context, index) => Divider(
        height: 1,
        indent: 76, // Perfectly clears the avatar profile bounds cleanly
        color: context.colorScheme.outlineVariant.withValues(alpha: 0.2),
      ),
      itemBuilder: (context, index) {
        final chat = chatSource[index];
        return ChatRoomTile(
          providerName: chat['name'] as String,
          serviceTag: chat['service'] as String,
          lastMessage: chat['message'] as String,
          timeString: chat['time'] as String,
          unreadCount: chat['unread'] as int,
          avatarUrl: chat['avatar'] as String,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => InboxScreen(
                  providerName: chat['name'] as String,
                  serviceTag: chat['service'] as String,
                  avatarUrl: chat['avatar'] as String,
                ),
              ),
            );
          },
        );
      },
    );
  }
}
