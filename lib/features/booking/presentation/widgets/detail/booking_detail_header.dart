// import 'package:flutter/material.dart';
// import '../../../../../core/constants/app_dimensions.dart';

// class BookingDetailHeader extends StatelessWidget {
//   final String title;
//   final String provider;
//   final String imageUrl;
//   final String statusLabel;
//   final Color statusColor;

//   const BookingDetailHeader({
//     super.key,
//     required this.title,
//     required this.provider,
//     required this.imageUrl,
//     required this.statusLabel,
//     required this.statusColor,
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
//         crossAxisAlignment: CrossAxisAlignment.start,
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
//                       Icons.image_not_supported_outlined,
//                       color: theme.colorScheme.outline,
//                     ),
//                   ),
//           ),
//           AppDimensions.gapM,
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: theme.textTheme.titleSmall?.copyWith(
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 AppDimensions.gapXXS,
//                 Text(
//                   provider,
//                   style: theme.textTheme.bodyMedium?.copyWith(
//                     color: theme.colorScheme.onSurfaceVariant,
//                   ),
//                 ),
//                 AppDimensions.gapSM,
//                 Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: AppDimensions.paddingS,
//                     vertical: AppDimensions.paddingXXS,
//                   ),
//                   decoration: BoxDecoration(
//                     color: statusColor.withValues(
//                       alpha: AppDimensions.containerAlphaLow,
//                     ),
//                     borderRadius: BorderRadius.circular(AppDimensions.radiusS),
//                   ),
//                   child: Text(
//                     statusLabel,
//                     style: theme.textTheme.labelSmall?.copyWith(
//                       color: statusColor,
//                       fontWeight: FontWeight.bold,
//                     ),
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
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart';
import '../../../../../core/widgets/app_image_placeholder.dart';

class BookingDetailHeader extends StatelessWidget {
  final String title;
  final String provider;
  final String imageUrl;
  final String statusLabel;
  final Color statusColor;

  const BookingDetailHeader({
    super.key,
    required this.title,
    required this.provider,
    required this.imageUrl,
    required this.statusLabel,
    required this.statusColor,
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppDimensions.radiusM),
            child: imageUrl.isNotEmpty
                ? Image.network(
                    imageUrl,
                    width: AppDimensions.avatarSizeLarge,
                    height: AppDimensions.avatarSizeLarge,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        const SizedBox(
                          width: AppDimensions.avatarSizeLarge,
                          height: AppDimensions.avatarSizeLarge,
                          child: AppImagePlaceholder(
                            icon: Icons.image_not_supported_outlined,
                          ),
                        ),
                  )
                : const SizedBox(
                    width: AppDimensions.avatarSizeLarge,
                    height: AppDimensions.avatarSizeLarge,
                    child: AppImagePlaceholder(
                      icon: Icons.image_not_supported_outlined,
                    ),
                  ),
          ),
          AppDimensions.gapM,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: context.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                AppDimensions.gapXXS,
                Text(
                  provider,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
                AppDimensions.gapSM,
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.paddingS,
                    vertical: AppDimensions.paddingXXS,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(
                      alpha: AppDimensions.containerAlphaLow,
                    ),
                    borderRadius: BorderRadius.circular(AppDimensions.radiusS),
                  ),
                  child: Text(
                    statusLabel,
                    style: context.textTheme.labelSmall?.copyWith(
                      color: statusColor,
                      fontWeight: FontWeight.bold,
                    ),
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
