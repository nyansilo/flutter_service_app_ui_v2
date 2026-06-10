import 'package:flutter/material.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart';
import '../../../../../core/widgets/shimmer_block.dart';
// Update with your actual path

class HistoryBookingCardSkeleton extends StatelessWidget {
  const HistoryBookingCardSkeleton({super.key});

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
                // Matches the size64 ClipRRect profile image framework
                ShimmerBlock(
                  width: AppDimensions.size64,
                  height: AppDimensions.size64,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                ),
                AppDimensions.gapM,

                // Primary Core Content Descriptor Fields
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Service Name placeholder
                      ShimmerBlock(
                        width: 150,
                        height: 14,
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusXS,
                        ),
                      ),
                      AppDimensions.gapXXS,
                      // Provider placeholder
                      ShimmerBlock(
                        width: 100,
                        height: 12,
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusXS,
                        ),
                      ),
                      AppDimensions.gapXS,
                      // DateTime history tracker placeholder
                      ShimmerBlock(
                        width: 120,
                        height: 12,
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusXS,
                        ),
                      ),
                    ],
                  ),
                ),
                AppDimensions.gapS,

                // Status Invariant Metrics Right Column
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    // Historical Price entry placeholder
                    ShimmerBlock(
                      width: 65,
                      height: 14,
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusXS,
                      ),
                    ),
                    AppDimensions.gapXS,
                    // Status Tag Capsule Container placeholder (Completed/Canceled)
                    ShimmerBlock(
                      width: 70,
                      height: 22,
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusS,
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

            // Footer row mimicking view details and defensive two-button profile layout
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // 'view details' text link placeholder
                ShimmerBlock(
                  width: 75,
                  height: 12,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusXS),
                ),
                AppDimensions.gapS,

                // Matches the side-by-side action button pipeline layout
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // 'Add Review' button placeholder
                    ShimmerBlock(
                      width: 80,
                      height: 32,
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusS,
                      ),
                    ),
                    AppDimensions.gapS,
                    // 'Book Again' button placeholder
                    ShimmerBlock(
                      width: 80,
                      height: 32,
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusS,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Scrollable list assembly returned natively within your History Tab View frames
class HistoryBookingsSkeletonList extends StatelessWidget {
  final int itemCount;

  const HistoryBookingsSkeletonList({super.key, this.itemCount = 3});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      itemCount: itemCount,
      separatorBuilder: (context, index) => AppDimensions.gapM,
      itemBuilder: (context, index) => const HistoryBookingCardSkeleton(),
    );
  }
}
