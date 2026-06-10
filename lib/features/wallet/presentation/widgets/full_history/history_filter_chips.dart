// import 'package:flutter/material.dart';
// import '../../../../../core/constants/app_dimensions.dart';

// enum TransactionFilterType { all, credits, debits }

// class HistoryFilterChips extends StatelessWidget {
//   final TransactionFilterType selectedFilter;
//   final ValueChanged<TransactionFilterType> onFilterChanged;

//   const HistoryFilterChips({
//     super.key,
//     required this.selectedFilter,
//     required this.onFilterChanged,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return SingleChildScrollView(
//       scrollDirection: Axis.horizontal,
//       physics: const ClampingScrollPhysics(),
//       padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingM),
//       child: Row(
//         children: TransactionFilterType.values.map((type) {
//           final isSelected = selectedFilter == type;

//           String label;
//           IconData icon;
//           switch (type) {
//             case TransactionFilterType.all:
//               label = 'All Transactions';
//               icon = Icons.receipt_long_rounded;
//               break;
//             case TransactionFilterType.credits:
//               label = 'Inflow / Top-ups';
//               icon = Icons.arrow_downward_rounded;
//               break;
//             case TransactionFilterType.debits:
//               label = 'Outflow / Debits';
//               icon = Icons.arrow_upward_rounded;
//               break;
//           }

//           return Padding(
//             padding: const EdgeInsets.only(right: AppDimensions.paddingS),
//             child: ChoiceChip(
//               avatar: Icon(
//                 icon,
//                 size: AppDimensions.iconXS,
//                 color: isSelected
//                     ? theme.colorScheme.onPrimaryContainer
//                     : theme.colorScheme.onSurfaceVariant,
//               ),
//               label: Text(label),
//               selected: isSelected,
//               onSelected: (_) => onFilterChanged(type),
//               selectedColor: theme.colorScheme.primaryContainer,
//               labelStyle: TextStyle(
//                 color: isSelected
//                     ? theme.colorScheme.onPrimaryContainer
//                     : theme.colorScheme.onSurface,
//                 fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//               ),
//             ),
//           );
//         }).toList(),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart'; // Imported context layer shortcuts

enum TransactionFilterType { all, credits, debits }

class HistoryFilterChips extends StatelessWidget {
  final TransactionFilterType selectedFilter;
  final ValueChanged<TransactionFilterType> onFilterChanged;

  const HistoryFilterChips({
    super.key,
    required this.selectedFilter,
    required this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const ClampingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingM),
      child: Row(
        children: TransactionFilterType.values.map((type) {
          final isSelected = selectedFilter == type;

          String label;
          IconData icon;
          switch (type) {
            case TransactionFilterType.all:
              label = 'All Transactions';
              icon = Icons.receipt_long_rounded;
              break;
            case TransactionFilterType.credits:
              label = 'Inflow / Top-ups';
              icon = Icons.arrow_downward_rounded;
              break;
            case TransactionFilterType.debits:
              label = 'Outflow / Debits';
              icon = Icons.arrow_upward_rounded;
              break;
          }

          return Padding(
            padding: const EdgeInsets.only(right: AppDimensions.paddingS),
            child: ChoiceChip(
              avatar: Icon(
                icon,
                size: AppDimensions.iconXS,
                color: isSelected
                    ? context.colorScheme.onPrimaryContainer
                    : context.colorScheme.onSurfaceVariant,
              ),
              label: Text(label),
              selected: isSelected,
              onSelected: (_) => onFilterChanged(type),
              selectedColor: context.colorScheme.primaryContainer,
              labelStyle: TextStyle(
                color: isSelected
                    ? context.colorScheme.onPrimaryContainer
                    : context.colorScheme.onSurface,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
