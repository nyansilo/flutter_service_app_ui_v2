// import 'package:flutter/material.dart';
// import '../../../../../../core/constants/app_dimensions.dart';
// import '../../../../../../core/extensions/build_context_extensions.dart';
// import '../../../../../../core/widgets/app_price_action_button_row.dart';

// class HomeRecommendedCard extends StatelessWidget {
//   final Map<String, dynamic> service;
//   final VoidCallback onBookTap;
//   final VoidCallback onCardTap;

//   const HomeRecommendedCard({
//     super.key,
//     required this.service,
//     required this.onBookTap,
//     required this.onCardTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: AppDimensions.paddingM),
//       decoration: BoxDecoration(
//         color: context.colorScheme.surfaceContainerHigh,
//         borderRadius: BorderRadius.circular(AppDimensions.radiusL),
//         border: Border.all(
//           color: context.colorScheme.outlineVariant.withValues(alpha: 0.5),
//         ),
//       ),
//       clipBehavior: Clip.antiAlias,
//       child: InkWell(
//         onTap: onCardTap,
//         borderRadius: BorderRadius.circular(AppDimensions.radiusL),
//         child: IntrinsicHeight(
//           child: Row(
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: [
//               // 1. LEFT SIDE: Full-bleed Responsive Image (Takes 30% of card width)
//               Expanded(
//                 flex: 3,
//                 child: Image.network(
//                   ((service['imageUrl'] ?? service['image']) as String?) ?? '',
//                   fit: BoxFit.cover,
//                   errorBuilder: (context, error, stackTrace) {
//                     return Container(
//                       color: context.colorScheme.surfaceContainer,
//                       child: Icon(
//                         Icons.image_not_supported_rounded,
//                         color: context.colorScheme.outlineVariant,
//                       ),
//                     );
//                   },
//                 ),
//               ),

//               // 2. RIGHT SIDE: Metadata Content (Takes 70% of card width)
//               Expanded(
//                 flex: 7,
//                 child: Padding(
//                   // FIX 1: We reduce the bottom padding slightly (from paddingM to paddingS)
//                   // to eliminate excess dead space below the price button row.
//                   padding: const EdgeInsets.fromLTRB(
//                     AppDimensions.paddingM,
//                     AppDimensions.paddingM,
//                     AppDimensions.paddingM,
//                     AppDimensions.paddingS,
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     // FIX 2: Change alignment to .start so everything packs together tightly
//                     // from the top down instead of stretching or floating in the center.
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Container(
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: AppDimensions.paddingS,
//                               vertical: AppDimensions.paddingXXS,
//                             ),
//                             decoration: BoxDecoration(
//                               color: context.colorScheme.primary.withValues(
//                                 alpha: 0.1,
//                               ),
//                               borderRadius: BorderRadius.circular(
//                                 AppDimensions.radiusS,
//                               ),
//                             ),
//                             child: Text(
//                               (service['category'] as String?) ?? '',
//                               style: context.textTheme.labelSmall?.copyWith(
//                                 color: context.colorScheme.primary,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ),
//                           Text(
//                             (service['duration'] as String?) ?? '',
//                             style: context.textTheme.labelMedium?.copyWith(
//                               color: context.colorScheme.onSurfaceVariant,
//                             ),
//                           ),
//                         ],
//                       ),
//                       AppDimensions.gapXS,
//                       Text(
//                         (service['title'] as String?) ?? '',
//                         style: context.textTheme.titleMedium?.copyWith(
//                           fontWeight: FontWeight.w600,
//                         ),
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                       // FIX 3: Controlled layout gap before the action button row
//                       AppDimensions.gapXS,
//                       AppPriceActionButtonRow(
//                         price: (service['price'] as String?) ?? '',
//                         isInstantTrack:
//                             (service['isInstant'] as bool?) ?? false,
//                         onBookTap: onBookTap,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../../../../core/constants/app_dimensions.dart';
import '../../../../../../core/extensions/build_context_extensions.dart';
import '../../../../../../core/widgets/app_image_placeholder.dart'; // Import your new reusable component
import '../../../../../../core/widgets/app_price_action_button_row.dart';

class HomeRecommendedCard extends StatelessWidget {
  final Map<String, dynamic> service;
  final VoidCallback onBookTap;
  final VoidCallback onCardTap;

  const HomeRecommendedCard({
    super.key,
    required this.service,
    required this.onBookTap,
    required this.onCardTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppDimensions.paddingM),
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
        border: Border.all(
          color: context.colorScheme.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onCardTap,
        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 1. LEFT SIDE: Full-bleed Responsive Image (Takes 30% of card width)
              Expanded(
                flex: 3,
                child: Image.network(
                  ((service['imageUrl'] ?? service['image']) as String?) ?? '',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    // Refactored into a reusable widget
                    return const AppImagePlaceholder();
                  },
                ),
              ),

              // 2. RIGHT SIDE: Metadata Content (Takes 70% of card width)
              Expanded(
                flex: 7,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppDimensions.paddingM,
                    AppDimensions.paddingM,
                    AppDimensions.paddingM,
                    AppDimensions.paddingS,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppDimensions.paddingS,
                              vertical: AppDimensions.paddingXXS,
                            ),
                            decoration: BoxDecoration(
                              color: context.colorScheme.primary.withValues(
                                alpha: 0.1,
                              ),
                              borderRadius: BorderRadius.circular(
                                AppDimensions.radiusS,
                              ),
                            ),
                            child: Text(
                              (service['category'] as String?) ?? '',
                              style: context.textTheme.labelSmall?.copyWith(
                                color: context.colorScheme.primary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Text(
                            (service['duration'] as String?) ?? '',
                            style: context.textTheme.labelMedium?.copyWith(
                              color: context.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                      AppDimensions.gapXS,
                      Text(
                        (service['title'] as String?) ?? '',
                        style: context.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      AppDimensions.gapXS,
                      AppPriceActionButtonRow(
                        price: (service['price'] as String?) ?? '',
                        isInstantTrack:
                            (service['isInstant'] as bool?) ?? false,
                        onBookTap: onBookTap,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
