// import 'package:flutter/material.dart';
// import '../../../../../core/constants/app_dimensions.dart';

// class BookingPriceBreakdown extends StatelessWidget {
//   final String rawPrice;

//   const BookingPriceBreakdown({super.key, required this.rawPrice});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Container(
//       padding: const EdgeInsets.all(AppDimensions.paddingM),
//       decoration: BoxDecoration(
//         color: theme.colorScheme.surfaceContainerLow,
//         borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
//         border: Border.all(
//           color: theme.colorScheme.outlineVariant.withValues(
//             alpha: AppDimensions.borderAlphaMuted,
//           ),
//           width: AppDimensions.borderWidthThin,
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             'Payment Clearings Escrow Ledger',
//             style: theme.textTheme.titleSmall?.copyWith(
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           AppDimensions.gapM,
//           _buildPriceRow(theme, 'Base Rate Compilation', rawPrice),
//           AppDimensions.gapS,
//           _buildPriceRow(
//             theme,
//             'Ecosystem Trust & Insurance Levy',
//             'TSh 3,500',
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(
//               vertical: AppDimensions.paddingSM,
//             ),
//             child: Divider(
//               height: AppDimensions.borderWidthThin,
//               color: theme.colorScheme.outlineVariant.withValues(
//                 alpha: AppDimensions.borderAlphaSubtle,
//               ),
//             ),
//           ),
//           _buildPriceRow(
//             theme,
//             'Total Confirmed Aggregate',
//             rawPrice,
//             isTotal: true,
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildPriceRow(
//     ThemeData theme,
//     String label,
//     String value, {
//     bool isTotal = false,
//   }) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           label,
//           style: isTotal
//               ? theme.textTheme.bodyMedium?.copyWith(
//                   fontWeight: FontWeight.bold,
//                 )
//               : theme.textTheme.bodyMedium?.copyWith(
//                   color: theme.colorScheme.onSurfaceVariant,
//                 ),
//         ),
//         Text(
//           value,
//           style: theme.textTheme.bodyMedium?.copyWith(
//             fontWeight: FontWeight.bold,
//             color: isTotal
//                 ? theme.colorScheme.primary
//                 : theme.colorScheme.onSurface,
//           ),
//         ),
//       ],
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import '../../../../../core/constants/app_dimensions.dart';
// import '../../../../../core/extensions/build_context_extensions.dart';

// class BookingPriceBreakdown extends StatelessWidget {
//   final String rawPrice;

//   const BookingPriceBreakdown({super.key, required this.rawPrice});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(AppDimensions.paddingM),
//       decoration: BoxDecoration(
//         color: context.colorScheme.surfaceContainerLow,
//         borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
//         border: Border.all(
//           color: context.colorScheme.outlineVariant.withValues(
//             alpha: AppDimensions.borderAlphaMuted,
//           ),
//           width: AppDimensions.borderWidthThin,
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             'Payment Clearings Escrow Ledger',
//             style: context.textTheme.titleSmall?.copyWith(
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           AppDimensions.gapM,
//           _buildPriceRow(context, 'Base Rate Compilation', rawPrice),
//           AppDimensions.gapS,
//           _buildPriceRow(
//             context,
//             'Ecosystem Trust & Insurance Levy',
//             'TSh 3,500',
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(
//               vertical: AppDimensions.paddingSM,
//             ),
//             child: Divider(
//               height: AppDimensions.borderWidthThin,
//               color: context.colorScheme.outlineVariant.withValues(
//                 alpha: AppDimensions.borderAlphaSubtle,
//               ),
//             ),
//           ),
//           _buildPriceRow(
//             context,
//             'Total Confirmed Aggregate',
//             rawPrice,
//             isTotal: true,
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildPriceRow(
//     BuildContext context,
//     String label,
//     String value, {
//     bool isTotal = false,
//   }) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           label,
//           style: isTotal
//               ? context.textTheme.bodyMedium?.copyWith(
//                   fontWeight: FontWeight.bold,
//                 )
//               : context.textTheme.bodyMedium?.copyWith(
//                   color: context.colorScheme.onSurfaceVariant,
//                 ),
//         ),
//         Text(
//           value,
//           style: context.textTheme.bodyMedium?.copyWith(
//             fontWeight: FontWeight.bold,
//             color: isTotal
//                 ? context.colorScheme.primary
//                 : context.colorScheme.onSurface,
//           ),
//         ),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart';
import 'booking_price_row.dart'; // Import the newly extracted component

class BookingPriceBreakdown extends StatelessWidget {
  final String rawPrice;

  const BookingPriceBreakdown({super.key, required this.rawPrice});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
        border: Border.all(
          color: context.colorScheme.outlineVariant.withValues(
            alpha: AppDimensions.borderAlphaMuted,
          ),
          width: AppDimensions.borderWidthThin,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Payment Clearings Escrow Ledger',
            style: context.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          AppDimensions.gapM,

          // 1. Base Cost Compilation Row
          BookingPriceRow(label: 'Base Rate Compilation', value: rawPrice),

          AppDimensions.gapS,

          // 2. Fixed Ecosystem Trust Levy (Optimized with const)
          const BookingPriceRow(
            label: 'Ecosystem Trust & Insurance Levy',
            value: 'TSh 3,500',
          ),

          // Structural Demarcation Section Divider Line
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: AppDimensions.paddingSM,
            ),
            child: Divider(
              height: AppDimensions.borderWidthThin,
              color: context.colorScheme.outlineVariant.withValues(
                alpha: AppDimensions.borderAlphaSubtle,
              ),
            ),
          ),

          // 3. Final Escrow Total Aggregation Row
          BookingPriceRow(
            label: 'Total Confirmed Aggregate',
            value: rawPrice,
            isTotal: true,
          ),
        ],
      ),
    );
  }
}
