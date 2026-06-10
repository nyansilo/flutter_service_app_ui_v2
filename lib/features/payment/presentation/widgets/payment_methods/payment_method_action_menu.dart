// import 'package:flutter/material.dart';

// class PaymentMethodActionMenu extends StatelessWidget {
//   final String label;

//   const PaymentMethodActionMenu({super.key, required this.label});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     return PopupMenuButton<String>(
//       icon: Icon(
//         Icons.more_vert_rounded,
//         color: theme.colorScheme.outline,
//         size: 20,
//       ),
//       padding: EdgeInsets.zero,
//       constraints: const BoxConstraints(),
//       onSelected: (value) {
//         if (value == 'delete') {
//           // Fire your standardized Confirmation Dialog Warning framework here
//         }
//       },
//       itemBuilder: (context) => [
//         PopupMenuItem(
//           value: 'set_primary',
//           child: Row(
//             children: [
//               Icon(
//                 Icons.check_circle_outline_rounded,
//                 size: 18,
//                 color: theme.colorScheme.onSurfaceVariant,
//               ),
//               const SizedBox(width: 8),
//               const Text('Set as Primary'),
//             ],
//           ),
//         ),
//         PopupMenuItem(
//           value: 'delete',
//           child: Row(
//             children: [
//               Icon(
//                 Icons.delete_outline_rounded,
//                 size: 18,
//                 color: theme.colorScheme.error,
//               ),
//               const SizedBox(width: 8),
//               Text('Remove', style: TextStyle(color: theme.colorScheme.error)),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart';

class PaymentMethodActionMenu extends StatelessWidget {
  final String label;

  const PaymentMethodActionMenu({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: Icon(
        Icons.more_vert_rounded,
        color: context.colorScheme.outline,
        size: AppDimensions.iconM,
      ),
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(),
      onSelected: (value) {
        if (value == 'delete') {
          // Fire your standardized Confirmation Dialog Warning framework here
        }
      },
      itemBuilder: (context) => [
        PopupMenuItem(
          value: 'set_primary',
          child: Row(
            children: [
              Icon(
                Icons.check_circle_outline_rounded,
                size: AppDimensions.iconS,
                color: context.colorScheme.onSurfaceVariant,
              ),
              AppDimensions.gapHS,
              Text('Set as Primary', style: context.textTheme.bodyMedium),
            ],
          ),
        ),
        PopupMenuItem(
          value: 'delete',
          child: Row(
            children: [
              Icon(
                Icons.delete_outline_rounded,
                size: AppDimensions.iconS,
                color: context.colorScheme.error,
              ),
              AppDimensions.gapHS,
              Text(
                'Remove',
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.error,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
