// import 'package:flutter/material.dart';

// class TrackingMapView extends StatelessWidget {
//   const TrackingMapView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Container(
//       color: theme.colorScheme.surfaceContainerLow,
//       child: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(
//               Icons.map_rounded,
//               size: 64,
//               color: theme.colorScheme.outline.withValues(alpha: 0.4),
//             ),
//             const SizedBox(height: 12),
//             Text(
//               'Google Maps Integration Layer',
//               style: theme.textTheme.bodyMedium?.copyWith(
//                 color: theme.colorScheme.outline,
//                 fontWeight: FontWeight.w500,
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
import '../../../../core/extensions/build_context_extensions.dart';

class TrackingMapView extends StatelessWidget {
  const TrackingMapView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.colorScheme.surfaceContainerLow,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.map_rounded,
              size:
                  64, // Retained explicit display scale for placeholder presentation
              color: context.colorScheme.outline.withValues(alpha: 0.4),
            ),
            AppDimensions.gapS,
            Text(
              'Google Maps Integration Layer',
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.outline,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
