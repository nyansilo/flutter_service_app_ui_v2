// import 'package:flutter/material.dart';
// import '../../../../../core/constants/app_dimensions.dart';

// class ChatRoomTile extends StatelessWidget {
//   final String providerName;
//   final String serviceTag;
//   final String lastMessage;
//   final String timeString;
//   final int unreadCount;
//   final String avatarUrl;
//   final VoidCallback onTap;

//   const ChatRoomTile({
//     super.key,
//     required this.providerName,
//     required this.serviceTag,
//     required this.lastMessage,
//     required this.timeString,
//     required this.unreadCount,
//     required this.avatarUrl,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final isUnread = unreadCount > 0;

//     return InkWell(
//       onTap: onTap,
//       borderRadius: BorderRadius.circular(AppDimensions.radiusL),
//       child: Padding(
//         padding: const EdgeInsets.symmetric(
//           vertical: AppDimensions.paddingS,
//           horizontal: AppDimensions.paddingM,
//         ),
//         child: Row(
//           children: [
//             // Avatar Profile Shell with Unread Status Boundary Indicator
//             Stack(
//               children: [
//                 CircleAvatar(
//                   radius: 28, // Absolute size asset footprint standard
//                   backgroundImage: NetworkImage(avatarUrl),
//                   backgroundColor: theme.colorScheme.surfaceContainerLow,
//                 ),
//                 if (isUnread)
//                   Positioned(
//                     right: 2,
//                     bottom: 2,
//                     child: Container(
//                       width: AppDimensions.paddingS,
//                       height: AppDimensions.paddingS,
//                       decoration: BoxDecoration(
//                         color: theme.colorScheme.primary,
//                         shape: BoxShape.circle,
//                         border: Border.all(
//                           color: theme.colorScheme.surface,
//                           width: 2,
//                         ),
//                       ),
//                     ),
//                   ),
//               ],
//             ),

//             AppDimensions.gapM,

//             // Core Message Meta Block Content
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       // Provider Metadata Display
//                       Expanded(
//                         child: Row(
//                           children: [
//                             Flexible(
//                               child: Text(
//                                 providerName,
//                                 maxLines: 1,
//                                 overflow: TextOverflow.ellipsis,
//                                 style: theme.textTheme.titleMedium?.copyWith(
//                                   fontWeight: isUnread
//                                       ? FontWeight.bold
//                                       : FontWeight.w600,
//                                 ),
//                               ),
//                             ),
//                             AppDimensions.gapS,
//                             // Service Context Tag Badge Matrix
//                             Container(
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: AppDimensions.paddingXS,
//                                 vertical: 2,
//                               ),
//                               decoration: BoxDecoration(
//                                 color: theme.colorScheme.secondaryContainer
//                                     .withValues(alpha: 0.4),
//                                 borderRadius: BorderRadius.circular(
//                                   AppDimensions.radiusXS,
//                                 ),
//                               ),
//                               child: Text(
//                                 serviceTag,
//                                 style: theme.textTheme.labelSmall?.copyWith(
//                                   color: theme.colorScheme.onSecondaryContainer,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       // Message Timestamp Element
//                       Text(
//                         timeString,
//                         style: theme.textTheme.labelSmall?.copyWith(
//                           color: isUnread
//                               ? theme.colorScheme.primary
//                               : theme.colorScheme.outline,
//                           fontWeight: isUnread
//                               ? FontWeight.bold
//                               : FontWeight.normal,
//                         ),
//                       ),
//                     ],
//                   ),

//                   AppDimensions.gapXS,

//                   // Message Content Snippet / Text Preview
//                   Row(
//                     children: [
//                       Expanded(
//                         child: Text(
//                           lastMessage,
//                           maxLines: 1,
//                           overflow: TextOverflow.ellipsis,
//                           style: theme.textTheme.bodyMedium?.copyWith(
//                             color: isUnread
//                                 ? theme.colorScheme.onSurface
//                                 : theme.colorScheme.onSurfaceVariant,
//                             fontWeight: isUnread
//                                 ? FontWeight.w500
//                                 : FontWeight.normal,
//                           ),
//                         ),
//                       ),
//                       if (isUnread) ...[
//                         AppDimensions.gapS,
//                         Container(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: AppDimensions.paddingXS,
//                             vertical: 2,
//                           ),
//                           decoration: BoxDecoration(
//                             color: theme.colorScheme.primary,
//                             borderRadius: BorderRadius.circular(
//                               AppDimensions.radiusM,
//                             ),
//                           ),
//                           constraints: const BoxConstraints(minWidth: 18),
//                           child: Text(
//                             unreadCount.toString(),
//                             textAlign: TextAlign.center,
//                             style: theme.textTheme.labelSmall?.copyWith(
//                               color: theme.colorScheme.onPrimary,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ],
//                   ),
//                 ],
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
import '../../../../../core/widgets/app_circle_avatar.dart';

class ChatRoomTile extends StatelessWidget {
  final String providerName;
  final String serviceTag;
  final String lastMessage;
  final String timeString;
  final int unreadCount;
  final String avatarUrl;
  final VoidCallback onTap;

  const ChatRoomTile({
    super.key,
    required this.providerName,
    required this.serviceTag,
    required this.lastMessage,
    required this.timeString,
    required this.unreadCount,
    required this.avatarUrl,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isUnread = unreadCount > 0;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppDimensions.radiusL),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: AppDimensions.paddingS,
          horizontal: AppDimensions.paddingM,
        ),
        child: Row(
          children: [
            Stack(
              children: [
                AppCircleAvatar(
                  imageUrl: avatarUrl,
                  radius:
                      28, // Matches standard absolute avatar footprint bounds
                ),
                if (isUnread)
                  Positioned(
                    right: 2,
                    bottom: 2,
                    child: Container(
                      width: AppDimensions.paddingS,
                      height: AppDimensions.paddingS,
                      decoration: BoxDecoration(
                        color: context.colorScheme.primary,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: context.colorScheme.surface,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            AppDimensions.gapM,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Flexible(
                              child: Text(
                                providerName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: context.textTheme.titleMedium?.copyWith(
                                  fontWeight: isUnread
                                      ? FontWeight.bold
                                      : FontWeight.w600,
                                ),
                              ),
                            ),
                            AppDimensions.gapS,
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppDimensions.paddingXS,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: context.colorScheme.secondaryContainer
                                    .withValues(alpha: 0.4),
                                borderRadius: BorderRadius.circular(
                                  AppDimensions.radiusXS,
                                ),
                              ),
                              child: Text(
                                serviceTag,
                                style: context.textTheme.labelSmall?.copyWith(
                                  color:
                                      context.colorScheme.onSecondaryContainer,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        timeString,
                        style: context.textTheme.labelSmall?.copyWith(
                          color: isUnread
                              ? context.colorScheme.primary
                              : context.colorScheme.outline,
                          fontWeight: isUnread
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                  AppDimensions.gapXS,
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          lastMessage,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.textTheme.bodyMedium?.copyWith(
                            color: isUnread
                                ? context.colorScheme.onSurface
                                : context.colorScheme.onSurfaceVariant,
                            fontWeight: isUnread
                                ? FontWeight.w500
                                : FontWeight.normal,
                          ),
                        ),
                      ),
                      if (isUnread) ...[
                        AppDimensions.gapS,
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppDimensions.paddingXS,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: context.colorScheme.primary,
                            borderRadius: BorderRadius.circular(
                              AppDimensions.radiusM,
                            ),
                          ),
                          constraints: const BoxConstraints(minWidth: 18),
                          child: Text(
                            unreadCount.toString(),
                            textAlign: TextAlign.center,
                            style: context.textTheme.labelSmall?.copyWith(
                              color: context.colorScheme.onPrimary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
