// import 'package:flutter/material.dart';
// import '../../../../../core/constants/app_dimensions.dart';
// import '../../screens/booking_detail_screen.dart';
// import '../booking_card.dart';
// import '../booking_status_tag.dart';
// import '../empty_bookings_view.dart';

// class ActiveBookingsTab extends StatelessWidget {
//   const ActiveBookingsTab({super.key});

//   @override
//   Widget build(BuildContext context) {
//     // Simulated active records from remote architecture service collections
//     final activeBookings = [
//       {
//         'service': 'Deep Home Cleaning',
//         'provider': 'Alex Cleaners Ltd',
//         'image':
//             'https://images.unsplash.com/photo-1560250097-0b93528c311a?w=100&auto=format&fit=crop&q=80',
//         'time': 'Today, 02:30 PM',
//         'price': 'TSh 75,000',
//         'status': BookingStatus.inProgress,
//       },
//       {
//         'service': 'AC Repair & Gas Topup',
//         'provider': 'John Technical Services',
//         'image':
//             'https://images.unsplash.com/photo-1621905251189-08b45d6a269e?w=100&auto=format&fit=crop&q=80',
//         'time': 'Tomorrow, 09:00 AM',
//         'price': 'TSh 45,000',
//         'status': BookingStatus.confirmed,
//       },
//     ];

//     if (activeBookings.isEmpty) {
//       return EmptyBookingsView(
//         message:
//             'You do not have any active appointments or service dispatches right now.',
//         onExploreTap: () {
//           // Send user to primary catalog landing categories view
//         },
//       );
//     }

//     return ListView.builder(
//       padding: const EdgeInsets.all(AppDimensions.paddingM),
//       itemCount: activeBookings.length,
//       itemBuilder: (context, index) {
//         final item = activeBookings[index];
//         return BookingCard(
//           serviceName: item['service'] as String,
//           providerName: item['provider'] as String,
//           providerImageUrl: item['image'] as String,
//           dateTimeString: item['time'] as String,
//           price: item['price'] as String,
//           status: item['status'] as BookingStatus,
//           onMainActionTap: () {
//             // Push active live map tracking or dispatcher chat system sheet layouts

//             Navigator.push(
//               context,
//               MaterialPageRoute(
//                 builder: (context) => BookingDetailScreen(bookingData: item),
//               ),
//             );
//           },
//         );
//       },
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart';
import '../../screens/booking_detail_screen.dart';
import '../booking_status_tag.dart';
import '../shared/booking_card.dart';

// Assuming AppEmptyStatePlaceholder resides in your core or shared widgets folder
import '../../../../../core/widgets/app_empty_state_placeholder.dart';
import '../shimmers/active_bookings_skeleton.dart';

class ActiveBookingsTab extends StatelessWidget {
  final bool isLoading;

  const ActiveBookingsTab({
    super.key,
    this.isLoading = false, // 2. Add it to the constructor with a default value
  });

  void _navigateToDetail(BuildContext context, Map<String, dynamic> data) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BookingDetailScreen(bookingData: data),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const ActiveBookingsSkeletonList(itemCount: 2);
    }
    // ACTIVE LIVE DATA PIPELINE MAPPED TO DESIGN SYSTEM EXTENSIONS
    final activeBookings = [
      {
        'service': 'Deep Home Cleaning',
        'provider': 'Alex Cleaners Ltd',
        'image':
            'https://images.unsplash.com/photo-1560250097-0b93528c311a?w=150&auto=format&fit=crop&q=80',
        'time': 'Today, 02:30 PM',
        'price': 'TSh 75,000',
        'status': BookingStatus.inProgress,
        'statusLabel': 'In Progress',
        'statusColor': context.colorScheme.primary,
      },
      {
        'service': 'AC Repair & Gas Topup',
        'provider': 'John Technical Services',
        'image':
            'https://images.unsplash.com/photo-1621905251189-08b45d6a269e?w=150&auto=format&fit=crop&q=80',
        'time': 'Tomorrow, 09:00 AM',
        'price': 'TSh 45,000',
        'status': BookingStatus.confirmed,
        'statusLabel': 'Confirmed',
        'statusColor': context.colorScheme.secondary,
      },
    ];

    // UNIFIED ARCHITECTURAL EMPTY STATE RESOLUTION
    if (activeBookings.isEmpty) {
      return const AppEmptyStatePlaceholder(
        icon: Icons.pending_actions_rounded,
        message:
            'You do not have any active appointments or service dispatches right now.',
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      itemCount: activeBookings.length,
      separatorBuilder: (context, index) => AppDimensions.gapM,
      itemBuilder: (context, index) {
        final item = activeBookings[index];

        // SAFE CASTING FROM THE COMPOSITE DATA LAYER
        final String title = item['service'] as String;
        final String provider = item['provider'] as String;
        final String imageUrl = item['image'] as String;
        final String dateTime = item['time'] as String;
        final String price = item['price'] as String;
        final String statusLabel = item['statusLabel'] as String;
        final Color statusColor = item['statusColor'] as Color;

        return BookingCard(
          title: title,
          provider: provider,
          dateTime: dateTime,
          price: price,
          statusLabel: statusLabel,
          statusColor: statusColor,
          imageUrl: imageUrl,
          onTapDetail: () => _navigateToDetail(context, item),
          actionButton: OutlinedButton(
            onPressed: () => _navigateToDetail(context, item),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingM,
              ),
              visualDensity: VisualDensity.compact,
              backgroundColor: context.colorScheme.primary,
              foregroundColor: context.colorScheme.onPrimary,
              side: BorderSide.none,
            ),
            child: const Text('Track Order'),
          ),
        );
      },
    );
  }
}
