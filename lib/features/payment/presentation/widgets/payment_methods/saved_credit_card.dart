// import 'package:flutter/material.dart';

// import '../../../../../core/constants/app_dimensions.dart';
// import 'payment_method_action_menu.dart';
// import 'primary_payment_badge.dart';

// class SavedCreditCardCard extends StatelessWidget {
//   final String cardBrand;
//   final String maskedNumber;
//   final String expiryDate;
//   final bool isDefault;

//   const SavedCreditCardCard({
//     super.key,
//     required this.cardBrand,
//     required this.maskedNumber,
//     required this.expiryDate,
//     required this.isDefault,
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
//             padding: const EdgeInsets.all(10),
//             decoration: BoxDecoration(
//               color: theme.colorScheme.surfaceContainerHigh,
//               borderRadius: BorderRadius.circular(AppDimensions.radiusM),
//             ),
//             child: Icon(
//               Icons.credit_card_rounded,
//               color: theme.colorScheme.primary,
//               size: 22,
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
//                       cardBrand,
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
//                   '$maskedNumber • Exp $expiryDate',
//                   style: theme.textTheme.bodySmall?.copyWith(
//                     color: theme.colorScheme.onSurfaceVariant,
//                     fontFamily: 'monospace',
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           PaymentMethodActionMenu(label: '$cardBrand ($maskedNumber)'),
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

class SavedCreditCardCard extends StatelessWidget {
  final String cardBrand;
  final String maskedNumber;
  final String expiryDate;
  final bool isDefault;

  const SavedCreditCardCard({
    super.key,
    required this.cardBrand,
    required this.maskedNumber,
    required this.expiryDate,
    required this.isDefault,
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
          // Standardized icon container mapped cleanly to design system dimensions
          Container(
            padding: const EdgeInsets.all(AppDimensions.paddingS),
            decoration: BoxDecoration(
              color: context.colorScheme.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(AppDimensions.radiusM),
            ),
            child: Icon(
              Icons.credit_card_rounded,
              color: context.colorScheme.primary,
              size: AppDimensions.iconM,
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
                      cardBrand,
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
                AppDimensions.gapXXS,
                Text(
                  '$maskedNumber • Exp $expiryDate',
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                    fontFamily: 'monospace',
                  ),
                ),
              ],
            ),
          ),
          PaymentMethodActionMenu(label: '$cardBrand ($maskedNumber)'),
        ],
      ),
    );
  }
}
