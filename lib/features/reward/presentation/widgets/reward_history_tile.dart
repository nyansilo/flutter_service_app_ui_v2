// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';

// class RewardHistoryTile extends StatelessWidget {
//   final String activityTitle;
//   final String dateString;
//   final int
//   pointsDelta; // Positive for earned points, negative for spent points
//   final VoidCallback? onTap;

//   const RewardHistoryTile({
//     super.key,
//     required this.activityTitle,
//     required this.dateString,
//     required this.pointsDelta,
//     this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final isEarned = pointsDelta > 0;

//     return InkWell(
//       onTap: onTap,
//       borderRadius: BorderRadius.circular(AppDimensions.radiusM),
//       child: Container(
//         padding: const EdgeInsets.all(AppDimensions.paddingM),
//         decoration: BoxDecoration(
//           color: theme.colorScheme.surfaceContainerLow,
//           borderRadius: BorderRadius.circular(AppDimensions.radiusM),
//           border: Border.all(
//             color: theme.colorScheme.outlineVariant.withValues(alpha: 0.3),
//           ),
//         ),
//         child: Row(
//           children: [
//             // Left Action Point Type Icon
//             Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: isEarned
//                     ? Colors.amber.withValues(alpha: 0.15)
//                     : theme.colorScheme.outlineVariant.withValues(alpha: 0.2),
//                 shape: BoxShape.circle,
//               ),
//               child: Icon(
//                 isEarned
//                     ? Icons.add_card_rounded
//                     : Icons.remove_shopping_cart_rounded,
//                 color: isEarned ? Colors.amber[800] : theme.colorScheme.outline,
//                 size: 20,
//               ),
//             ),
//             AppDimensions.gapM,

//             // Central Context Text Blocks
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     activityTitle,
//                     style: theme.textTheme.bodyMedium?.copyWith(
//                       fontWeight: FontWeight.bold,
//                     ),
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                   const SizedBox(height: 2),
//                   Text(
//                     dateString,
//                     style: theme.textTheme.bodySmall?.copyWith(
//                       color: theme.colorScheme.onSurfaceVariant,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             AppDimensions.gapM,

//             // Right Action Numeric Score Point Tag
//             Text(
//               '${isEarned ? "+" : ""}$pointsDelta pts',
//               style: theme.textTheme.bodyLarge?.copyWith(
//                 fontWeight: FontWeight.bold,
//                 color: isEarned ? Colors.green : theme.colorScheme.error,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/extensions/build_context_extensions.dart'; // Imported context layer shortcuts

class RewardHistoryTile extends StatelessWidget {
  final String activityTitle;
  final String dateString;
  final int
  pointsDelta; // Positive for earned points, negative for spent points
  final VoidCallback? onTap;

  const RewardHistoryTile({
    super.key,
    required this.activityTitle,
    required this.dateString,
    required this.pointsDelta,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isEarned = pointsDelta > 0;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppDimensions.radiusM),
      child: Container(
        padding: const EdgeInsets.all(AppDimensions.paddingM),
        decoration: BoxDecoration(
          color: context.colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppDimensions.radiusM),
          border: Border.all(
            color: context.colorScheme.outlineVariant.withValues(alpha: 0.3),
          ),
        ),
        child: Row(
          children: [
            // Left Action Point Type Icon
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isEarned
                    ? Colors.amber.withValues(alpha: 0.15)
                    : context.colorScheme.outlineVariant.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(
                isEarned
                    ? Icons.add_card_rounded
                    : Icons.remove_shopping_cart_rounded,
                color: isEarned
                    ? Colors.amber[800]
                    : context.colorScheme.outline,
                size: 20,
              ),
            ),
            AppDimensions.gapM,

            // Central Context Text Blocks
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    activityTitle,
                    style: context.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    dateString,
                    style: context.textTheme.bodySmall?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            AppDimensions.gapM,

            // Right Action Numeric Score Point Tag
            Text(
              '${isEarned ? "+" : ""}$pointsDelta pts',
              style: context.textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: isEarned ? Colors.green : context.colorScheme.error,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
