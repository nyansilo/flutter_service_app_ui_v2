import 'package:flutter/material.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../tracking/presentation/screens/live_tracking_screen.dart';
import 'booking_status_tag.dart';

class BookingCardSample extends StatelessWidget {
  final String serviceName;
  final String providerName;
  final String providerImageUrl;
  final String dateTimeString;
  final String price;
  final BookingStatus status;
  final VoidCallback onMainActionTap;

  const BookingCardSample({
    super.key,
    required this.serviceName,
    required this.providerName,
    required this.providerImageUrl,
    required this.dateTimeString,
    required this.price,
    required this.status,
    required this.onMainActionTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isActive =
        status == BookingStatus.confirmed || status == BookingStatus.inProgress;

    return Container(
      margin: const EdgeInsets.only(bottom: AppDimensions.paddingM),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
        border: Border.all(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.4),
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppDimensions.paddingM),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Service Provider Avatar Profile Picture
                CircleAvatar(
                  radius: 24,
                  backgroundImage: NetworkImage(providerImageUrl),
                  backgroundColor: theme.colorScheme.surfaceContainerLow,
                ),
                AppDimensions.gapM,
                // Booking Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              serviceName,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          BookingStatusTag(status: status),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Provider: $providerName',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      AppDimensions.gapS,
                      // Schedule Timestamp Row Info
                      Row(
                        children: [
                          Icon(
                            Icons.calendar_today_rounded,
                            size: AppDimensions.iconXS,
                            color: theme.colorScheme.outline,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            dateTimeString,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.outline,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Divider(
            height: 1,
            color: theme.colorScheme.outlineVariant.withValues(alpha: 0.3),
          ),
          // Action Footer Block Layout
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingM,
              vertical: AppDimensions.paddingS,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  price,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.primary,
                  ),
                ),
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusM,
                      ),
                    ),
                    side: isActive
                        ? BorderSide(color: theme.colorScheme.primary)
                        : null,
                    backgroundColor: isActive
                        ? theme.colorScheme.primaryContainer.withValues(
                            alpha: 0.2,
                          )
                        : null,
                  ),
                  // 2. Updated conditional navigation action hooks
                  onPressed: () {
                    if (isActive) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LiveTrackingScreen(),
                        ),
                      );
                    } else {
                      // Fallback callback execution block for historical retention ("Book Again")
                      onMainActionTap();
                    }
                  },
                  child: Text(
                    isActive ? 'Track Provider' : 'Book Again',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: isActive ? theme.colorScheme.primary : null,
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
