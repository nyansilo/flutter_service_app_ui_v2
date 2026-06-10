// import 'package:flutter/material.dart';
// import '../../../../../core/constants/app_dimensions.dart';
// import '../../../../../core/extensions/build_context_extensions.dart';
// import '../../../../../core/widgets/app_image_placeholder.dart';

// class BookingCard extends StatelessWidget {
//   final String title;
//   final String provider;
//   final String dateTime;
//   final String price;
//   final String statusLabel;
//   final Color statusColor;
//   final String imageUrl;
//   final VoidCallback onTapDetail;
//   final Widget actionButton;

//   const BookingCard({
//     super.key,
//     required this.title,
//     required this.provider,
//     required this.dateTime,
//     required this.price,
//     required this.statusLabel,
//     required this.statusColor,
//     required this.imageUrl,
//     required this.onTapDetail,
//     required this.actionButton,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: context.colorScheme.surfaceContainerLow,
//         borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
//         border: Border.all(
//           color: context.colorScheme.outlineVariant.withValues(alpha: 0.3),
//         ),
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(AppDimensions.paddingM),
//         child: Column(
//           children: [
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 ClipRRect(
//                   borderRadius: BorderRadius.circular(AppDimensions.radiusM),
//                   child: imageUrl.trim().isNotEmpty
//                       ? Image.network(
//                           imageUrl,
//                           width: AppDimensions.size64,
//                           height: AppDimensions.size64,
//                           fit: BoxFit.cover,
//                           errorBuilder: (context, error, stackTrace) =>
//                               const SizedBox(
//                                 width: AppDimensions.size64,
//                                 height: AppDimensions.size64,
//                                 child: AppImagePlaceholder(
//                                   iconSize: AppDimensions.iconS,
//                                 ),
//                               ),
//                         )
//                       : const SizedBox(
//                           width: AppDimensions.size64,
//                           height: AppDimensions.size64,
//                           child: AppImagePlaceholder(
//                             iconSize: AppDimensions.iconS,
//                           ),
//                         ),
//                 ),
//                 AppDimensions.gapM,
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         title,
//                         style: context.textTheme.titleSmall?.copyWith(
//                           fontWeight: FontWeight.bold,
//                         ),
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                       AppDimensions.gapXXS,
//                       Text(
//                         provider,
//                         style: context.textTheme.bodyMedium?.copyWith(
//                           color: context.colorScheme.onSurfaceVariant,
//                         ),
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                       AppDimensions.gapXS,
//                       Text(
//                         dateTime,
//                         style: context.textTheme.bodySmall?.copyWith(
//                           color: context.colorScheme.primary,
//                           fontWeight: FontWeight.bold,
//                         ),
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                     ],
//                   ),
//                 ),
//                 AppDimensions.gapS,
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.end,
//                   children: [
//                     Text(
//                       price,
//                       style: context.textTheme.bodyMedium?.copyWith(
//                         fontWeight: FontWeight.bold,
//                       ),
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                     AppDimensions.gapXS,
//                     Container(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: AppDimensions.paddingS,
//                         vertical: AppDimensions.paddingXS,
//                       ),
//                       decoration: BoxDecoration(
//                         color: statusColor.withValues(alpha: 0.1),
//                         borderRadius: BorderRadius.circular(
//                           AppDimensions.radiusS,
//                         ),
//                       ),
//                       child: Text(
//                         statusLabel,
//                         style: context.textTheme.labelSmall?.copyWith(
//                           color: statusColor,
//                           fontWeight: FontWeight.bold,
//                         ),
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//             const Padding(
//               padding: EdgeInsets.symmetric(vertical: AppDimensions.paddingM),
//               child: Divider(
//                 height: 1,
//                 thickness: AppDimensions.borderThicknessThin,
//               ),
//             ),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Expanded(
//                   child: GestureDetector(
//                     onTap: onTapDetail,
//                     behavior: HitTestBehavior.opaque,
//                     child: Text(
//                       'view details',
//                       style: context.textTheme.bodySmall?.copyWith(
//                         color: context.colorScheme.outline,
//                       ),
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                   ),
//                 ),
//                 AppDimensions.gapS,
//                 Flexible(flex: 2, child: actionButton),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart';
import '../../../../../core/widgets/app_image_placeholder.dart';

class BookingCard extends StatelessWidget {
  final String title;
  final String provider;
  final String dateTime;
  final String price;
  final String statusLabel;
  final Color statusColor;
  final String imageUrl;
  final VoidCallback onTapDetail;
  final Widget actionButton;

  const BookingCard({
    super.key,
    required this.title,
    required this.provider,
    required this.dateTime,
    required this.price,
    required this.statusLabel,
    required this.statusColor,
    required this.imageUrl,
    required this.onTapDetail,
    required this.actionButton,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
        border: Border.all(
          color: context.colorScheme.outlineVariant.withValues(alpha: 0.3),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingM),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Bound Profile Image / Atomic State Placeholder Frame
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                  child: imageUrl.trim().isNotEmpty
                      ? Image.network(
                          imageUrl,
                          width: AppDimensions.size64,
                          height: AppDimensions.size64,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              const SizedBox(
                                width: AppDimensions.size64,
                                height: AppDimensions.size64,
                                child: AppImagePlaceholder(
                                  iconSize: AppDimensions.iconS,
                                ),
                              ),
                        )
                      : const SizedBox(
                          width: AppDimensions.size64,
                          height: AppDimensions.size64,
                          child: AppImagePlaceholder(
                            iconSize: AppDimensions.iconS,
                          ),
                        ),
                ),
                AppDimensions.gapM,

                // Primary Core Content Descriptor Fields
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: context.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      AppDimensions.gapXXS,
                      Text(
                        provider,
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: context.colorScheme.onSurfaceVariant,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      AppDimensions.gapXS,
                      Text(
                        dateTime,
                        style: context.textTheme.bodySmall?.copyWith(
                          color: context.colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                AppDimensions.gapS,

                // Status Invariant Metrics Stack Segment
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      price,
                      style: context.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    AppDimensions.gapXS,
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppDimensions.paddingS,
                        vertical: AppDimensions.paddingXS,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusS,
                        ),
                      ),
                      child: Text(
                        statusLabel,
                        style: context.textTheme.labelSmall?.copyWith(
                          color: statusColor,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            // Linear Layout Structural Demarcation Bar
            const Padding(
              padding: EdgeInsets.symmetric(vertical: AppDimensions.paddingM),
              child: Divider(
                height: 1,
                thickness: AppDimensions.borderThicknessThin,
              ),
            ),

            // Interaction Call-To-Action Element Footer Layout Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: onTapDetail,
                    behavior: HitTestBehavior.opaque,
                    child: Text(
                      'view details',
                      style: context.textTheme.bodySmall?.copyWith(
                        color: context.colorScheme.outline,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                AppDimensions.gapS,
                Flexible(flex: 2, child: actionButton),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
