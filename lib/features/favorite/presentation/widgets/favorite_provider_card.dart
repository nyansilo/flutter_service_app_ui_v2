// import 'package:flutter/material.dart';
// import '../../../core/constants/app_dimensions.dart';

// class FavoriteProviderCard extends StatelessWidget {
//   final String providerName;
//   final String rating;
//   final String mainSpecialty;
//   final String imageUrl;
//   final bool isAvailable;
//   final VoidCallback onBookNow;
//   final VoidCallback onRemoveBookmark;

//   const FavoriteProviderCard({
//     super.key,
//     required this.providerName,
//     required this.rating,
//     required this.mainSpecialty,
//     required this.imageUrl,
//     required this.isAvailable,
//     required this.onBookNow,
//     required this.onRemoveBookmark,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     // Fallback constants using design language if specific small primitives don't exist
//     const double indicatorSize = 14.0;
//     const double badgeBorderSize = 2.0;

//     return Container(
//       padding: const EdgeInsets.all(AppDimensions.paddingM),
//       decoration: BoxDecoration(
//         color: theme.colorScheme.surfaceContainerLow,
//         borderRadius: BorderRadius.circular(AppDimensions.radiusM),
//         border: Border.all(
//           color: theme.colorScheme.outlineVariant.withValues(alpha: 0.3),
//         ),
//       ),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // 1. RESPONSIVE PROFILE IMAGE CONTAINER WITH STATUS INDICATOR
//           Stack(
//             children: [
//               ClipRRect(
//                 borderRadius: BorderRadius.circular(AppDimensions.radiusM),
//                 child: Image.network(
//                   imageUrl,
//                   width: AppDimensions.avatarL,
//                   height: AppDimensions.avatarL,
//                   fit: BoxFit.cover,
//                   errorBuilder: (context, error, stackTrace) => Container(
//                     width: AppDimensions.avatarL,
//                     height: AppDimensions.avatarL,
//                     color: theme.colorScheme.primaryContainer.withValues(
//                       alpha: 0.3,
//                     ),
//                     child: Icon(
//                       Icons.person_rounded,
//                       color: theme.colorScheme.primary,
//                       size: AppDimensions.iconL,
//                     ),
//                   ),
//                 ),
//               ),
//               // Real-time Availability Status Badge Sized to Design Tokens
//               Positioned(
//                 right: AppDimensions.paddingXS,
//                 bottom: AppDimensions.paddingXS,
//                 child: Container(
//                   width: indicatorSize,
//                   height: indicatorSize,
//                   decoration: BoxDecoration(
//                     color: isAvailable
//                         ? Colors.green
//                         : theme.colorScheme.outline,
//                     shape: BoxShape.circle,
//                     border: Border.all(
//                       color: theme.colorScheme.surface,
//                       width: badgeBorderSize,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           AppDimensions.gapM,

//           // 2. FLEXIBLE METADATA COLUMN SEGMENT
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Title Line & Context Dismissal Control Tray
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Expanded(
//                       child: Text(
//                         providerName,
//                         style: theme.textTheme.bodyLarge?.copyWith(
//                           fontWeight: FontWeight.bold,
//                         ),
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                     ),
//                     AppDimensions.gapS,
//                     IconButton(
//                       icon: const Icon(
//                         Icons.bookmark_remove_rounded,
//                         color: Colors.red,
//                       ),
//                       iconSize: AppDimensions.iconM,
//                       padding: EdgeInsets.zero,
//                       constraints: const BoxConstraints(),
//                       onPressed: onRemoveBookmark,
//                       tooltip: 'Remove Bookmark',
//                     ),
//                   ],
//                 ),

//                 // Specialty Descriptor Text
//                 Text(
//                   mainSpecialty,
//                   style: theme.textTheme.bodyMedium?.copyWith(
//                     color: theme.colorScheme.onSurfaceVariant,
//                   ),
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//                 AppDimensions.gapS,

//                 // 3. ADAPTIVE METRIC TAG TRAY (CRITICAL FOR RESPONSIVE DESIGN)
//                 // Using Wrap instead of Row stops UI breaking when system font sizes scale up.
//                 Wrap(
//                   spacing: AppDimensions
//                       .paddingM, // Horizontal spacing between elements
//                   runSpacing: AppDimensions
//                       .paddingXS, // Vertical spacing if layout wraps
//                   crossAxisAlignment: WrapCrossAlignment.center,
//                   children: [
//                     // Rating Module
//                     Row(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         const Icon(
//                           Icons.star_rounded,
//                           color: Colors.amber,
//                           size: 16,
//                         ),
//                         const SizedBox(width: 4),
//                         Text(
//                           rating,
//                           style: theme.textTheme.bodySmall?.copyWith(
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ],
//                     ),

//                     // Availability State String Label
//                     Text(
//                       isAvailable ? 'Available Now' : 'Busy',
//                       style: theme.textTheme.bodySmall?.copyWith(
//                         color: isAvailable
//                             ? Colors.green
//                             : theme.colorScheme.outline,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';

// class FavoriteProviderCard extends StatelessWidget {
//   final String providerName;
//   final String rating;
//   final String mainSpecialty;
//   final String imageUrl;
//   final bool isAvailable;
//   final VoidCallback onBookNow;
//   final VoidCallback onRemoveBookmark;

//   const FavoriteProviderCard({
//     super.key,
//     required this.providerName,
//     required this.rating,
//     required this.mainSpecialty,
//     required this.imageUrl,
//     required this.isAvailable,
//     required this.onBookNow,
//     required this.onRemoveBookmark,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Container(
//       padding: const EdgeInsets.all(AppDimensions.paddingM),
//       decoration: BoxDecoration(
//         color: theme.colorScheme.surfaceContainerLow,
//         borderRadius: BorderRadius.circular(AppDimensions.radiusM),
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
//           // 1. SYSTEM-SIZED PROFILE AVATAR WITH INTEGRATED BADGE
//           Stack(
//             children: [
//               ClipRRect(
//                 borderRadius: BorderRadius.circular(AppDimensions.radiusM),
//                 child: Image.network(
//                   imageUrl,
//                   width: AppDimensions.avatarL, // Sized perfectly to 72.0
//                   height: AppDimensions.avatarL,
//                   fit: BoxFit.cover,
//                   errorBuilder: (context, error, stackTrace) => Container(
//                     width: AppDimensions.avatarL,
//                     height: AppDimensions.avatarL,
//                     color: theme.colorScheme.primaryContainer.withValues(
//                       alpha: AppDimensions.containerAlphaLow,
//                     ),
//                     child: Icon(
//                       Icons.person_rounded,
//                       color: theme.colorScheme.primary,
//                       size: AppDimensions.iconL,
//                     ),
//                   ),
//                 ),
//               ),
//               // Availability Indicator using explicit component metric definitions
//               Positioned(
//                 right: AppDimensions.paddingXXS,
//                 bottom: AppDimensions.paddingXXS,
//                 child: Container(
//                   width: AppDimensions.badgeIconSize, // Sized to 12.0
//                   height: AppDimensions.badgeIconSize,
//                   decoration: BoxDecoration(
//                     color: isAvailable
//                         ? Colors.green
//                         : theme.colorScheme.outline,
//                     shape: BoxShape.circle,
//                     border: Border.all(
//                       color: theme.colorScheme.surface,
//                       width: AppDimensions
//                           .borderWidthMedium, // Clean 1.5 frame line
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           AppDimensions.gapM, // Layout spacer token split
//           // 2. METADATA WRAPPER IN ACTION (MAX VERTICAL COMPRESSION)
//           Expanded(
//             child: Column(
//               mainAxisSize: MainAxisSize.min, // Compresses dead spaces upward
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Clean Single-Line Row for Name and Dismissal Action
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     Expanded(
//                       child: Text(
//                         providerName,
//                         style: theme.textTheme.bodyLarge?.copyWith(
//                           fontWeight: FontWeight.bold,
//                         ),
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                     ),
//                     AppDimensions.gapS,
//                     InkWell(
//                       onTap: onRemoveBookmark,
//                       borderRadius: BorderRadius.circular(
//                         AppDimensions.radiusXS,
//                       ),
//                       child: Padding(
//                         padding: const EdgeInsets.all(AppDimensions.paddingXXS),
//                         child: Icon(
//                           Icons.bookmark_remove_rounded,
//                           color: Colors.red,
//                           size: AppDimensions.iconM, // Verified 20.0px token
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),

//                 // Specialty descriptor directly flush against the row boundary
//                 Text(
//                   mainSpecialty,
//                   style: theme.textTheme.bodyMedium?.copyWith(
//                     color: theme.colorScheme.onSurfaceVariant,
//                   ),
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//                 AppDimensions.gapS,

//                 // 3. RESPONSIVE RUNTIME LAYOUT FLOW WRAPPER
//                 Wrap(
//                   spacing: AppDimensions.paddingM,
//                   runSpacing: AppDimensions.paddingS,
//                   crossAxisAlignment: WrapCrossAlignment.center,
//                   children: [
//                     // Dynamic Rating Module
//                     Row(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         const Icon(
//                           Icons.star_rounded,
//                           color: Colors.amber,
//                           size: AppDimensions
//                               .iconS, // Perfectly scaled 16.0px icon
//                         ),
//                         const SizedBox(width: AppDimensions.paddingXS),
//                         Text(
//                           rating,
//                           style: theme.textTheme.bodySmall?.copyWith(
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ],
//                     ),

//                     // Live Status Info Tag String
//                     Text(
//                       isAvailable ? 'Available Now' : 'Busy',
//                       style: theme.textTheme.bodySmall?.copyWith(
//                         color: isAvailable
//                             ? Colors.green
//                             : theme.colorScheme.outline,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ],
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
import '../../../../core/extensions/build_context_extensions.dart';
import '../../../../core/widgets/app_image_placeholder.dart';
import 'favorite_toggle_button.dart'; // Adjust path based on your exact widget folder nesting

class FavoriteProviderCard extends StatelessWidget {
  final String providerName;
  final String rating;
  final String mainSpecialty;
  final String imageUrl;
  final bool isAvailable;
  final VoidCallback onBookNow;
  final VoidCallback onRemoveBookmark;

  const FavoriteProviderCard({
    super.key,
    required this.providerName,
    required this.rating,
    required this.mainSpecialty,
    required this.imageUrl,
    required this.isAvailable,
    required this.onBookNow,
    required this.onRemoveBookmark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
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
          // 1. SYSTEM-SIZED PROFILE AVATAR WITH INTEGRATED BADGE
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                child: Image.network(
                  imageUrl,
                  width: AppDimensions.avatarL,
                  height: AppDimensions.avatarL,
                  fit: BoxFit.cover,
                  // Utilizing your standardized image placeholder component for system failures
                  errorBuilder: (context, error, stackTrace) => const SizedBox(
                    width: AppDimensions.avatarL,
                    height: AppDimensions.avatarL,
                    child: AppImagePlaceholder(
                      icon: Icons.person_rounded,
                      iconSize: AppDimensions.iconL,
                    ),
                  ),
                ),
              ),
              // Availability Indicator using explicit component metric definitions
              Positioned(
                right: AppDimensions.paddingXXS,
                bottom: AppDimensions.paddingXXS,
                child: Container(
                  width: AppDimensions.badgeIconSize,
                  height: AppDimensions.badgeIconSize,
                  decoration: BoxDecoration(
                    color: isAvailable
                        ? Colors.green
                        : context.colorScheme.outline,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: context.colorScheme.surface,
                      width: AppDimensions.borderWidthMedium,
                    ),
                  ),
                ),
              ),
            ],
          ),
          AppDimensions.gapM,

          // 2. METADATA WRAPPER IN ACTION (MAX VERTICAL COMPRESSION)
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Clean Single-Line Row for Name and Dismissal Action
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Text(
                        providerName,
                        style: context.textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    AppDimensions.gapS,
                    FavoriteToggleButton(onRemoveBookmark: onRemoveBookmark),
                  ],
                ),

                // Specialty descriptor directly flush against the row boundary
                Text(
                  mainSpecialty,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                AppDimensions.gapS,

                // 3. RESPONSIVE RUNTIME LAYOUT FLOW WRAPPER
                Wrap(
                  spacing: AppDimensions.paddingM,
                  runSpacing: AppDimensions.paddingS,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    // Dynamic Rating Module
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          color: Colors.amber,
                          size: AppDimensions.iconS,
                        ),
                        const SizedBox(width: AppDimensions.paddingXS),
                        Text(
                          rating,
                          style: context.textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    // Live Status Info Tag String
                    Text(
                      isAvailable ? 'Available Now' : 'Busy',
                      style: context.textTheme.bodySmall?.copyWith(
                        color: isAvailable
                            ? Colors.green
                            : context.colorScheme.outline,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
