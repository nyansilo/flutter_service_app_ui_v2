// import 'package:flutter/material.dart';
// import '../../../../../core/constants/app_dimensions.dart';

// class BookingActionBar extends StatelessWidget {
//   final String statusLabel;

//   const BookingActionBar({super.key, required this.statusLabel});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final bool isCompleted = statusLabel.toLowerCase().contains('complete');
//     final bool isCanceled = statusLabel.toLowerCase().contains('cancel');

//     return Container(
//       padding: const EdgeInsets.all(AppDimensions.paddingM),
//       decoration: BoxDecoration(
//         color: theme.colorScheme.surface,
//         border: Border(
//           top: BorderSide(
//             color: theme.colorScheme.outlineVariant.withValues(
//               alpha: AppDimensions.borderAlphaSubtle,
//             ),
//             width: AppDimensions.borderWidthThin,
//           ),
//         ),
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: OutlinedButton.icon(
//               onPressed: () {},
//               icon: const Icon(Icons.forum_rounded, size: AppDimensions.iconS),
//               label: const Text('Contact Desk'),
//               style: OutlinedButton.styleFrom(
//                 padding: const EdgeInsets.symmetric(
//                   vertical: AppDimensions.paddingM,
//                 ),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(AppDimensions.radiusM),
//                 ),
//               ),
//             ),
//           ),
//           AppDimensions.gapM,
//           Expanded(
//             child: FilledButton(
//               onPressed: () {},
//               style: FilledButton.styleFrom(
//                 backgroundColor: isCanceled ? theme.colorScheme.error : null,
//                 padding: const EdgeInsets.symmetric(
//                   vertical: AppDimensions.paddingM,
//                 ),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(AppDimensions.radiusM),
//                 ),
//               ),
//               child: Text(
//                 isCompleted
//                     ? 'Leave Review'
//                     : isCanceled
//                     ? 'Rebook Order'
//                     : 'Track Progress',
//                 style: theme.textTheme.labelLarge?.copyWith(
//                   fontWeight: FontWeight.bold,
//                   color: isCanceled
//                       ? theme.colorScheme.onError
//                       : theme.colorScheme.onPrimary,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart';

class BookingActionBar extends StatelessWidget {
  final String statusLabel;

  const BookingActionBar({super.key, required this.statusLabel});

  @override
  Widget build(BuildContext context) {
    final bool isCompleted = statusLabel.toLowerCase().contains('complete');
    final bool isCanceled = statusLabel.toLowerCase().contains('cancel');

    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      decoration: BoxDecoration(
        color: context.colorScheme.surface,
        border: Border(
          top: BorderSide(
            color: context.colorScheme.outlineVariant.withValues(
              alpha: AppDimensions.borderAlphaSubtle,
            ),
            width: AppDimensions.borderWidthThin,
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.forum_rounded, size: AppDimensions.iconS),
              label: const Text('Contact Desk'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  vertical: AppDimensions.paddingM,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                ),
              ),
            ),
          ),
          AppDimensions.gapM,
          Expanded(
            child: FilledButton(
              onPressed: () {},
              style: FilledButton.styleFrom(
                backgroundColor: isCanceled ? context.colorScheme.error : null,
                padding: const EdgeInsets.symmetric(
                  vertical: AppDimensions.paddingM,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                ),
              ),
              child: Text(
                isCompleted
                    ? 'Leave Review'
                    : isCanceled
                    ? 'Rebook Order'
                    : 'Track Progress',
                style: context.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: isCanceled
                      ? context.colorScheme.onError
                      : context.colorScheme.onPrimary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
