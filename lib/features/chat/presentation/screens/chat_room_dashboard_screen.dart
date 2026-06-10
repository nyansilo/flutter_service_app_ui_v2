// import 'package:flutter/material.dart';
// import 'package:service_customer_ui_v2/features/chat/presentation/screens/inbox_screen.dart';
// import '../../../../core/constants/app_dimensions.dart';
// import '../widgets/inbox/chat_room_tile.dart';

// class ChatRoomScreen extends StatefulWidget {
//   const ChatRoomScreen({super.key});

//   @override
//   State<ChatRoomScreen> createState() => _ChatRoomScreenState();
// }

// class _ChatRoomScreenState extends State<ChatRoomScreen>
//     with SingleTickerProviderStateMixin {
//   late TabController _tabController;

//   final List<Map<String, dynamic>> _mockChats = [
//     {
//       'name': 'Juma Said',
//       'service': 'AC Repair',
//       'message': 'I am tracking your location now. Arriving in 10 minutes.',
//       'time': '09:41 AM',
//       'unread': 2,
//       'avatar':
//           'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100&auto=format&fit=crop&q=60',
//     },
//     {
//       'name': 'Anna Shayo',
//       'service': 'Cleaning',
//       'message': 'Please remember to leave out the specialized detergents.',
//       'time': 'Yesterday',
//       'unread': 0,
//       'avatar':
//           'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=100&auto=format&fit=crop&q=60',
//     },
//     {
//       'name': 'David Mwangi',
//       'service': 'Plumbing',
//       'message':
//           'The replacement copper coupling pipe will cost TSh 15,000 extra.',
//       'time': '2 days ago',
//       'unread': 0,
//       'avatar':
//           'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=100&auto=format&fit=crop&q=60',
//     },
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 3, vsync: this);
//   }

//   @override
//   void dispose() {
//     _tabController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Scaffold(
//       backgroundColor: theme.colorScheme.surface,
//       appBar: AppBar(
//         backgroundColor: theme.colorScheme.surface,
//         elevation: 0,
//         scrolledUnderElevation: 0,
//         automaticallyImplyLeading: false,
//         title: Text(
//           'Messages',
//           style: theme.textTheme.titleLarge?.copyWith(
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.done_all_rounded),
//             onPressed: () {
//               // Mark all as read state transaction action pipeline logic
//             },
//             tooltip: 'Mark all as read',
//           ),
//           AppDimensions.gapS,
//         ],
//         bottom: TabBar(
//           controller: _tabController,
//           isScrollable: false,
//           indicatorSize: TabBarIndicatorSize.tab,
//           indicatorWeight: 3,
//           labelStyle: const TextStyle(fontWeight: FontWeight.bold),
//           unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.normal),
//           tabs: const [
//             Tab(text: 'All Chats'),
//             Tab(text: 'Unread'),
//             Tab(text: 'Active Jobs'),
//           ],
//         ),
//       ),
//       body: SafeArea(
//         child: Center(
//           child: ConstrainedBox(
//             constraints: const BoxConstraints(
//               maxWidth: AppDimensions.maxDashboardWidth,
//             ),
//             child: TabBarView(
//               controller: _tabController,
//               children: [
//                 _buildChatList(_mockChats),
//                 _buildChatList(
//                   _mockChats
//                       .where((chat) => (chat['unread'] as int) > 0)
//                       .toList(),
//                 ),
//                 _buildChatList(
//                   _mockChats
//                       .where((chat) => chat['service'] == 'AC Repair')
//                       .toList(),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildChatList(List<Map<String, dynamic>> chatSource) {
//     final theme = Theme.of(context);

//     if (chatSource.isEmpty) {
//       return Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(
//               Icons.chat_bubble_outline_rounded,
//               size: AppDimensions.iconL * 2,
//               color: theme.colorScheme.outline,
//             ),
//             AppDimensions.gapM,
//             Text(
//               'No conversations found',
//               style: theme.textTheme.bodyMedium?.copyWith(
//                 color: theme.colorScheme.outline,
//               ),
//             ),
//           ],
//         ),
//       );
//     }

//     return ListView.separated(
//       padding: const EdgeInsets.symmetric(vertical: AppDimensions.paddingS),
//       itemCount: chatSource.length,
//       separatorBuilder: (context, index) => Divider(
//         height: 1,
//         indent:
//             76, // Clean offset completely clearing the profile avatar circle structure bounds safely
//         color: theme.colorScheme.outlineVariant.withValues(alpha: 0.2),
//       ),
//       itemBuilder: (context, index) {
//         final chat = chatSource[index];
//         return ChatRoomTile(
//           providerName: chat['name'] as String,
//           serviceTag: chat['service'] as String,
//           lastMessage: chat['message'] as String,
//           timeString: chat['time'] as String,
//           unreadCount: chat['unread'] as int,
//           avatarUrl: chat['avatar'] as String,
//           onTap: () {
//             // Context router argument injection pushing onto the details live messaging screen shell channel

//             Navigator.push(
//               context,
//               MaterialPageRoute(
//                 builder: (context) => InboxScreen(
//                   providerName: chat['name'] as String,
//                   serviceTag: chat['service'] as String,
//                   avatarUrl: chat['avatar'] as String,
//                 ),
//               ),
//             );
//           },
//         );
//       },
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';
// import '../../../../core/extensions/build_context_extensions.dart';
// import '../widgets/inbox/chat_room_tile.dart';
// import 'inbox_screen.dart';

// class ChatRoomScreen extends StatefulWidget {
//   const ChatRoomScreen({super.key});

//   @override
//   State<ChatRoomScreen> createState() => _ChatRoomScreenState();
// }

// class _ChatRoomScreenState extends State<ChatRoomScreen>
//     with SingleTickerProviderStateMixin {
//   late TabController _tabController;

//   final List<Map<String, dynamic>> _mockChats = [
//     {
//       'name': 'Juma Said',
//       'service': 'AC Repair',
//       'message': 'I am tracking your location now. Arriving in 10 minutes.',
//       'time': '09:41 AM',
//       'unread': 2,
//       'avatar':
//           'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100&auto=format&fit=crop&q=60',
//     },
//     {
//       'name': 'Anna Shayo',
//       'service': 'Cleaning',
//       'message': 'Please remember to leave out the specialized detergents.',
//       'time': 'Yesterday',
//       'unread': 0,
//       'avatar':
//           'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=100&auto=format&fit=crop&q=60',
//     },
//     {
//       'name': 'David Mwangi',
//       'service': 'Plumbing',
//       'message':
//           'The replacement copper coupling pipe will cost TSh 15,000 extra.',
//       'time': '2 days ago',
//       'unread': 0,
//       'avatar':
//           'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=100&auto=format&fit=crop&q=60',
//     },
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 3, vsync: this);
//   }

//   @override
//   void dispose() {
//     _tabController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: context.colorScheme.surface,
//       appBar: AppBar(
//         backgroundColor: context.colorScheme.surface,
//         elevation: 0,
//         scrolledUnderElevation: 0,
//         automaticallyImplyLeading: false,
//         title: Text(
//           'Messages',
//           style: context.textTheme.titleLarge?.copyWith(
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.done_all_rounded),
//             onPressed: () {
//               // Mark all as read action logic execution pipeline block
//             },
//             tooltip: 'Mark all as read',
//           ),
//           AppDimensions.gapS,
//         ],
//         bottom: TabBar(
//           controller: _tabController,
//           isScrollable: false,
//           indicatorSize: TabBarIndicatorSize.tab,
//           indicatorWeight: 3,
//           labelStyle: const TextStyle(fontWeight: FontWeight.bold),
//           unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.normal),
//           tabs: const [
//             Tab(text: 'All Chats'),
//             Tab(text: 'Unread'),
//             Tab(text: 'Active Jobs'),
//           ],
//         ),
//       ),
//       body: SafeArea(
//         child: Center(
//           child: ConstrainedBox(
//             constraints: const BoxConstraints(
//               maxWidth: AppDimensions.maxDashboardWidth,
//             ),
//             child: TabBarView(
//               controller: _tabController,
//               children: [
//                 _buildChatList(_mockChats),
//                 _buildChatList(
//                   _mockChats
//                       .where((chat) => (chat['unread'] as int) > 0)
//                       .toList(),
//                 ),
//                 _buildChatList(
//                   _mockChats
//                       .where((chat) => chat['service'] == 'AC Repair')
//                       .toList(),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildChatList(List<Map<String, dynamic>> chatSource) {
//     if (chatSource.isEmpty) {
//       return Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(
//               Icons.chat_bubble_outline_rounded,
//               size: AppDimensions.iconL * 2,
//               color: context.colorScheme.outline,
//             ),
//             AppDimensions.gapM,
//             Text(
//               'No conversations found',
//               style: context.textTheme.bodyMedium?.copyWith(
//                 color: context.colorScheme.outline,
//               ),
//             ),
//           ],
//         ),
//       );
//     }

//     return ListView.separated(
//       padding: const EdgeInsets.symmetric(vertical: AppDimensions.paddingS),
//       itemCount: chatSource.length,
//       separatorBuilder: (context, index) => Divider(
//         height: 1,
//         indent: 76, // Perfectly clears the avatar profile bounds cleanly
//         color: context.colorScheme.outlineVariant.withValues(alpha: 0.2),
//       ),
//       itemBuilder: (context, index) {
//         final chat = chatSource[index];
//         return ChatRoomTile(
//           providerName: chat['name'] as String,
//           serviceTag: chat['service'] as String,
//           lastMessage: chat['message'] as String,
//           timeString: chat['time'] as String,
//           unreadCount: chat['unread'] as int,
//           avatarUrl: chat['avatar'] as String,
//           onTap: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(
//                 builder: (context) => InboxScreen(
//                   providerName: chat['name'] as String,
//                   serviceTag: chat['service'] as String,
//                   avatarUrl: chat['avatar'] as String,
//                 ),
//               ),
//             );
//           },
//         );
//       },
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/extensions/build_context_extensions.dart';
import '../widgets/chat_room/chat_room_list_view.dart';

class ChatRoomDashboardScreen extends StatefulWidget {
  const ChatRoomDashboardScreen({super.key});

  @override
  State<ChatRoomDashboardScreen> createState() =>
      _ChatRoomDashboardScreenState();
}

class _ChatRoomDashboardScreenState extends State<ChatRoomDashboardScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, dynamic>> _mockChats = [
    {
      'name': 'Juma Said',
      'service': 'AC Repair',
      'message': 'I am tracking your location now. Arriving in 10 minutes.',
      'time': '09:41 AM',
      'unread': 2,
      'avatar':
          'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100&auto=format&fit=crop&q=60',
    },
    {
      'name': 'Anna Shayo',
      'service': 'Cleaning',
      'message': 'Please remember to leave out the specialized detergents.',
      'time': 'Yesterday',
      'unread': 0,
      'avatar':
          'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=100&auto=format&fit=crop&q=60',
    },
    {
      'name': 'David Mwangi',
      'service': 'Plumbing',
      'message':
          'The replacement copper coupling pipe will cost TSh 15,000 extra.',
      'time': '2 days ago',
      'unread': 0,
      'avatar':
          'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=100&auto=format&fit=crop&q=60',
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: context.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: context.colorScheme.surface,
        elevation: 0,
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        title: Text(
          'Messages',
          style: context.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.done_all_rounded),
            onPressed: () {
              // Mark all as read action logic execution pipeline block
            },
            tooltip: 'Mark all as read',
          ),
          AppDimensions.gapS,
        ],
        bottom: TabBar(
          controller: _tabController,
          isScrollable: false,
          indicatorSize: TabBarIndicatorSize.tab,
          indicatorWeight: 3,
          labelStyle: const TextStyle(fontWeight: FontWeight.bold),
          unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.normal),
          tabs: const [
            Tab(text: 'All Chats'),
            Tab(text: 'Unread'),
            Tab(text: 'Active Jobs'),
          ],
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppDimensions.maxDashboardWidth,
            ),
            child: TabBarView(
              controller: _tabController,
              children: [
                ChatRoomListView(chatSource: _mockChats),
                ChatRoomListView(
                  chatSource: _mockChats
                      .where((chat) => (chat['unread'] as int) > 0)
                      .toList(),
                ),
                ChatRoomListView(
                  chatSource: _mockChats
                      .where((chat) => chat['service'] == 'AC Repair')
                      .toList(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
