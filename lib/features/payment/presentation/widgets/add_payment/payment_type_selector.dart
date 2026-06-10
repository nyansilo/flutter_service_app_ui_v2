// import 'package:flutter/material.dart';

// import '../../../../../core/constants/app_dimensions.dart';

// class PaymentTypeSelector extends StatelessWidget {
//   final String selectedType;
//   final ValueChanged<String> onTypeChanged;

//   const PaymentTypeSelector({
//     super.key,
//     required this.selectedType,
//     required this.onTypeChanged,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Row(
//       children: [
//         Expanded(
//           child: _buildSelectorTile(
//             theme: theme,
//             label: 'Credit/Debit Card',
//             icon: Icons.credit_card_rounded,
//             isActive: selectedType == 'card',
//             onTap: () => onTypeChanged('card'),
//           ),
//         ),
//         AppDimensions.gapM,
//         Expanded(
//           child: _buildSelectorTile(
//             theme: theme,
//             label: 'Mobile Money',
//             icon: Icons.phone_android_rounded,
//             isActive: selectedType == 'mobile_money',
//             onTap: () => onTypeChanged('mobile_money'),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildSelectorTile({
//     required ThemeData theme,
//     required String label,
//     required IconData icon,
//     required bool isActive,
//     required VoidCallback onTap,
//   }) {
//     return InkWell(
//       onTap: onTap,
//       borderRadius: BorderRadius.circular(AppDimensions.radiusL),
//       child: Container(
//         padding: const EdgeInsets.symmetric(vertical: AppDimensions.paddingM),
//         decoration: BoxDecoration(
//           color: isActive
//               ? theme.colorScheme.primaryContainer.withValues(alpha: 0.2)
//               : theme.colorScheme.surfaceContainerLow,
//           borderRadius: BorderRadius.circular(AppDimensions.radiusL),
//           border: Border.all(
//             color: isActive
//                 ? theme.colorScheme.primary
//                 : theme.colorScheme.outlineVariant.withValues(alpha: 0.3),
//             width: isActive ? 1.5 : 1.0,
//           ),
//         ),
//         child: Column(
//           children: [
//             Icon(
//               icon,
//               color: isActive
//                   ? theme.colorScheme.primary
//                   : theme.colorScheme.outline,
//               size: 24,
//             ),
//             const SizedBox(height: 6),
//             Text(
//               label,
//               style: theme.textTheme.bodyMedium?.copyWith(
//                 fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
//                 color: isActive
//                     ? theme.colorScheme.onPrimaryContainer
//                     : theme.colorScheme.onSurfaceVariant,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import '../../../../../core/constants/app_dimensions.dart';
// import '../../../../../core/extensions/build_context_extensions.dart';

// class PaymentTypeSelector extends StatelessWidget {
//   final String selectedType;
//   final ValueChanged<String> onTypeChanged;

//   const PaymentTypeSelector({
//     super.key,
//     required this.selectedType,
//     required this.onTypeChanged,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Expanded(
//           child: _buildSelectorTile(
//             context: context,
//             label: 'Credit/Debit Card',
//             icon: Icons.credit_card_rounded,
//             isActive: selectedType == 'card',
//             onTap: () => onTypeChanged('card'),
//           ),
//         ),
//         AppDimensions.gapM,
//         Expanded(
//           child: _buildSelectorTile(
//             context: context,
//             label: 'Mobile Money',
//             icon: Icons.phone_android_rounded,
//             isActive: selectedType == 'mobile_money',
//             onTap: () => onTypeChanged('mobile_money'),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildSelectorTile({
//     required BuildContext context,
//     required String label,
//     required IconData icon,
//     required bool isActive,
//     required VoidCallback onTap,
//   }) {
//     return InkWell(
//       onTap: onTap,
//       borderRadius: BorderRadius.circular(AppDimensions.radiusL),
//       child: Container(
//         padding: const EdgeInsets.symmetric(vertical: AppDimensions.paddingM),
//         decoration: BoxDecoration(
//           color: isActive
//               ? context.colorScheme.primaryContainer.withValues(alpha: 0.2)
//               : context.colorScheme.surfaceContainerLow,
//           borderRadius: BorderRadius.circular(AppDimensions.radiusL),
//           border: Border.all(
//             color: isActive
//                 ? context.colorScheme.primary
//                 : context.colorScheme.outlineVariant.withValues(alpha: 0.3),
//             width: isActive
//                 ? AppDimensions.borderWidthMedium
//                 : AppDimensions.borderWidthThin,
//           ),
//         ),
//         child: Column(
//           children: [
//             Icon(
//               icon,
//               color: isActive
//                   ? context.colorScheme.primary
//                   : context.colorScheme.outline,
//               size: AppDimensions.iconM,
//             ),
//             AppDimensions.gapXXS,
//             Text(
//               label,
//               style: context.textTheme.bodyMedium?.copyWith(
//                 fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
//                 color: isActive
//                     ? context.colorScheme.onPrimaryContainer
//                     : context.colorScheme.onSurfaceVariant,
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
import 'payment_method_tile.dart'; // Import path to the extracted tile

class PaymentTypeSelector extends StatelessWidget {
  final String selectedType;
  final ValueChanged<String> onTypeChanged;

  const PaymentTypeSelector({
    super.key,
    required this.selectedType,
    required this.onTypeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: PaymentMethodTile(
            label: 'Credit/Debit Card',
            icon: Icons.credit_card_rounded,
            isActive: selectedType == 'card',
            onTap: () => onTypeChanged('card'),
          ),
        ),
        AppDimensions.gapM,
        Expanded(
          child: PaymentMethodTile(
            label: 'Mobile Money',
            icon: Icons.phone_android_rounded,
            isActive: selectedType == 'mobile_money',
            onTap: () => onTypeChanged('mobile_money'),
          ),
        ),
      ],
    );
  }
}
