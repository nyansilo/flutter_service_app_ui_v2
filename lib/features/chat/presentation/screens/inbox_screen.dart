// import 'package:flutter/material.dart';

// import '../../../../core/constants/app_dimensions.dart';
// import '../widgets/chat_room/chat_bubble.dart';
// import '../widgets/chat_room/chat_input_bar.dart';

// class InboxScreen extends StatefulWidget {
//   final String providerName;
//   final String serviceTag;
//   final String avatarUrl;

//   const InboxScreen({
//     super.key,
//     required this.providerName,
//     required this.serviceTag,
//     required this.avatarUrl,
//   });

//   @override
//   State<InboxScreen> createState() => _InboxScreenState();
// }

// class _InboxScreenState extends State<InboxScreen> {
//   // Temporary view state simulation stream
//   final List<Map<String, dynamic>> _messages = [
//     {
//       'message': 'Hello! Thanks for choosing our services.',
//       'time': '09:38 AM',
//       'isMe': false,
//     },
//     {
//       'message':
//           'Hi, just wanted to check if you are still arriving on schedule?',
//       'time': '09:39 AM',
//       'isMe': true,
//     },
//     {
//       'message':
//           'Yes! I am tracking your location now. Arriving in 10 minutes.',
//       'time': '09:41 AM',
//       'isMe': false,
//     },
//   ];

//   void _sendNewMessage(String text) {
//     setState(() {
//       _messages.add({
//         'message': text,
//         'time': '09:42 AM', // Mock system wall-clock stamp
//         'isMe': true,
//       });
//     });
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
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back_ios_new_rounded),
//           iconSize: AppDimensions.iconS,
//           onPressed: () => Navigator.pop(context),
//         ),
//         titleSpacing: 0,
//         title: Row(
//           children: [
//             CircleAvatar(
//               radius: AppDimensions.avatarRadiusM,
//               backgroundImage: NetworkProvider(
//                 widget.avatarUrl,
//               ).image, // Fix compilation issues
//               backgroundColor: theme.colorScheme.primaryContainer,
//               child: widget.avatarUrl.isEmpty
//                   ? const Icon(Icons.person_rounded)
//                   : null,
//             ),
//             AppDimensions.gapS,
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Text(
//                     widget.providerName,
//                     style: theme.textTheme.bodyLarge?.copyWith(
//                       fontWeight: FontWeight.bold,
//                     ),
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                   Text(
//                     widget.serviceTag,
//                     style: theme.textTheme.bodySmall?.copyWith(
//                       color: theme.colorScheme.outline,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.phone_outlined),
//             iconSize: AppDimensions.iconL,
//             onPressed: () {},
//           ),
//           AppDimensions.gapS,
//         ],
//       ),
//       body: Center(
//         child: ConstrainedBox(
//           constraints: const BoxConstraints(
//             maxWidth: AppDimensions.maxDashboardWidth,
//           ),
//           child: Column(
//             children: [
//               // Thread message space area block
//               Expanded(
//                 child: ListView.separated(
//                   padding: const EdgeInsets.all(AppDimensions.paddingM),
//                   itemCount: _messages.length,
//                   separatorBuilder: (context, index) => AppDimensions.gapM,
//                   itemBuilder: (context, index) {
//                     final msg = _messages[index];
//                     return ChatBubble(
//                       message: msg['message'] as String,
//                       timeString: msg['time'] as String,
//                       isMe: msg['isMe'] as bool,
//                     );
//                   },
//                 ),
//               ),

//               // Sticky bottom action entry pipeline wrapper
//               ChatInputBar(onSendMessage: _sendNewMessage),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// // Inline fallback tool to dynamically parse safety assets cleanly
// class NetworkProvider {
//   final String url;
//   NetworkProvider(this.url);
//   ImageProvider get image => url.isNotEmpty
//       ? NetworkImage(url)
//       : const AssetImage('') as ImageProvider;
// }

import 'package:flutter/material.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/extensions/build_context_extensions.dart';
import '../../../../core/widgets/app_circle_avatar.dart';
import '../widgets/chat_room/chat_bubble.dart';
import '../widgets/chat_room/chat_input_bar.dart';

class InboxScreen extends StatefulWidget {
  final String providerName;
  final String serviceTag;
  final String avatarUrl;

  const InboxScreen({
    super.key,
    required this.providerName,
    required this.serviceTag,
    required this.avatarUrl,
  });

  @override
  State<InboxScreen> createState() => _InboxScreenState();
}

class _InboxScreenState extends State<InboxScreen> {
  final List<Map<String, dynamic>> _messages = [
    {
      'message': 'Hello! Thanks for choosing our services.',
      'time': '09:38 AM',
      'isMe': false,
    },
    {
      'message':
          'Hi, just wanted to check if you are still arriving on schedule?',
      'time': '09:39 AM',
      'isMe': true,
    },
    {
      'message':
          'Yes! I am tracking your location now. Arriving in 10 minutes.',
      'time': '09:41 AM',
      'isMe': false,
    },
  ];

  void _sendNewMessage(String text) {
    setState(() {
      _messages.add({'message': text, 'time': '09:42 AM', 'isMe': true});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: context.colorScheme.surface,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          iconSize: AppDimensions.iconS,
          onPressed: () => Navigator.pop(context),
        ),
        titleSpacing: 0,
        title: Row(
          children: [
            AppCircleAvatar(
              imageUrl: widget.avatarUrl,
              radius: AppDimensions.avatarRadiusM,
            ),
            AppDimensions.gapS,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    widget.providerName,
                    style: context.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    widget.serviceTag,
                    style: context.textTheme.bodySmall?.copyWith(
                      color: context.colorScheme.outline,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.phone_outlined),
            iconSize: AppDimensions.iconL,
            onPressed: () {},
          ),
          AppDimensions.gapS,
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppDimensions.maxDashboardWidth,
          ),
          child: Column(
            children: [
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(AppDimensions.paddingM),
                  itemCount: _messages.length,
                  separatorBuilder: (context, index) => AppDimensions.gapM,
                  itemBuilder: (context, index) {
                    final msg = _messages[index];
                    return ChatBubble(
                      message: msg['message'] as String,
                      timeString: msg['time'] as String,
                      isMe: msg['isMe'] as bool,
                    );
                  },
                ),
              ),
              ChatInputBar(onSendMessage: _sendNewMessage),
            ],
          ),
        ),
      ),
    );
  }
}
