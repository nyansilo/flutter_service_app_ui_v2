import 'package:flutter/material.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../tracking/presentation/screens/live_tracking_screen.dart';
import '../../screens/booking_detail_screen.dart';
import '../shared/booking_card.dart';
import '../shimmers/booking_upcoming_list_skeleton.dart';

class BookingUpcomingListView extends StatelessWidget {
  final bool isLoading;

  const BookingUpcomingListView({
    super.key,
    this.isLoading =
        false, // 2. Add it to the constructor with a default fallback
  });

  void _navigateToDetail(BuildContext context, Map<String, dynamic> data) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BookingDetailScreen(bookingData: data),
      ),
    );
  }

  void _navigateToTraking(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => LiveTrackingScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const BookingUpcomingSkeletonList(itemCount: 2);
    }

    return ListView.separated(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      itemCount: 2,
      separatorBuilder: (context, index) => AppDimensions.gapM,
      itemBuilder: (context, index) {
        final title = index == 0
            ? 'Premium Vocal Tracking'
            : 'Full Track Mastering';
        final provider = index == 0
            ? 'Studio A • City Center'
            : 'Waves Engineering';
        final dateTime = index == 0 ? 'Tomorrow • 14:00' : 'Fri, Jun 5 • 10:00';
        final price = index == 0 ? 'TSh 150,000' : 'TSh 90,000';
        final statusLabel = index == 0 ? 'Confirmed' : 'Pending Approval';
        final statusColor = index == 0 ? Colors.green : Colors.orange;
        const imageUrl =
            'https://images.unsplash.com/photo-1598488035139-bdbb2231ce04?w=150&auto=format&fit=crop&q=80';

        return BookingCard(
          title: title,
          provider: provider,
          dateTime: dateTime,
          price: price,
          statusLabel: statusLabel,
          statusColor: statusColor,
          imageUrl: imageUrl,
          onTapDetail: () => _navigateToDetail(context, {
            'service': title,
            'provider': provider,
            'time': dateTime,
            'price': price,
            'statusLabel': statusLabel,
            'statusColor': statusColor,
            'image': imageUrl,
          }),
          actionButton: FilledButton.tonal(
            onPressed: () => _navigateToTraking(context),
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingM,
              ),
              visualDensity: VisualDensity.compact,
            ),
            child: const Text('Track Live'),
          ),
        );
      },
    );
  }
}
