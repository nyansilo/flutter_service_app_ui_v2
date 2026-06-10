// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';
// import '../../../checkouts/auto_checkout_screen.dart';
// import '../../../reviews/screens/add_review_screen.dart';
// import 'booking_card.dart';
// import 'booking_status_tag.dart';
// import 'empty_bookings_view.dart';
// // Import your application checkout pipeline or basket target screen

// class HistoryBookingsTab extends StatelessWidget {
//   const HistoryBookingsTab({super.key});

//   // 2. Add modal helper channel accessible within stateless builds
//   void _openReviewModal(
//     BuildContext context,
//     String provider,
//     String service,
//   ) async {
//     final result = await Navigator.push<Map<String, dynamic>>(
//       context,
//       MaterialPageRoute(
//         builder: (context) =>
//             AddReviewScreen(providerName: provider, serviceTag: service),
//         fullscreenDialog: true,
//       ),
//     );

//     if (result != null && context.mounted) {
//       // Process database sync transactions here
//       debugPrint('Rating captured: ${result['rating']}');
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final historyBookings = [
//       {
//         'service': 'Plumbing Leak Repair',
//         'provider': 'Saidi Plumbers',
//         'image':
//             'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=100&auto=format&fit=crop&q=80',
//         'time': 'May 24, 2026, 11:15 AM',
//         'price': 'TSh 30,000',
//         'status': BookingStatus.completed,
//       },
//       {
//         'service': 'Wall Painting Touchup',
//         'provider': 'Mwanza Decor Partners',
//         'image':
//             'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=100&auto=format&fit=crop&q=80',
//         'time': 'April 12, 2026, 04:00 PM',
//         'price': 'TSh 120,000',
//         'status': BookingStatus.canceled,
//       },
//     ];

//     if (historyBookings.isEmpty) {
//       return EmptyBookingsView(
//         message:
//             'Your past appointment historical records log architecture ledger is empty.',
//         onExploreTap: () {},
//       );
//     }

//     return ListView.builder(
//       padding: const EdgeInsets.all(AppDimensions.paddingM),
//       itemCount: historyBookings.length,
//       itemBuilder: (context, index) {
//         final item = historyBookings[index];
//         return BookingCard(
//           serviceName: item['service'] as String,
//           providerName: item['provider'] as String,
//           providerImageUrl: item['image'] as String,
//           dateTimeString: item['time'] as String,
//           price: item['price'] as String,
//           status: item['status'] as BookingStatus,
//           onMainActionTap: () {
//             // EXECUTE: Re-inject catalog configuration items into checkout pipeline logic
//             Navigator.push(
//               context,
//               MaterialPageRoute(
//                 builder: (context) => AutoCheckoutScreen(
//                   catalogConfiguration: {
//                     'serviceName': item['service'] as String,
//                     'preferredProviderName': item['provider'] as String,
//                     'targetThumbnailUrl': item['image'] as String,
//                     'basePriceQuote': item['price'] as String,
//                     'isFastTrackRebook': true,
//                   },
//                 ),
//               ),
//             );
//           },
//         );
//       },
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import '../../../../../core/constants/app_dimensions.dart';
// import '../../../../checkout/presentation/screens/auto_checkout_screen.dart';
// import '../../../../review/presentation/screens/leave_review_screen.dart';
// import '../../screens/booking_detail_screen.dart';
// import '../booking_status_tag.dart'; // Contains BookingStatus enum definition
// import '../empty_bookings_view.dart';

// class HistoryBookingsTab extends StatelessWidget {
//   const HistoryBookingsTab({super.key});

//   void _openReviewModal(
//     BuildContext context,
//     String provider,
//     String service,
//   ) async {
//     final result = await Navigator.push<Map<String, dynamic>>(
//       context,
//       MaterialPageRoute(
//         builder: (context) =>
//             AddReviewScreen(providerName: provider, serviceTag: service),
//         fullscreenDialog: true,
//       ),
//     );

//     if (result != null && context.mounted) {
//       final int rating = result['rating'] as int;
//       final String comment = result['comment'] as String? ?? '';

//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Review submitted! $rating Stars: "$comment"'),
//           backgroundColor: Colors.green,
//           behavior: SnackBarBehavior.floating,
//         ),
//       );
//     }
//   }

//   void _navigateToDetail(BuildContext context, Map<String, dynamic> data) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => BookingDetailScreen(bookingData: data),
//       ),
//     );
//   }

//   void _navigateToAutoCheckout(
//     BuildContext context,
//     Map<String, dynamic> config,
//   ) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => AutoCheckoutScreen(catalogConfiguration: config),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     // HISTORICAL DATA LEDGER PIPELINE
//     final historyBookings = [
//       {
//         'service': 'Plumbing Leak Repair',
//         'provider': 'Saidi Plumbers',
//         'image':
//             'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150&auto=format&fit=crop&q=80',
//         'time': 'May 24, 2026, 11:15 AM',
//         'price': 'TSh 30,000',
//         'status': BookingStatus.completed,
//         'statusLabel': 'Completed',
//         'statusColor': theme.colorScheme.outline,
//       },
//       {
//         'service': 'Wall Painting Touchup',
//         'provider': 'Mwanza Decor Partners',
//         'image':
//             'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150&auto=format&fit=crop&q=80',
//         'time': 'April 12, 2026, 04:00 PM',
//         'price': 'TSh 120,000',
//         'status': BookingStatus.canceled,
//         'statusLabel': 'Canceled',
//         'statusColor': theme.colorScheme.error,
//       },
//     ];

//     if (historyBookings.isEmpty) {
//       return EmptyBookingsView(
//         message: 'Your past appointment historical records ledger is empty.',
//         onExploreTap: () {},
//       );
//     }

//     return ListView.separated(
//       padding: const EdgeInsets.all(AppDimensions.paddingM),
//       itemCount: historyBookings.length,
//       separatorBuilder: (context, index) => AppDimensions.gapM,
//       itemBuilder: (context, index) {
//         final item = historyBookings[index];

//         // UNPACK CORE METADATA METRICS SAFE CASTS
//         final String title = item['service'] as String;
//         final String provider = item['provider'] as String;
//         final String imageUrl = item['image'] as String;
//         final String dateTime = item['time'] as String;
//         final String price = item['price'] as String;
//         final BookingStatus status = item['status'] as BookingStatus;
//         final String statusLabel = item['statusLabel'] as String;
//         final Color statusColor = item['statusColor'] as Color;

//         final bool isCompleted = status == BookingStatus.completed;

//         // BIND PACKAGED CONFIGURATION MAP FOR DETAIL TRANSMISSION
//         final Map<String, dynamic> packageData = {
//           'service': title,
//           'provider': provider,
//           'time': dateTime,
//           'price': price,
//           'statusLabel': statusLabel,
//           'statusColor': statusColor,
//           'image': imageUrl,
//         };

//         return Container(
//           decoration: BoxDecoration(
//             color: theme.colorScheme.surfaceContainerLow,
//             borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
//             border: Border.all(
//               color: theme.colorScheme.outlineVariant.withValues(alpha: 0.3),
//             ),
//           ),
//           child: Padding(
//             padding: const EdgeInsets.all(AppDimensions.paddingM),
//             child: Column(
//               children: [
//                 // CARD TOP STREAM: IMAGE & METADATA INFRASTRUCTURE
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // PROTECTED NETWORK THUMBNAIL FRAME
//                     ClipRRect(
//                       borderRadius: BorderRadius.circular(
//                         AppDimensions.radiusM,
//                       ),
//                       child: Image.network(
//                         imageUrl,
//                         width: AppDimensions.size64,
//                         height: AppDimensions.size64,
//                         fit: BoxFit.cover,
//                         errorBuilder: (context, error, stackTrace) {
//                           return Container(
//                             width: AppDimensions.size64,
//                             height: AppDimensions.size64,
//                             color: theme.colorScheme.surfaceContainerHigh,
//                             child: Icon(
//                               Icons.image_not_supported_rounded,
//                               color: theme.colorScheme.outlineVariant,
//                               size: AppDimensions.iconS,
//                             ),
//                           );
//                         },
//                       ),
//                     ),
//                     AppDimensions.gapM,

//                     // CENTRAL METADATA COMPOSITE
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             title,
//                             style: theme.textTheme.titleSmall?.copyWith(
//                               fontWeight: FontWeight.bold,
//                             ),
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis,
//                           ),
//                           AppDimensions.gapXXS,
//                           Text(
//                             provider,
//                             style: theme.textTheme.bodyMedium?.copyWith(
//                               color: theme.colorScheme.onSurfaceVariant,
//                             ),
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis,
//                           ),
//                           AppDimensions.gapXS,
//                           Text(
//                             dateTime,
//                             style: theme.textTheme.bodySmall?.copyWith(
//                               color: theme.colorScheme.primary,
//                               fontWeight: FontWeight.bold,
//                             ),
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis,
//                           ),
//                         ],
//                       ),
//                     ),
//                     AppDimensions.gapS,

//                     // RIGHT ALIGNED PIPELINE METRICS
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.end,
//                       children: [
//                         Text(
//                           price,
//                           style: theme.textTheme.bodyMedium?.copyWith(
//                             fontWeight: FontWeight.bold,
//                           ),
//                           maxLines: 1,
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                         AppDimensions.gapXS,
//                         Container(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: AppDimensions.paddingS,
//                             vertical: AppDimensions.paddingXS,
//                           ),
//                           decoration: BoxDecoration(
//                             color: statusColor.withValues(alpha: 0.1),
//                             borderRadius: BorderRadius.circular(
//                               AppDimensions.radiusS,
//                             ),
//                           ),
//                           child: Text(
//                             statusLabel,
//                             style: theme.textTheme.labelSmall?.copyWith(
//                               color: statusColor,
//                               fontWeight: FontWeight.bold,
//                             ),
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//                 const Padding(
//                   padding: EdgeInsets.symmetric(
//                     vertical: AppDimensions.paddingM,
//                   ),
//                   child: Divider(
//                     height: 1,
//                     thickness: AppDimensions.borderThicknessThin,
//                   ),
//                 ),

//                 // CARD BASE INTERACTION FOOTER BAR
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     // VIEW DETAILS LINK TRIGGER WITH EXPANDED PROJECTION
//                     Expanded(
//                       child: GestureDetector(
//                         onTap: () => _navigateToDetail(context, packageData),
//                         behavior: HitTestBehavior.opaque,
//                         child: Text(
//                           'view details',
//                           style: theme.textTheme.bodySmall?.copyWith(
//                             color: theme.colorScheme.outline,
//                           ),
//                           maxLines: 1,
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                       ),
//                     ),
//                     AppDimensions.gapS,

//                     // RESPONSIVE FLUID BUTTON SYSTEM INTERACTION PIPELINE
//                     Flexible(
//                       flex: 3,
//                       child: Wrap(
//                         spacing: AppDimensions.paddingS,
//                         runSpacing: AppDimensions.paddingXS,
//                         alignment: WrapAlignment.end,
//                         crossAxisAlignment: WrapCrossAlignment.center,
//                         children: [
//                           if (isCompleted) ...[
//                             OutlinedButton(
//                               onPressed: () =>
//                                   _openReviewModal(context, provider, title),
//                               style: OutlinedButton.styleFrom(
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: AppDimensions.paddingM,
//                                 ),
//                                 visualDensity: VisualDensity.compact,
//                                 side: BorderSide(
//                                   color: theme.colorScheme.primary,
//                                 ),
//                               ),
//                               child: const Text('Add Review'),
//                             ),
//                           ],
//                           OutlinedButton(
//                             onPressed: () => _navigateToAutoCheckout(context, {
//                               'serviceName': title,
//                               'preferredProviderName': provider,
//                               'targetThumbnailUrl': imageUrl,
//                               'basePriceQuote': price,
//                               'isFastTrackRebook': true,
//                             }),
//                             style: OutlinedButton.styleFrom(
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: AppDimensions.paddingM,
//                               ),
//                               visualDensity: VisualDensity.compact,
//                               backgroundColor: theme.colorScheme.primary,
//                               foregroundColor: theme.colorScheme.onPrimary,
//                             ),
//                             child: const Text('Book Again'),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import '../../../../../core/constants/app_dimensions.dart';
// import '../../../../../core/extensions/build_context_extensions.dart'; // Build Context extensions hook
// import '../../../../checkout/presentation/screens/auto_checkout_screen.dart';
// import '../../../../review/presentation/screens/leave_review_screen.dart';
// import '../../screens/booking_detail_screen.dart';
// import '../booking_status_tag.dart';
// import '../empty_bookings_view.dart';
// import '../shared/booking_card.dart';
// // Import your provided atomic booking component

// class HistoryBookingsTab extends StatelessWidget {
//   const HistoryBookingsTab({super.key});

//   void _openReviewModal(
//     BuildContext context,
//     String provider,
//     String service,
//   ) async {
//     final result = await Navigator.push<Map<String, dynamic>>(
//       context,
//       MaterialPageRoute(
//         builder: (context) =>
//             AddReviewScreen(providerName: provider, serviceTag: service),
//         fullscreenDialog: true,
//       ),
//     );

//     if (result != null && context.mounted) {
//       final int rating = result['rating'] as int;
//       final String comment = result['comment'] as String? ?? '';

//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Review submitted! $rating Stars: "$comment"'),
//           backgroundColor: Colors.green,
//           behavior: SnackBarBehavior.floating,
//         ),
//       );
//     }
//   }

//   void _navigateToDetail(BuildContext context, Map<String, dynamic> data) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => BookingDetailScreen(bookingData: data),
//       ),
//     );
//   }

//   void _navigateToAutoCheckout(
//     BuildContext context,
//     Map<String, dynamic> config,
//   ) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => AutoCheckoutScreen(catalogConfiguration: config),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     // HISTORICAL DATA LEDGER PIPELINE WITH CONTEXT THEME EXTENSIONS
//     final historyBookings = [
//       {
//         'service': 'Plumbing Leak Repair',
//         'provider': 'Saidi Plumbers',
//         'image':
//             'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150&auto=format&fit=crop&q=80',
//         'time': 'May 24, 2026, 11:15 AM',
//         'price': 'TSh 30,000',
//         'status': BookingStatus.completed,
//         'statusLabel': 'Completed',
//         'statusColor': context.colorScheme.outline,
//       },
//       {
//         'service': 'Wall Painting Touchup',
//         'provider': 'Mwanza Decor Partners',
//         'image':
//             'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150&auto=format&fit=crop&q=80',
//         'time': 'April 12, 2026, 04:00 PM',
//         'price': 'TSh 120,000',
//         'status': BookingStatus.canceled,
//         'statusLabel': 'Canceled',
//         'statusColor': context.colorScheme.error,
//       },
//     ];

//     if (historyBookings.isEmpty) {
//       return EmptyBookingsView(
//         message: 'Your past appointment historical records ledger is empty.',
//         onExploreTap: () {},
//       );
//     }

//     return ListView.separated(
//       padding: const EdgeInsets.all(AppDimensions.paddingM),
//       itemCount: historyBookings.length,
//       separatorBuilder: (context, index) => AppDimensions.gapM,
//       itemBuilder: (context, index) {
//         final item = historyBookings[index];

//         // UNPACK CORE METADATA METRICS WITH SAFE CASTS
//         final String title = item['service'] as String;
//         final String provider = item['provider'] as String;
//         final String imageUrl = item['image'] as String;
//         final String dateTime = item['time'] as String;
//         final String price = item['price'] as String;
//         final BookingStatus status = item['status'] as BookingStatus;
//         final String statusLabel = item['statusLabel'] as String;
//         final Color statusColor = item['statusColor'] as Color;

//         final bool isCompleted = status == BookingStatus.completed;

//         // BIND PACKAGED CONFIGURATION MAP FOR DETAIL SCREEN TRANSMISSION
//         final Map<String, dynamic> packageData = {
//           'service': title,
//           'provider': provider,
//           'time': dateTime,
//           'price': price,
//           'statusLabel': statusLabel,
//           'statusColor': statusColor,
//           'image': imageUrl,
//         };

//         return BookingCard(
//           title: title,
//           provider: provider,
//           dateTime: dateTime,
//           price: price,
//           statusLabel: statusLabel,
//           statusColor: statusColor,
//           imageUrl: imageUrl,
//           onTapDetail: () => _navigateToDetail(context, packageData),
//           actionButton: Wrap(
//             spacing: AppDimensions.paddingS,
//             runSpacing: AppDimensions.paddingXS,
//             alignment: WrapAlignment.end,
//             crossAxisAlignment: WrapCrossAlignment.center,
//             children: [
//               if (isCompleted) ...[
//                 OutlinedButton(
//                   onPressed: () => _openReviewModal(context, provider, title),
//                   style: OutlinedButton.styleFrom(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: AppDimensions.paddingM,
//                     ),
//                     visualDensity: VisualDensity.compact,
//                     side: BorderSide(color: context.colorScheme.primary),
//                   ),
//                   child: const Text('Add Review'),
//                 ),
//               ],
//               OutlinedButton(
//                 onPressed: () => _navigateToAutoCheckout(context, {
//                   'serviceName': title,
//                   'preferredProviderName': provider,
//                   'targetThumbnailUrl': imageUrl,
//                   'basePriceQuote': price,
//                   'isFastTrackRebook': true,
//                 }),
//                 style: OutlinedButton.styleFrom(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: AppDimensions.paddingM,
//                   ),
//                   visualDensity: VisualDensity.compact,
//                   backgroundColor: context.colorScheme.primary,
//                   foregroundColor: context.colorScheme.onPrimary,
//                 ),
//                 child: const Text('Book Again'),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart';
import '../../../../checkout/presentation/screens/auto_checkout_screen.dart';
import '../../../../review/presentation/screens/leave_review_screen.dart';
import '../../screens/booking_detail_screen.dart';
import '../booking_status_tag.dart';
import '../shared/booking_card.dart';
import '../../../../../core/widgets/app_empty_state_placeholder.dart';
import '../shimmers/history_bookings_skeleton.dart';

class HistoryBookingsTab extends StatelessWidget {
  final bool isLoading;

  const HistoryBookingsTab({
    super.key,
    this.isLoading = false, // 2. Add it to the constructor with a default value
  });

  void _openReviewModal(
    BuildContext context,
    String provider,
    String service,
  ) async {
    final result = await Navigator.push<Map<String, dynamic>>(
      context,
      MaterialPageRoute(
        builder: (context) =>
            AddReviewScreen(providerName: provider, serviceTag: service),
        fullscreenDialog: true,
      ),
    );

    if (result != null && context.mounted) {
      final int rating = result['rating'] as int;
      final String comment = result['comment'] as String? ?? '';

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Review submitted! $rating Stars: "$comment"'),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void _navigateToDetail(BuildContext context, Map<String, dynamic> data) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BookingDetailScreen(bookingData: data),
      ),
    );
  }

  void _navigateToAutoCheckout(
    BuildContext context,
    Map<String, dynamic> config,
  ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AutoCheckoutScreen(catalogConfiguration: config),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const HistoryBookingsSkeletonList(itemCount: 2);
    }
    final historyBookings = [
      {
        'service': 'Plumbing Leak Repair',
        'provider': 'Saidi Plumbers',
        'image':
            'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150&auto=format&fit=crop&q=80',
        'time': 'May 24, 2026, 11:15 AM',
        'price': 'TSh 30,000',
        'status': BookingStatus.completed,
        'statusLabel': 'Completed',
        'statusColor': context.colorScheme.outline,
      },
      {
        'service': 'Wall Painting Touchup',
        'provider': 'Mwanza Decor Partners',
        'image':
            'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150&auto=format&fit=crop&q=80',
        'time': 'April 12, 2026, 04:00 PM',
        'price': 'TSh 120,000',
        'status': BookingStatus.canceled,
        'statusLabel': 'Canceled',
        'statusColor': context.colorScheme.error,
      },
    ];

    if (historyBookings.isEmpty) {
      return const AppEmptyStatePlaceholder(
        icon: Icons.update_disabled_rounded,
        message: 'Your past appointment historical records ledger is empty.',
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      itemCount: historyBookings.length,
      separatorBuilder: (context, index) => AppDimensions.gapM,
      itemBuilder: (context, index) {
        final item = historyBookings[index];

        final String title = item['service'] as String;
        final String provider = item['provider'] as String;
        final String imageUrl = item['image'] as String;
        final String dateTime = item['time'] as String;
        final String price = item['price'] as String;
        final BookingStatus status = item['status'] as BookingStatus;
        final String statusLabel = item['statusLabel'] as String;
        final Color statusColor = item['statusColor'] as Color;

        final bool isCompleted = status == BookingStatus.completed;

        final Map<String, dynamic> packageData = {
          'service': title,
          'provider': provider,
          'time': dateTime,
          'price': price,
          'statusLabel': statusLabel,
          'statusColor': statusColor,
          'image': imageUrl,
        };

        return BookingCard(
          title: title,
          provider: provider,
          dateTime: dateTime,
          price: price,
          statusLabel: statusLabel,
          statusColor: statusColor,
          imageUrl: imageUrl,
          onTapDetail: () => _navigateToDetail(context, packageData),
          actionButton: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              if (isCompleted) ...[
                OutlinedButton(
                  onPressed: () => _openReviewModal(context, provider, title),
                  style: OutlinedButton.styleFrom(
                    // FIX: Changed horizontal padding from paddingM to paddingS to save width
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppDimensions.paddingS,
                    ),
                    visualDensity: VisualDensity.compact,
                    side: BorderSide(color: context.colorScheme.primary),
                  ),
                  child: const Text('Add Review'),
                ),
                AppDimensions.gapS,
              ],
              OutlinedButton(
                onPressed: () => _navigateToAutoCheckout(context, {
                  'serviceName': title,
                  'preferredProviderName': provider,
                  'targetThumbnailUrl': imageUrl,
                  'basePriceQuote': price,
                  'isFastTrackRebook': true,
                }),
                style: OutlinedButton.styleFrom(
                  // FIX: Changed horizontal padding from paddingM to paddingS to save width
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.paddingS,
                  ),
                  visualDensity: VisualDensity.compact,
                  backgroundColor: context.colorScheme.primary,
                  foregroundColor: context.colorScheme.onPrimary,
                  side: BorderSide.none,
                ),
                child: const Text('Book Again'),
              ),
            ],
          ),
        );
      },
    );
  }
}
