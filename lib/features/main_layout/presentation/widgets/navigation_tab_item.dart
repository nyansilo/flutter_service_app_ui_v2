// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';

// class NavigationTabItem extends StatelessWidget {
//   final IconData icon;
//   final IconData activeIcon;
//   final String label;
//   final bool isSelected;
//   final VoidCallback onTap;

//   const NavigationTabItem({
//     super.key,
//     required this.icon,
//     required this.activeIcon,
//     required this.label,
//     required this.isSelected,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Expanded(
//       child: InkWell(
//         onTap: onTap,
//         borderRadius: BorderRadius.circular(AppDimensions.radiusM),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(
//               isSelected ? activeIcon : icon,
//               color: isSelected
//                   ? theme.colorScheme.primary
//                   : theme.colorScheme.onSurfaceVariant,
//               size: AppDimensions.navIconSize,
//             ),
//             AppDimensions.gapXS,
//             Text(
//               label,
//               style: theme.textTheme.labelSmall?.copyWith(
//                 color: isSelected
//                     ? theme.colorScheme.primary
//                     : theme.colorScheme.onSurfaceVariant,
//                 fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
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

class NavigationTabItem extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const NavigationTabItem({
    super.key,
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isSelected ? activeIcon : icon,
              color: isSelected
                  ? context
                        .colorScheme
                        .primary // Applied context layer lookup
                  : context
                        .colorScheme
                        .onSurfaceVariant, // Applied context layer lookup
              size: AppDimensions.navIconSize,
            ),
            AppDimensions.gapXS,
            Text(
              label,
              style: context.textTheme.labelSmall?.copyWith(
                color: isSelected
                    ? context
                          .colorScheme
                          .primary // Applied context layer lookup
                    : context
                          .colorScheme
                          .onSurfaceVariant, // Applied context layer lookup
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
