// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';
// // Reusing your existing status definitions

// class ProviderStatusSheet extends StatelessWidget {
//   final String providerName;
//   final String providerRole;
//   final String providerImageUrl;
//   final String etaMinutes;
//   final String distanceKm;
//   final String currentStatusLabel;

//   const ProviderStatusSheet({
//     super.key,
//     required this.providerName,
//     required this.providerRole,
//     required this.providerImageUrl,
//     required this.etaMinutes,
//     required this.distanceKm,
//     required this.currentStatusLabel,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Container(
//       padding: const EdgeInsets.all(AppDimensions.paddingM),
//       decoration: BoxDecoration(
//         color: theme.colorScheme.surface,
//         borderRadius: const BorderRadius.only(
//           topLeft: Radius.circular(AppDimensions.radiusXL),
//           topRight: Radius.circular(AppDimensions.radiusXL),
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withValues(alpha: 0.08),
//             blurRadius: 16,
//             offset: const Offset(0, -4),
//           ),
//         ],
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Centered subtle handle bar representing pull behavior
//           Center(
//             child: Container(
//               width: 40,
//               height: 4,
//               margin: const EdgeInsets.only(bottom: AppDimensions.paddingM),
//               decoration: BoxDecoration(
//                 color: theme.colorScheme.outlineVariant,
//                 borderRadius: BorderRadius.circular(2),
//               ),
//             ),
//           ),

//           // Row 1: ETA Header and Distance Metadata
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Arriving in $etaMinutes mins',
//                     style: theme.textTheme.headlineSmall?.copyWith(
//                       fontWeight: FontWeight.bold,
//                       color: theme.colorScheme.primary,
//                     ),
//                   ),
//                   const SizedBox(height: 2),
//                   Text(
//                     'Provider is $distanceKm away • $currentStatusLabel',
//                     style: theme.textTheme.bodyMedium?.copyWith(
//                       color: theme.colorScheme.onSurfaceVariant,
//                     ),
//                   ),
//                 ],
//               ),
//               // Simulated active progress circular path indicator
//               const SizedBox(
//                 height: 24,
//                 width: 24,
//                 child: CircularProgressIndicator(strokeWidth: 3),
//               ),
//             ],
//           ),

//           AppDimensions.gapM,
//           Divider(
//             color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
//           ),
//           AppDimensions.gapM,

//           // Row 2: Provider Meta Profile Layout
//           Row(
//             children: [
//               CircleAvatar(
//                 radius: 26,
//                 backgroundImage: NetworkImage(providerImageUrl),
//                 backgroundColor: theme.colorScheme.surfaceContainerLow,
//               ),
//               AppDimensions.gapM,
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       providerName,
//                       style: theme.textTheme.titleMedium?.copyWith(
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const SizedBox(height: 2),
//                     Text(
//                       providerRole,
//                       style: theme.textTheme.bodySmall?.copyWith(
//                         color: theme.colorScheme.outline,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               // Call Communication Action Button
//               IconButton.filledTonal(
//                 icon: const Icon(Icons.phone_in_talk_rounded),
//                 onPressed: () {
//                   // Fire standard phone channel intent hooks natively
//                 },
//               ),
//               AppDimensions.gapS,

//               // Chat Message Communication Action Button
//               IconButton.filledTonal(
//                 icon: const Icon(Icons.chat_bubble_rounded),
//                 onPressed: () {
//                   // Direct navigation routing onto explicit inner P2P message thread
//                 },
//               ),
//             ],
//           ),
//           const SizedBox(height: AppDimensions.paddingS),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/extensions/build_context_extensions.dart'; // Imported context layer shortcuts

class ProviderStatusSheet extends StatelessWidget {
  final String providerName;
  final String providerRole;
  final String providerImageUrl;
  final String etaMinutes;
  final String distanceKm;
  final String currentStatusLabel;

  const ProviderStatusSheet({
    super.key,
    required this.providerName,
    required this.providerRole,
    required this.providerImageUrl,
    required this.etaMinutes,
    required this.distanceKm,
    required this.currentStatusLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      decoration: BoxDecoration(
        color: context.colorScheme.surface,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(AppDimensions.radiusXL),
          topRight: Radius.circular(AppDimensions.radiusXL),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Centered subtle handle bar representing pull behavior
          Center(
            child: Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: AppDimensions.paddingM),
              decoration: BoxDecoration(
                color: context.colorScheme.outlineVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),

          // Row 1: ETA Header and Distance Metadata
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Arriving in $etaMinutes mins',
                    style: context.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: context.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Provider is $distanceKm away • $currentStatusLabel',
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              // Simulated active progress circular path indicator
              const SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(strokeWidth: 3),
              ),
            ],
          ),

          AppDimensions.gapM,
          Divider(
            color: context.colorScheme.outlineVariant.withValues(alpha: 0.5),
          ),
          AppDimensions.gapM,

          // Row 2: Provider Meta Profile Layout
          Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundImage: NetworkImage(providerImageUrl),
                backgroundColor: context.colorScheme.surfaceContainerLow,
              ),
              AppDimensions.gapM,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      providerName,
                      style: context.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      providerRole,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: context.colorScheme.outline,
                      ),
                    ),
                  ],
                ),
              ),

              // Call Communication Action Button
              IconButton.filledTonal(
                icon: const Icon(Icons.phone_in_talk_rounded),
                onPressed: () {
                  // Fire standard phone channel intent hooks natively
                },
              ),
              AppDimensions.gapS,

              // Chat Message Communication Action Button
              IconButton.filledTonal(
                icon: const Icon(Icons.chat_bubble_rounded),
                onPressed: () {
                  // Direct navigation routing onto explicit inner P2P message thread
                },
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.paddingS),
        ],
      ),
    );
  }
}
