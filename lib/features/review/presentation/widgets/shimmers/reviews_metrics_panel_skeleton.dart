import 'package:flutter/material.dart';

import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart';
import '../../../../../core/widgets/shimmer_block.dart';

class ReviewsMetricsPanelSkeleton extends StatelessWidget {
  const ReviewsMetricsPanelSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(AppDimensions.paddingM),
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      decoration: BoxDecoration(
        color: context.colorScheme.primaryContainer.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
        border: Border.all(
          color: context.colorScheme.primaryContainer.withValues(alpha: 0.25),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          const ReviewStatColumnSkeleton(),
          Container(
            width: 1,
            height: 40,
            color: context.colorScheme.outlineVariant.withValues(alpha: 0.3),
          ),
          const ReviewStatColumnSkeleton(),
        ],
      ),
    );
  }
}

class ReviewStatColumnSkeleton extends StatelessWidget {
  const ReviewStatColumnSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ShimmerBlock(
              width: AppDimensions.iconM,
              height: AppDimensions.iconM,
              borderRadius: BorderRadius.circular(AppDimensions.radiusXS),
            ),
            const SizedBox(width: AppDimensions.paddingXXS),
            ShimmerBlock(
              width: 40,
              height: 28,
              borderRadius: BorderRadius.circular(AppDimensions.radiusXS),
            ),
          ],
        ),
        AppDimensions.gapS,
        ShimmerBlock(
          width: 85,
          height: 12,
          borderRadius: BorderRadius.circular(AppDimensions.radiusXS),
        ),
      ],
    );
  }
}
