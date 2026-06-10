// import 'package:flutter/material.dart';
// import 'package:service_customer_ui_v2/core/widgets/app_price_action_button_row.dart';
// import '../../../../core/constants/app_dimensions.dart';
// import '../../../../core/extensions/build_context_extensions.dart';

// class ServiceCatalogGridCard extends StatelessWidget {
//   final String title;
//   final String basePrice;
//   final String durationEstimation;
//   final double rating;
//   final String imageUrl;
//   final bool isInstantTrack;
//   final VoidCallback onCardTap;
//   final VoidCallback onBookTap;

//   const ServiceCatalogGridCard({
//     super.key,
//     required this.title,
//     required this.basePrice,
//     required this.durationEstimation,
//     required this.rating,
//     required this.imageUrl,
//     required this.isInstantTrack,
//     required this.onCardTap,
//     required this.onBookTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: context.colorScheme.surfaceContainerHigh,
//         borderRadius: BorderRadius.circular(AppDimensions.radiusL),
//         border: Border.all(
//           color: context.colorScheme.outlineVariant.withValues(alpha: 0.3),
//         ),
//       ),
//       clipBehavior: Clip.antiAlias,
//       child: InkWell(
//         onTap: onCardTap,
//         borderRadius: BorderRadius.circular(AppDimensions.radiusL),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // 1. VISUAL HERO ASSET NODE
//             Stack(
//               children: [
//                 Image.network(
//                   imageUrl,
//                   height: AppDimensions.size110,
//                   width: double.infinity,
//                   fit: BoxFit.cover,
//                 ),
//                 Positioned(
//                   top: AppDimensions.paddingXS,
//                   right: AppDimensions.paddingXS,
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: AppDimensions.paddingXS,
//                       vertical: AppDimensions.paddingXXS,
//                     ),
//                     decoration: BoxDecoration(
//                       color: context.colorScheme.surface.withValues(alpha: 0.9),
//                       borderRadius: BorderRadius.circular(
//                         AppDimensions.radiusXS,
//                       ),
//                     ),
//                     child: Row(
//                       children: [
//                         Icon(
//                           Icons.star_rounded,
//                           color: Colors.amber.shade700,
//                           size: AppDimensions.iconS,
//                         ),
//                         AppDimensions.gapXXS,
//                         Text(
//                           rating.toString(),
//                           style: context.textTheme.labelSmall?.copyWith(
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),

//             // 2. CORE METADATA INFORMATIONAL CONTENT BLOCKS
//             Expanded(
//               child: Padding(
//                 padding: const EdgeInsets.all(AppDimensions.paddingS),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           title,
//                           maxLines: 2,
//                           overflow: TextOverflow.ellipsis,
//                           style: context.textTheme.bodyMedium?.copyWith(
//                             fontWeight: FontWeight.bold,
//                             height: AppDimensions.lineHeightTight,
//                           ),
//                         ),
//                         AppDimensions.gapXXS,
//                         Text(
//                           durationEstimation,
//                           style: context.textTheme.labelSmall?.copyWith(
//                             color: context.colorScheme.outline,
//                           ),
//                         ),
//                       ],
//                     ),

//                     // 3. FINANCIAL METRICS & ACTION ACCESS ROW
//                     AppPriceActionButtonRow(
//                       price: basePrice,
//                       isInstantTrack: isInstantTrack,
//                       onBookTap: onBookTap,
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:service_customer_ui_v2/core/widgets/app_price_action_button_row.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/extensions/build_context_extensions.dart';
// Import your central reusable placeholder widget
import '../../../../core/widgets/app_image_placeholder.dart';

class ServiceCatalogGridCard extends StatelessWidget {
  final String title;
  final String basePrice;
  final String durationEstimation;
  final double rating;
  final String imageUrl;
  final bool isInstantTrack;
  final VoidCallback onCardTap;
  final VoidCallback onBookTap;

  const ServiceCatalogGridCard({
    super.key,
    required this.title,
    required this.basePrice,
    required this.durationEstimation,
    required this.rating,
    required this.imageUrl,
    required this.isInstantTrack,
    required this.onCardTap,
    required this.onBookTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
        border: Border.all(
          color: context.colorScheme.outlineVariant.withValues(alpha: 0.3),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onCardTap,
        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. VISUAL HERO ASSET NODE
            Stack(
              children: [
                SizedBox(
                  height: AppDimensions.size110,
                  width: double.infinity,
                  // If imageUrl is empty, instantly serve the reusable placeholder
                  child: imageUrl.trim().isEmpty
                      ? const AppImagePlaceholder()
                      : Image.network(
                          imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            // Reusable centralized error/offline widget placeholder
                            return const AppImagePlaceholder();
                          },
                        ),
                ),
                Positioned(
                  top: AppDimensions.paddingXS,
                  right: AppDimensions.paddingXS,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppDimensions.paddingXS,
                      vertical: AppDimensions.paddingXXS,
                    ),
                    decoration: BoxDecoration(
                      color: context.colorScheme.surface.withValues(alpha: 0.9),
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusXS,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.star_rounded,
                          color: Colors.amber.shade700,
                          size: AppDimensions.iconS,
                        ),
                        AppDimensions.gapXXS,
                        Text(
                          rating.toString(),
                          style: context.textTheme.labelSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // 2. CORE METADATA INFORMATIONAL CONTENT BLOCKS
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(AppDimensions.paddingS),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: context.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            height: AppDimensions.lineHeightTight,
                          ),
                        ),
                        AppDimensions.gapXXS,
                        Text(
                          durationEstimation,
                          style: context.textTheme.labelSmall?.copyWith(
                            color: context.colorScheme.outline,
                          ),
                        ),
                      ],
                    ),

                    // 3. FINANCIAL METRICS & ACTION ACCESS ROW
                    AppPriceActionButtonRow(
                      price: basePrice,
                      isInstantTrack: isInstantTrack,
                      onBookTap: onBookTap,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
