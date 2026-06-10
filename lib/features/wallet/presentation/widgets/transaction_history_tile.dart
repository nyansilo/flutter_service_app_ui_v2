// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';

// class TransactionHistoryTile extends StatelessWidget {
//   final String title;
//   final String transactionId;
//   final String dateString;
//   final String amount;
//   final String status; // 'completed', 'processing', 'failed'
//   final bool isCredit; // true if incoming, false if outgoing payment
//   final VoidCallback onTap;

//   const TransactionHistoryTile({
//     super.key,
//     required this.title,
//     required this.transactionId,
//     required this.dateString,
//     required this.amount,
//     required this.status,
//     required this.isCredit,
//     required this.onTap,
//   });

//   Color _getStatusColor(String status) {
//     switch (status) {
//       case 'completed':
//         return Colors.green;
//       case 'processing':
//         return Colors.orange;
//       case 'failed':
//       default:
//         return Colors.red;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final statusColor = _getStatusColor(status);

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
//             // Transaction Indicator Circle Icon Flow
//             Container(
//               padding: const EdgeInsets.all(10),
//               decoration: BoxDecoration(
//                 color: isCredit
//                     ? Colors.green.withValues(alpha: 0.1)
//                     : theme.colorScheme.primaryContainer.withValues(
//                         alpha: 0.15,
//                       ),
//                 shape: BoxShape.circle,
//               ),
//               child: Icon(
//                 isCredit
//                     ? Icons.arrow_downward_rounded
//                     : Icons.arrow_upward_rounded,
//                 color: isCredit ? Colors.green : theme.colorScheme.primary,
//                 size: 20,
//               ),
//             ),
//             AppDimensions.gapM,

//             // Central Metadata Column Block
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     title,
//                     style: theme.textTheme.bodyLarge?.copyWith(
//                       fontWeight: FontWeight.bold,
//                     ),
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                   const SizedBox(height: 2),
//                   Text(
//                     'ID: $transactionId • $dateString',
//                     style: theme.textTheme.bodySmall?.copyWith(
//                       color: theme.colorScheme.onSurfaceVariant,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             AppDimensions.gapM,

//             // Right-Side Financial Ledger State column
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.end,
//               children: [
//                 Text(
//                   '${isCredit ? "+" : "-"} $amount',
//                   style: theme.textTheme.bodyLarge?.copyWith(
//                     fontWeight: FontWeight.bold,
//                     color: isCredit
//                         ? Colors.green
//                         : theme.colorScheme.onSurface,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 6,
//                     vertical: 2,
//                   ),
//                   decoration: BoxDecoration(
//                     color: statusColor.withValues(alpha: 0.1),
//                     borderRadius: BorderRadius.circular(AppDimensions.radiusS),
//                   ),
//                   child: Text(
//                     status.toUpperCase(),
//                     style: theme.textTheme.labelSmall?.copyWith(
//                       color: statusColor,
//                       fontWeight: FontWeight.bold,
//                       fontSize: 9,
//                     ),
//                   ),
//                 ),
//               ],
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

class TransactionHistoryTile extends StatelessWidget {
  final String title;
  final String transactionId;
  final String dateString;
  final String amount;
  final String status; // 'completed', 'processing', 'failed'
  final bool isCredit; // true if incoming, false if outgoing payment
  final VoidCallback onTap;

  const TransactionHistoryTile({
    super.key,
    required this.title,
    required this.transactionId,
    required this.dateString,
    required this.amount,
    required this.status,
    required this.isCredit,
    required this.onTap,
  });

  Color _getStatusColor(String status) {
    switch (status) {
      case 'completed':
        return Colors.green;
      case 'processing':
        return Colors.orange;
      case 'failed':
      default:
        return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = _getStatusColor(status);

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
            // Transaction Indicator Circle Icon Flow
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: isCredit
                    ? Colors.green.withValues(alpha: 0.1)
                    : context.colorScheme.primaryContainer.withValues(
                        alpha: 0.15,
                      ),
                shape: BoxShape.circle,
              ),
              child: Icon(
                isCredit
                    ? Icons.arrow_downward_rounded
                    : Icons.arrow_upward_rounded,
                color: isCredit ? Colors.green : context.colorScheme.primary,
                size: 20,
              ),
            ),
            AppDimensions.gapM,

            // Central Metadata Column Block
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: context.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'ID: $transactionId • $dateString',
                    style: context.textTheme.bodySmall?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            AppDimensions.gapM,

            // Right-Side Financial Ledger State column
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${isCredit ? "+" : "-"} $amount',
                  style: context.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: isCredit
                        ? Colors.green
                        : context.colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(AppDimensions.radiusS),
                  ),
                  child: Text(
                    status.toUpperCase(),
                    style: context.textTheme.labelSmall?.copyWith(
                      color: statusColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 9,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
