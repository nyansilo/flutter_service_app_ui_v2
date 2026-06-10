// import 'package:flutter/material.dart';

// import '../../../../../core/constants/app_dimensions.dart';
// import '../../../../notification/presentation/screens/notification_screen.dart';
// import '../../../../search/presentation/screens/search_screen.dart';

// class HomeHeader extends StatelessWidget {
//   const HomeHeader({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingM),
//       child: Column(
//         children: [
//           Row(
//             children: [
//               CircleAvatar(
//                 radius: AppDimensions.avatarRadiusM,
//                 backgroundColor: theme.colorScheme.primaryContainer,
//                 backgroundImage: const NetworkImage(
//                   'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100&auto=format&fit=crop&q=80',
//                 ),
//               ),
//               AppDimensions.gapM,
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Good morning 👋',
//                       style: theme.textTheme.labelMedium?.copyWith(
//                         color: theme.colorScheme.onSurfaceVariant,
//                       ),
//                     ),
//                     Text(
//                       'Jane Doe',
//                       style: theme.textTheme.titleMedium?.copyWith(
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               InkWell(
//                 onTap: () {},
//                 borderRadius: BorderRadius.circular(AppDimensions.radiusM),
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: AppDimensions.paddingM,
//                     vertical: AppDimensions.paddingS,
//                   ),
//                   decoration: BoxDecoration(
//                     border: Border.all(color: theme.colorScheme.outlineVariant),
//                     borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
//                   ),
//                   child: Row(
//                     children: [
//                       Icon(
//                         Icons.location_on_rounded,
//                         size: AppDimensions.iconS,
//                         color: theme.colorScheme.primary,
//                       ),
//                       AppDimensions.gapXS,
//                       Text(
//                         'Downtown, NY',
//                         style: theme.textTheme.labelMedium?.copyWith(
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       const Icon(
//                         Icons.arrow_drop_down,
//                         size: AppDimensions.iconS,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               AppDimensions.gapS,
//               IconButton.outlined(
//                 onPressed: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => const NotificationScreen(),
//                     ),
//                   );
//                 },
//                 icon: const Badge(
//                   child: Icon(Icons.notifications_none_rounded),
//                 ),
//               ),
//             ],
//           ),
//           AppDimensions.gapL,
//           SearchBar(
//             hintText: 'Search for cleaners, plumbers, handymen...',
//             leading: const Icon(Icons.search_rounded),
//             trailing: [
//               IconButton(
//                 icon: const Icon(Icons.tune_rounded),
//                 onPressed: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => const SearchScreen(),
//                     ),
//                   );
//                 },
//               ),
//             ],
//             elevation: WidgetStateProperty.all(0),
//             backgroundColor: WidgetStateProperty.all(
//               theme.colorScheme.surfaceContainerLow,
//             ),
//             shape: WidgetStateProperty.all(
//               RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(AppDimensions.radiusL),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import '../../../../../core/constants/app_dimensions.dart';
// import '../../../../../core/extensions/build_context_extensions.dart';
// import '../../../../../core/widgets/app_circle_avatar.dart';

// class HomeHeader extends StatelessWidget {
//   final String imageUrl;
//   final String greeting;
//   final String userName;
//   final String locationLabel;
//   final int notificationCount;
//   final VoidCallback? onProfileTap;
//   final VoidCallback? onLocationTap;
//   final VoidCallback? onNotificationTap;
//   final VoidCallback? onSearchTap;
//   final VoidCallback? onFilterTap;

//   const HomeHeader({
//     super.key,
//     required this.imageUrl,
//     required this.greeting,
//     required this.userName,
//     required this.locationLabel,
//     this.notificationCount = 0,
//     this.onProfileTap,
//     this.onLocationTap,
//     this.onNotificationTap,
//     this.onSearchTap,
//     this.onFilterTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingM),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // Upper Row: Profile Info & Location Action Hub
//           Row(
//             children: [
//               GestureDetector(
//                 onTap: onProfileTap,
//                 child: AppCircleAvatar(
//                   imageUrl: imageUrl,
//                   radius: AppDimensions.avatarRadiusM,
//                 ),
//               ),
//               AppDimensions.gapM,
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       greeting,
//                       style: context.textTheme.labelMedium?.copyWith(
//                         color: context.colorScheme.onSurfaceVariant,
//                       ),
//                     ),
//                     Text(
//                       userName,
//                       style: context.textTheme.titleMedium?.copyWith(
//                         fontWeight: FontWeight.bold,
//                       ),
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                   ],
//                 ),
//               ),

//               // Location Picker Terminal Anchor
//               InkWell(
//                 onTap: onLocationTap,
//                 borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: AppDimensions.paddingM,
//                     vertical: AppDimensions.paddingS,
//                   ),
//                   decoration: BoxDecoration(
//                     border: Border.all(
//                       color: context.colorScheme.outlineVariant,
//                     ),
//                     borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
//                   ),
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Icon(
//                         Icons.location_on_rounded,
//                         size: AppDimensions.iconS,
//                         color: context.colorScheme.primary,
//                       ),
//                       AppDimensions.gapXS,
//                       Flexible(
//                         child: Text(
//                           locationLabel,
//                           style: context.textTheme.labelMedium?.copyWith(
//                             fontWeight: FontWeight.bold,
//                           ),
//                           maxLines: 1,
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                       ),
//                       const Icon(
//                         Icons.arrow_drop_down,
//                         size: AppDimensions.iconS,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               if (onNotificationTap != null) ...[
//                 AppDimensions.gapS,
//                 IconButton.outlined(
//                   onPressed: onNotificationTap,
//                   icon: Badge(
//                     isLabelVisible: notificationCount > 0,
//                     label: Text(
//                       notificationCount > 99 ? '99+' : '$notificationCount',
//                     ),
//                     child: const Icon(Icons.notifications_none_rounded),
//                   ),
//                 ),
//               ],
//             ],
//           ),
//           AppDimensions.gapL,

//           // Industrial Pattern: The Home Search Bar functions as a stylized structural button target
//           GestureDetector(
//             onTap: onSearchTap,
//             child: AbsorbPointer(
//               absorbing: onSearchTap != null,
//               child: SearchBar(
//                 hintText: 'Search for cleaners, plumbers, handymen...',
//                 leading: const Icon(Icons.search_rounded),
//                 trailing: onFilterTap != null
//                     ? [
//                         IconButton(
//                           icon: const Icon(Icons.tune_rounded),
//                           onPressed: onFilterTap,
//                         ),
//                       ]
//                     : null,
//                 elevation: WidgetStateProperty.all(0),
//                 backgroundColor: WidgetStateProperty.all(
//                   context.colorScheme.surfaceContainerLow,
//                 ),
//                 shape: WidgetStateProperty.all(
//                   RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(AppDimensions.radiusL),
//                   ),
//                 ),
//               ),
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
import '../../../../../core/widgets/app_circle_avatar.dart';

class HomeHeader extends StatelessWidget {
  final String imageUrl;
  final String locationLabel;
  final int notificationCount;
  final VoidCallback? onProfileTap;
  final VoidCallback? onLocationTap;
  final VoidCallback? onNotificationTap;
  final VoidCallback? onSearchTap;
  final VoidCallback? onFilterTap;

  const HomeHeader({
    super.key,
    required this.imageUrl,
    required this.locationLabel,
    this.notificationCount = 0,
    this.onProfileTap,
    this.onLocationTap,
    this.onNotificationTap,
    this.onSearchTap,
    this.onFilterTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingM),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Upper Row: Profile & Stacked Location Dropdown Hub
          Row(
            children: [
              GestureDetector(
                onTap: onProfileTap,
                child: AppCircleAvatar(
                  imageUrl: imageUrl,
                  radius: AppDimensions.avatarRadiusM,
                ),
              ),
              AppDimensions.gapM,

              // Centralized Location Picker Engine
              Expanded(
                child: InkWell(
                  onTap: onLocationTap,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusS),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Your Location',
                        style: context.textTheme.labelSmall?.copyWith(
                          color: context.colorScheme.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(
                            child: Text(
                              locationLabel,
                              style: context.textTheme.bodyLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Icon(
                            Icons.arrow_drop_down_rounded,
                            color: context.colorScheme.primary,
                            size: AppDimensions.iconM,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // Right-aligned Notifications Anchor
              if (onNotificationTap != null) ...[
                AppDimensions.gapS,
                IconButton.outlined(
                  onPressed: onNotificationTap,
                  icon: Badge(
                    isLabelVisible: notificationCount > 0,
                    label: Text(
                      notificationCount > 99 ? '99+' : '$notificationCount',
                    ),
                    child: const Icon(Icons.notifications_none_rounded),
                  ),
                ),
              ],
            ],
          ),
          AppDimensions.gapL,

          // Structural Search Input Frame Target
          GestureDetector(
            onTap: onSearchTap,
            child: AbsorbPointer(
              absorbing: onSearchTap != null,
              child: SearchBar(
                hintText: 'Search for cleaners, plumbers, handymen...',
                leading: const Icon(Icons.search_rounded),
                trailing: onFilterTap != null
                    ? [
                        IconButton(
                          icon: const Icon(Icons.tune_rounded),
                          onPressed: onFilterTap,
                        ),
                      ]
                    : null,
                elevation: WidgetStateProperty.all(0),
                backgroundColor: WidgetStateProperty.all(
                  context.colorScheme.surfaceContainerLow,
                ),
                shape: WidgetStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppDimensions.radiusL),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
