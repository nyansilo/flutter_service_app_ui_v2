import 'package:flutter/material.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart';
import '../../../../../core/widgets/shimmer_block.dart';

class BookingUpcomingCardSkeleton extends StatelessWidget {
  const BookingUpcomingCardSkeleton({super.key});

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
                // Replicates the size64 ClipRRect image block frame precisely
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
                      // Service Title placeholder
                      ShimmerBlock(
                        width: 150,
                        height: 14,
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusXS,
                        ),
                      ),
                      AppDimensions.gapXXS,
                      // Provider Text placeholder
                      ShimmerBlock(
                        width: 120,
                        height: 12,
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusXS,
                        ),
                      ),
                      AppDimensions.gapXS,
                      // DateTime Schedule placeholder
                      ShimmerBlock(
                        width: 100,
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
                    // Upcoming Price placeholder
                    ShimmerBlock(
                      width: 65,
                      height: 14,
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusXS,
                      ),
                    ),
                    AppDimensions.gapXS,
                    // Status Tag Capsule placeholder (Confirmed/Pending)
                    ShimmerBlock(
                      width: 80,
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

            // Footer row mimicking view details link and single button bounding profile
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

                // Matches 'Track Live' button size profile bounding box
                ShimmerBlock(
                  width: 95,
                  height: 32,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusS),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Scrollable skeleton assembly returned natively during asynchronous operations
class BookingUpcomingSkeletonList extends StatelessWidget {
  final int itemCount;

  const BookingUpcomingSkeletonList({super.key, this.itemCount = 2});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      itemCount: itemCount,
      separatorBuilder: (context, index) => AppDimensions.gapM,
      itemBuilder: (context, index) => const BookingUpcomingCardSkeleton(),
    );
  }
}
