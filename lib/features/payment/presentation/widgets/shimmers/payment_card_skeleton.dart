import 'package:flutter/material.dart';

import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart';
import '../../../../../core/widgets/shimmer_block.dart';
// Import to your new atomic component

class PaymentCardSkeleton extends StatelessWidget {
  const PaymentCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 76, // Matches exact card layout constraint
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
      ),
      child: Row(
        children: [
          // Shimmering avatar/icon asset boundary block
          ShimmerBlock(
            width: 44,
            height: 36,
            borderRadius: BorderRadius.circular(AppDimensions.radiusM),
          ),
          AppDimensions.gapM,
          // Shimmering textual representation blocks
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Primary identity placeholder line
                ShimmerBlock(
                  width: 100,
                  height: 14,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusXS),
                ),
                AppDimensions.gapHXXS,
                // Secondary details placeholder line
                ShimmerBlock(
                  width: 140,
                  height: 12,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusXS),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
