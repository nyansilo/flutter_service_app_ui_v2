// import 'package:flutter/material.dart';

// import '../../../../../core/constants/app_dimensions.dart';

// class ChatInputBar extends StatefulWidget {
//   final Function(String) onSendMessage;

//   const ChatInputBar({super.key, required this.onSendMessage});

//   @override
//   State<ChatInputBar> createState() => _ChatInputBarState();
// }

// class _ChatInputBarState extends State<ChatInputBar> {
//   final TextEditingController _controller = TextEditingController();
//   bool _hasText = false;

//   @override
//   void initState() {
//     super.initState();
//     _controller.addListener(() {
//       setState(() => _hasText = _controller.text.trim().isNotEmpty);
//     });
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   void _handleSend() {
//     if (_controller.text.trim().isEmpty) return;
//     widget.onSendMessage(_controller.text.trim());
//     _controller.clear();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Container(
//       padding: const EdgeInsets.symmetric(
//         horizontal: AppDimensions.paddingM,
//         vertical: AppDimensions.paddingS,
//       ),
//       decoration: BoxDecoration(
//         color: theme.colorScheme.surface,
//         border: Border(
//           top: BorderSide(
//             color: theme.colorScheme.outlineVariant.withValues(
//               alpha: AppDimensions.borderAlphaMuted,
//             ),
//             width: AppDimensions.borderWidthThin,
//           ),
//         ),
//       ),
//       child: SafeArea(
//         top: false,
//         child: Row(
//           children: [
//             // Expanded dynamic Input Box
//             Expanded(
//               child: Container(
//                 // FIXED: Wrapped the minHeight value inside BoxConstraints
//                 constraints: const BoxConstraints(
//                   minHeight: AppDimensions.targetButtonHeight,
//                 ),
//                 alignment: Alignment.center,
//                 decoration: BoxDecoration(
//                   color: theme.colorScheme.surfaceContainerLow,
//                   borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
//                 ),
//                 child: TextField(
//                   controller: _controller,
//                   maxLines: 4,
//                   minLines: 1,
//                   textCapitalization: TextCapitalization.sentences,
//                   decoration: const InputDecoration(
//                     hintText: 'Type your message...',
//                     contentPadding: EdgeInsets.symmetric(
//                       horizontal: AppDimensions.paddingM,
//                       vertical: AppDimensions.paddingSM,
//                     ),
//                     border: InputBorder.none,
//                     isDense: true,
//                   ),
//                 ),
//               ),
//             ),
//             AppDimensions.gapS,

//             // Dynamic Floating Send Action Button
//             IconButton.filled(
//               icon: const Icon(Icons.send_rounded),
//               iconSize: AppDimensions.iconM,
//               onPressed: _hasText ? _handleSend : null,
//               style: IconButton.styleFrom(
//                 minimumSize: const Size(
//                   AppDimensions.targetButtonHeight,
//                   AppDimensions.targetButtonHeight,
//                 ),
//                 backgroundColor: _hasText
//                     ? theme.colorScheme.primary
//                     : theme.colorScheme.surfaceContainerHigh,
//                 foregroundColor: _hasText
//                     ? theme.colorScheme.onPrimary
//                     : theme.colorScheme.outline,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart';

class ChatInputBar extends StatefulWidget {
  final Function(String) onSendMessage;

  const ChatInputBar({super.key, required this.onSendMessage});

  @override
  State<ChatInputBar> createState() => _ChatInputBarState();
}

class _ChatInputBarState extends State<ChatInputBar> {
  final TextEditingController _controller = TextEditingController();
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      setState(() => _hasText = _controller.text.trim().isNotEmpty);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleSend() {
    if (_controller.text.trim().isEmpty) return;
    widget.onSendMessage(_controller.text.trim());
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingM,
        vertical: AppDimensions.paddingS,
      ),
      decoration: BoxDecoration(
        color: context.colorScheme.surface,
        border: Border(
          top: BorderSide(
            color: context.colorScheme.outlineVariant.withValues(
              alpha: AppDimensions.borderAlphaMuted,
            ),
            width: AppDimensions.borderWidthThin,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: Container(
                constraints: const BoxConstraints(
                  minHeight: AppDimensions.targetButtonHeight,
                ),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: context.colorScheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
                ),
                child: TextField(
                  controller: _controller,
                  maxLines: 4,
                  minLines: 1,
                  textCapitalization: TextCapitalization.sentences,
                  style: context.textTheme.bodyLarge,
                  decoration: const InputDecoration(
                    hintText: 'Type your message...',
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: AppDimensions.paddingM,
                      vertical: AppDimensions.paddingSM,
                    ),
                    border: InputBorder.none,
                    isDense: true,
                  ),
                ),
              ),
            ),
            AppDimensions.gapS,
            IconButton.filled(
              icon: const Icon(Icons.send_rounded),
              iconSize: AppDimensions.iconM,
              onPressed: _hasText ? _handleSend : null,
              style: IconButton.styleFrom(
                minimumSize: const Size(
                  AppDimensions.targetButtonHeight,
                  AppDimensions.targetButtonHeight,
                ),
                backgroundColor: _hasText
                    ? context.colorScheme.primary
                    : context.colorScheme.surfaceContainerHigh,
                foregroundColor: _hasText
                    ? context.colorScheme.onPrimary
                    : context.colorScheme.outline,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
