// import 'package:flutter/material.dart';
// import '../../../../../core/constants/app_dimensions.dart';

// class ChatBubble extends StatelessWidget {
//   final String message;
//   final String timeString;
//   final bool isMe;

//   const ChatBubble({
//     super.key,
//     required this.message,
//     required this.timeString,
//     required this.isMe,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Align(
//       alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
//       child: LayoutBuilder(
//         builder: (context, constraints) {
//           return ConstrainedBox(
//             // Prevent message cards from stretching awkwardly broad across tablet/desktop screens
//             constraints: BoxConstraints(maxWidth: constraints.maxWidth * 0.72),
//             child: Column(
//               crossAxisAlignment: isMe
//                   ? CrossAxisAlignment.end
//                   : CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: AppDimensions.paddingM,
//                     vertical: AppDimensions.paddingSM,
//                   ),
//                   decoration: BoxDecoration(
//                     color: isMe
//                         ? theme.colorScheme.primary
//                         : theme.colorScheme.surfaceContainerLow,
//                     borderRadius: BorderRadius.only(
//                       topLeft: const Radius.circular(AppDimensions.radiusM),
//                       topRight: const Radius.circular(AppDimensions.radiusM),
//                       bottomLeft: Radius.circular(
//                         isMe ? AppDimensions.radiusM : AppDimensions.radiusXS,
//                       ),
//                       bottomRight: Radius.circular(
//                         isMe ? AppDimensions.radiusXS : AppDimensions.radiusM,
//                       ),
//                     ),
//                     border: isMe
//                         ? null
//                         : Border.all(
//                             color: theme.colorScheme.outlineVariant.withValues(
//                               alpha: AppDimensions.borderAlphaMuted,
//                             ),
//                             width: AppDimensions.borderWidthThin,
//                           ),
//                   ),
//                   child: Text(
//                     message,
//                     style: theme.textTheme.bodyMedium?.copyWith(
//                       color: isMe
//                           ? theme.colorScheme.onPrimary
//                           : theme.colorScheme.onSurface,
//                     ),
//                   ),
//                 ),
//                 AppDimensions.gapXXS,
//                 Padding(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: AppDimensions.paddingXS,
//                   ),
//                   child: Text(
//                     timeString,
//                     style: theme.textTheme.bodySmall?.copyWith(
//                       fontSize: AppDimensions.fontSizeCaption,
//                       color: theme.colorScheme.outline,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart';

class ChatBubble extends StatelessWidget {
  final String message;
  final String timeString;
  final bool isMe;

  const ChatBubble({
    super.key,
    required this.message,
    required this.timeString,
    required this.isMe,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return ConstrainedBox(
            constraints: BoxConstraints(maxWidth: constraints.maxWidth * 0.72),
            child: Column(
              crossAxisAlignment: isMe
                  ? CrossAxisAlignment.end
                  : CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.paddingM,
                    vertical: AppDimensions.paddingSM,
                  ),
                  decoration: BoxDecoration(
                    color: isMe
                        ? context.colorScheme.primary
                        : context.colorScheme.surfaceContainerLow,
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(AppDimensions.radiusM),
                      topRight: const Radius.circular(AppDimensions.radiusM),
                      bottomLeft: Radius.circular(
                        isMe ? AppDimensions.radiusM : AppDimensions.radiusXS,
                      ),
                      bottomRight: Radius.circular(
                        isMe ? AppDimensions.radiusXS : AppDimensions.radiusM,
                      ),
                    ),
                    border: isMe
                        ? null
                        : Border.all(
                            color: context.colorScheme.outlineVariant
                                .withValues(
                                  alpha: AppDimensions.borderAlphaMuted,
                                ),
                            width: AppDimensions.borderWidthThin,
                          ),
                  ),
                  child: Text(
                    message,
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: isMe
                          ? context.colorScheme.onPrimary
                          : context.colorScheme.onSurface,
                    ),
                  ),
                ),
                AppDimensions.gapXXS,
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.paddingXS,
                  ),
                  child: Text(
                    timeString,
                    style: context.textTheme.bodySmall?.copyWith(
                      fontSize: AppDimensions.fontSizeCaption,
                      color: context.colorScheme.outline,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
