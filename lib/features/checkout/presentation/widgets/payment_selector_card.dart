// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';

// class PaymentSelectorCard extends StatelessWidget {
//   final String methodId;
//   final String label;
//   final IconData icon;
//   final String selectedMethodId;
//   final ValueChanged<String> onSelect;

//   const PaymentSelectorCard({
//     super.key,
//     required this.methodId,
//     required this.label,
//     required this.icon,
//     required this.selectedMethodId,
//     required this.onSelect,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final bool isSelected = methodId == selectedMethodId;

//     return InkWell(
//       onTap: () => onSelect(methodId),
//       borderRadius: BorderRadius.circular(AppDimensions.radiusL),
//       child: Container(
//         padding: const EdgeInsets.all(AppDimensions.paddingM),
//         decoration: BoxDecoration(
//           color: isSelected
//               ? theme.colorScheme.primaryContainer.withValues(
//                   alpha: AppDimensions.containerAlphaLow,
//                 )
//               : theme.colorScheme.surfaceContainerLow,
//           borderRadius: BorderRadius.circular(AppDimensions.radiusL),
//           border: Border.all(
//             color: isSelected
//                 ? theme.colorScheme.primary
//                 : theme.colorScheme.outlineVariant.withValues(
//                     alpha: AppDimensions.borderAlphaMuted,
//                   ),
//             width: isSelected
//                 ? AppDimensions.borderWidthMedium
//                 : AppDimensions.borderWidthThin,
//           ),
//         ),
//         child: Row(
//           children: [
//             Icon(
//               icon,
//               color: isSelected
//                   ? theme.colorScheme.primary
//                   : theme.colorScheme.onSurfaceVariant,
//               size: AppDimensions.iconL,
//             ),
//             AppDimensions.gapM,
//             Expanded(
//               child: Text(
//                 label,
//                 style: theme.textTheme.bodyMedium?.copyWith(
//                   fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//                   color: isSelected
//                       ? theme.colorScheme.onPrimaryContainer
//                       : theme.colorScheme.onSurface,
//                 ),
//               ),
//             ),
//             Radio<String>(
//               value: methodId,
//               groupValue: selectedMethodId,
//               onChanged: (val) {
//                 if (val != null) onSelect(val);
//               },
//               activeColor: theme.colorScheme.primary,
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

class PaymentSelectorCard extends StatelessWidget {
  final String methodId;
  final String label;
  final IconData icon;
  final String selectedMethodId;
  final ValueChanged<String> onSelect;

  const PaymentSelectorCard({
    super.key,
    required this.methodId,
    required this.label,
    required this.icon,
    required this.selectedMethodId,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final bool isSelected = methodId == selectedMethodId;

    return InkWell(
      onTap: () => onSelect(methodId),
      borderRadius: BorderRadius.circular(AppDimensions.radiusL),
      child: Container(
        padding: const EdgeInsets.all(AppDimensions.paddingM),
        decoration: BoxDecoration(
          color: isSelected
              ? context.colorScheme.primaryContainer.withValues(
                  alpha: AppDimensions.containerAlphaLow,
                )
              : context.colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppDimensions.radiusL),
          border: Border.all(
            color: isSelected
                ? context.colorScheme.primary
                : context.colorScheme.outlineVariant.withValues(
                    alpha: AppDimensions.borderAlphaMuted,
                  ),
            width: isSelected
                ? AppDimensions.borderWidthMedium
                : AppDimensions.borderWidthThin,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected
                  ? context.colorScheme.primary
                  : context.colorScheme.onSurfaceVariant,
              size: AppDimensions.iconL,
            ),
            AppDimensions.gapM,
            Expanded(
              child: Text(
                label,
                style: context.textTheme.bodyMedium?.copyWith(
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: isSelected
                      ? context.colorScheme.onPrimaryContainer
                      : context.colorScheme.onSurface,
                ),
              ),
            ),
            // Fix: Omit deprecated parameters; selection is driven implicitly by the RadioGroup ancestor
            Radio<String>(
              value: methodId,
              activeColor: context.colorScheme.primary,
            ),
          ],
        ),
      ),
    );
  }
}
