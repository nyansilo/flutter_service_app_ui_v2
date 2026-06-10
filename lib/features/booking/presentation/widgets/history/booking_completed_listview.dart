import 'package:flutter/material.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart';
import '../../../../checkout/presentation/screens/auto_checkout_screen.dart';
import '../../../../review/presentation/screens/leave_review_screen.dart';
import '../../screens/booking_detail_screen.dart';
import '../shared/booking_card.dart';
import '../shimmers/booking_completed_list_skeleton.dart';

class BookingCompletedListView extends StatelessWidget {
  final bool isLoading;

  const BookingCompletedListView({
    super.key,
    this.isLoading =
        false, // 2. Add it to the constructor with a default fallback
  });

  void _openReviewModal(
    BuildContext context,
    String name,
    String service,
  ) async {
    final Map<String, dynamic>? reviewResult =
        await Navigator.push<Map<String, dynamic>>(
          context,
          MaterialPageRoute(
            builder: (context) =>
                AddReviewScreen(providerName: name, serviceTag: service),
            fullscreenDialog: true,
          ),
        );

    if (reviewResult != null && context.mounted) {
      final int rating = reviewResult['rating'] as int;
      final String comment = reviewResult['comment'] as String;
      context.showSnackBar('Review submitted! $rating Stars: "$comment"');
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
      return const BookingCompletedSkeletonList(itemCount: 1);
    }
    return ListView.separated(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      itemCount: 1,
      separatorBuilder: (context, index) => AppDimensions.gapM,
      itemBuilder: (context, index) {
        const title = 'Acoustic Guitar Session';
        const provider = 'Highlands Audio';
        const dateTime = 'May 14, 2026';
        const price = 'TSh 120,000';
        const statusLabel = 'Completed';
        final statusColor = context.colorScheme.outline;
        const imageUrl =
            'https://images.unsplash.com/photo-1510915361894-db8b60106cb1?w=150&auto=format&fit=crop&q=80';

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
          actionButton: Wrap(
            spacing: AppDimensions.paddingS,
            runSpacing: AppDimensions.paddingXS,
            alignment: WrapAlignment.end,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              OutlinedButton(
                onPressed: () => _openReviewModal(context, provider, title),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.paddingM,
                  ),
                  visualDensity: VisualDensity.compact,
                  side: BorderSide(color: context.colorScheme.primary),
                ),
                child: const Text('Review'),
              ),
              OutlinedButton(
                onPressed: () => _navigateToAutoCheckout(context, {
                  'serviceName': title,
                  'preferredProviderName': provider,
                  'targetThumbnailUrl': imageUrl,
                  'basePriceQuote': price,
                  'isFastTrackRebook': true,
                }),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.paddingM,
                  ),
                  visualDensity: VisualDensity.compact,
                  backgroundColor: context.colorScheme.primary,
                  foregroundColor: context.colorScheme.onPrimary,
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
