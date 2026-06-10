import 'package:flutter/material.dart';

import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart';
import '../../../../../core/widgets/shimmer_block.dart';

class ReviewFeedCardSkeleton extends StatelessWidget {
  const ReviewFeedCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
        border: Border.all(
          color: context.colorScheme.outlineVariant.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row (Titles and action menu placeholder)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ShimmerBlock(
                      width: 160,
                      height: 14,
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusXS,
                      ),
                    ),
                    const SizedBox(height: 6),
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
              const ShimmerBlock(
                width: 20,
                height: 20,
                borderRadius: BorderRadius.all(Radius.circular(4)),
              ),
            ],
          ),

          const Padding(
            padding: EdgeInsets.symmetric(vertical: AppDimensions.paddingXS),
            child: Divider(height: 1, thickness: 0.3),
          ),

          // Rating Stars Tracking Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: List.generate(5, (index) {
                  return const Padding(
                    padding: EdgeInsets.only(right: 2.0),
                    child: ShimmerBlock(
                      width: AppDimensions.iconS,
                      height: AppDimensions.iconS,
                      borderRadius: BorderRadius.all(Radius.circular(3)),
                    ),
                  );
                }),
              ),
              ShimmerBlock(
                width: 70,
                height: 12,
                borderRadius: BorderRadius.circular(AppDimensions.radiusXS),
              ),
            ],
          ),

          AppDimensions.gapS,

          // Text Paragraph Simulation Block Lines
          ShimmerBlock(
            width: double.infinity,
            height: 14,
            borderRadius: BorderRadius.circular(AppDimensions.radiusXS),
          ),
          const SizedBox(height: 6),
          ShimmerBlock(
            width: double.infinity,
            height: 14,
            borderRadius: BorderRadius.circular(AppDimensions.radiusXS),
          ),
          const SizedBox(height: 6),
          ShimmerBlock(
            width: context.screenWidth * 0.45,
            height: 14,
            borderRadius: BorderRadius.circular(AppDimensions.radiusXS),
          ),
        ],
      ),
    );
  }
}
