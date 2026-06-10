// import 'package:flutter/material.dart';

// import '../../../../../core/constants/app_dimensions.dart';
// import 'payment_method_action_menu.dart';
// import 'primary_payment_badge.dart';

// class MobileMoneyAccountCard extends StatelessWidget {
//   final String providerName;
//   final String phoneNumber;
//   final bool isDefault;
//   final Color brandColor;

//   const MobileMoneyAccountCard({
//     super.key,
//     required this.providerName,
//     required this.phoneNumber,
//     required this.isDefault,
//     required this.brandColor,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Container(
//       padding: const EdgeInsets.all(AppDimensions.paddingM),
//       decoration: BoxDecoration(
//         color: theme.colorScheme.surfaceContainerLow,
//         borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
//         border: Border.all(
//           color: isDefault
//               ? theme.colorScheme.primary
//               : theme.colorScheme.outlineVariant.withValues(alpha: 0.3),
//           width: isDefault ? 1.5 : 1.0,
//         ),
//       ),
//       child: Row(
//         children: [
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//             decoration: BoxDecoration(
//               color: brandColor.withValues(alpha: 0.1),
//               borderRadius: BorderRadius.circular(AppDimensions.radiusM),
//             ),
//             child: Text(
//               providerName[0],
//               style: TextStyle(
//                 color: brandColor,
//                 fontWeight: FontWeight.bold,
//                 fontSize: 18,
//               ),
//             ),
//           ),
//           AppDimensions.gapM,
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   children: [
//                     Text(
//                       providerName,
//                       style: theme.textTheme.bodyMedium?.copyWith(
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     if (isDefault) ...[
//                       const SizedBox(width: 8),
//                       const PrimaryPaymentBadge(),
//                     ],
//                   ],
//                 ),
//                 const SizedBox(height: 2),
//                 Text(
//                   phoneNumber,
//                   style: theme.textTheme.bodyMedium?.copyWith(
//                     color: theme.colorScheme.onSurfaceVariant,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           PaymentMethodActionMenu(label: providerName),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart';
import 'payment_method_action_menu.dart';
import 'primary_payment_badge.dart';

class MobileMoneyAccountCard extends StatelessWidget {
  final String providerName;
  final String phoneNumber;
  final bool isDefault;
  final Color brandColor;

  const MobileMoneyAccountCard({
    super.key,
    required this.providerName,
    required this.phoneNumber,
    required this.isDefault,
    required this.brandColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
        border: Border.all(
          color: isDefault
              ? context.colorScheme.primary
              : context.colorScheme.outlineVariant.withValues(alpha: 0.3),
          width: isDefault
              ? AppDimensions.borderWidthMedium
              : AppDimensions.borderWidthThin,
        ),
      ),
      child: Row(
        children: [
          // Dynamic brand avatar utilizing theme typography and responsive tokens
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingSM,
              vertical: AppDimensions.paddingS,
            ),
            decoration: BoxDecoration(
              color: brandColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppDimensions.radiusM),
            ),
            child: Text(
              providerName[0],
              style: context.textTheme.titleMedium?.copyWith(
                color: brandColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          AppDimensions.gapM,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      providerName,
                      style: context.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (isDefault) ...[
                      AppDimensions.gapHS,
                      const PrimaryPaymentBadge(),
                    ],
                  ],
                ),
                AppDimensions.gapHXXS,
                Text(
                  phoneNumber,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          PaymentMethodActionMenu(label: providerName),
        ],
      ),
    );
  }
}
