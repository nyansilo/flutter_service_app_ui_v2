import 'package:flutter/material.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart';
import '../../../../../core/widgets/shimmer_block.dart';
// Update with your actual path

class ActiveBookingCardSkeleton extends StatelessWidget {
  const ActiveBookingCardSkeleton({super.key});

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
                // Matches the size64 ClipRRect profile frame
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
                      // Title Text placeholder
                      ShimmerBlock(
                        width: 140,
                        height: 14,
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusXS,
                        ),
                      ),
                      AppDimensions.gapXXS,
                      // Provider Text placeholder
                      ShimmerBlock(
                        width: 90,
                        height: 12,
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusXS,
                        ),
                      ),
                      AppDimensions.gapXS,
                      // DateTime Text placeholder
                      ShimmerBlock(
                        width: 110,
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
                    // Price placeholder
                    ShimmerBlock(
                      width: 60,
                      height: 14,
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusXS,
                      ),
                    ),
                    AppDimensions.gapXS,
                    // Status Tag Capsule Container placeholder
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

            // Footer row mimic tracking details link & button frame metrics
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
                // Matches 'Track Order' button size profile bounding box
                ShimmerBlock(
                  width: 100,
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

/// Scrollable list assembly to be returned natively within your TabBar view frames
class ActiveBookingsSkeletonList extends StatelessWidget {
  final int itemCount;

  const ActiveBookingsSkeletonList({super.key, this.itemCount = 3});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      itemCount: itemCount,
      separatorBuilder: (context, index) => AppDimensions.gapM,
      itemBuilder: (context, index) => const ActiveBookingCardSkeleton(),
    );
  }
}
