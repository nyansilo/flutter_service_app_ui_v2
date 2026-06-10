// import 'package:flutter/material.dart';

// import '../../../../../core/constants/app_dimensions.dart';

// class PrimaryPaymentBadge extends StatelessWidget {
//   const PrimaryPaymentBadge({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//       decoration: BoxDecoration(
//         color: theme.colorScheme.primary,
//         borderRadius: BorderRadius.circular(AppDimensions.radiusXS),
//       ),
//       child: Text(
//         'PRIMARY',
//         style: theme.textTheme.labelSmall?.copyWith(
//           color: theme.colorScheme.onPrimary,
//           fontWeight: FontWeight.bold,
//           fontSize: 8,
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart';

class PrimaryPaymentBadge extends StatelessWidget {
  const PrimaryPaymentBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingXS,
        vertical: AppDimensions.paddingXXS,
      ),
      decoration: BoxDecoration(
        color: context.colorScheme.primary,
        borderRadius: BorderRadius.circular(AppDimensions.radiusXS),
      ),
      child: Text(
        'PRIMARY',
        style: context.textTheme.labelSmall?.copyWith(
          color: context.colorScheme.onPrimary,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
