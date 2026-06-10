import 'package:flutter/material.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart';
import '../../../../../core/widgets/shimmer_block.dart';
// Update with your actual path

class BookingCompletedCardSkeleton extends StatelessWidget {
  const BookingCompletedCardSkeleton({super.key});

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
                      // Title Text ("Acoustic Guitar Session") placeholder
                      ShimmerBlock(
                        width: 160,
                        height: 14,
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusXS,
                        ),
                      ),
                      AppDimensions.gapXXS,
                      // Provider Text ("Highlands Audio") placeholder
                      ShimmerBlock(
                        width: 110,
                        height: 12,
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusXS,
                        ),
                      ),
                      AppDimensions.gapXS,
                      // DateTime Text ("May 14, 2026") placeholder
                      ShimmerBlock(
                        width: 90,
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
                    // Price entry ("TSh 120,000") placeholder
                    ShimmerBlock(
                      width: 70,
                      height: 14,
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusXS,
                      ),
                    ),
                    AppDimensions.gapXS,
                    // Status Tag Capsule ("Completed") placeholder
                    ShimmerBlock(
                      width: 65,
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

            // Interaction Element Footer Layout Row matching Wrap configurations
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

                // MIRRORS THE EXACT WRAP STRUCTURAL FRAME OF YOUR LIVE ACTION BUTTONS
                Expanded(
                  child: Wrap(
                    spacing: AppDimensions.paddingS,
                    runSpacing: AppDimensions.paddingXS,
                    alignment: WrapAlignment.end,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      // "Review" Button Shimmer Mock
                      ShimmerBlock(
                        width: 75,
                        height: 32,
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusS,
                        ),
                      ),
                      // "Book Again" Button Shimmer Mock
                      ShimmerBlock(
                        width: 95,
                        height: 32,
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusS,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// A standard scrolling sequence that cleanly serves as your standalone layout pipeline
class BookingCompletedSkeletonList extends StatelessWidget {
  final int itemCount;

  const BookingCompletedSkeletonList({super.key, this.itemCount = 3});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      itemCount: itemCount,
      separatorBuilder: (context, index) => AppDimensions.gapM,
      itemBuilder: (context, index) => const BookingCompletedCardSkeleton(),
    );
  }
}
