// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';

// class CheckoutSummaryCard extends StatelessWidget {
//   final String serviceName;
//   final String providerName;
//   final String imageUrl;
//   final bool isRebook;

//   const CheckoutSummaryCard({
//     super.key,
//     required this.serviceName,
//     required this.providerName,
//     required this.imageUrl,
//     required this.isRebook,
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
//           color: theme.colorScheme.outlineVariant.withValues(
//             alpha: AppDimensions.borderAlphaMuted,
//           ),
//           width: AppDimensions.borderWidthThin,
//         ),
//       ),
//       child: Row(
//         children: [
//           ClipRRect(
//             borderRadius: BorderRadius.circular(AppDimensions.radiusM),
//             child: imageUrl.isNotEmpty
//                 ? Image.network(
//                     imageUrl,
//                     width: AppDimensions.avatarSizeLarge,
//                     height: AppDimensions.avatarSizeLarge,
//                     fit: BoxFit.cover,
//                   )
//                 : Container(
//                     width: AppDimensions.avatarSizeLarge,
//                     height: AppDimensions.avatarSizeLarge,
//                     color: theme.colorScheme.surfaceContainerHigh,
//                     child: Icon(
//                       Icons.handyman_rounded,
//                       color: theme.colorScheme.outline,
//                     ),
//                   ),
//           ),
//           AppDimensions.gapM,
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 if (isRebook)
//                   Container(
//                     margin: const EdgeInsets.only(
//                       bottom: AppDimensions.paddingXS,
//                     ),
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: AppDimensions.paddingS,
//                       vertical: AppDimensions.paddingXXS,
//                     ),
//                     decoration: BoxDecoration(
//                       color: theme.colorScheme.primary.withValues(
//                         alpha: AppDimensions.containerAlphaLow,
//                       ),
//                       borderRadius: BorderRadius.circular(
//                         AppDimensions.radiusXS,
//                       ),
//                     ),
//                     child: Text(
//                       'Fast-Track Rebook Pipeline',
//                       style: theme.textTheme.labelSmall?.copyWith(
//                         color: theme.colorScheme.primary,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 Text(
//                   serviceName,
//                   style: theme.textTheme.titleSmall?.copyWith(
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 AppDimensions.gapXXS,
//                 Text(
//                   providerName,
//                   style: theme.textTheme.bodyMedium?.copyWith(
//                     color: theme.colorScheme.onSurfaceVariant,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/extensions/build_context_extensions.dart'; // Imported context layer shortcuts

class CheckoutSummaryCard extends StatelessWidget {
  final String serviceName;
  final String providerName;
  final String imageUrl;
  final bool isRebook;

  const CheckoutSummaryCard({
    super.key,
    required this.serviceName,
    required this.providerName,
    required this.imageUrl,
    required this.isRebook,
  });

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
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppDimensions.radiusM),
            child: imageUrl.isNotEmpty
                ? Image.network(
                    imageUrl,
                    width: AppDimensions.avatarSizeLarge,
                    height: AppDimensions.avatarSizeLarge,
                    fit: BoxFit.cover,
                  )
                : Container(
                    width: AppDimensions.avatarSizeLarge,
                    height: AppDimensions.avatarSizeLarge,
                    color: context.colorScheme.surfaceContainerHigh,
                    child: Icon(
                      Icons.handyman_rounded,
                      color: context.colorScheme.outline,
                    ),
                  ),
          ),
          AppDimensions.gapM,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (isRebook)
                  Container(
                    margin: const EdgeInsets.only(
                      bottom: AppDimensions.paddingXS,
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppDimensions.paddingS,
                      vertical: AppDimensions.paddingXXS,
                    ),
                    decoration: BoxDecoration(
                      color: context.colorScheme.primary.withValues(
                        alpha: AppDimensions.containerAlphaLow,
                      ),
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusXS,
                      ),
                    ),
                    child: Text(
                      'Fast-Track Rebook Pipeline',
                      style: context.textTheme.labelSmall?.copyWith(
                        color: context.colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                Text(
                  serviceName,
                  style: context.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                AppDimensions.gapXXS,
                Text(
                  providerName,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
