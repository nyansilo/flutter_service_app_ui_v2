import 'package:flutter/material.dart';

import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart';
import '../../../../../core/widgets/shimmer_block.dart';

class FavoriteProviderCardSkeleton extends StatelessWidget {
  const FavoriteProviderCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        border: Border.all(
          color: context.colorScheme.outlineVariant.withValues(
            alpha: AppDimensions.borderAlphaMuted,
          ),
          width: AppDimensions.borderWidthThin,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Shimmer Profile Image Placeholder
          ShimmerBlock(
            width: AppDimensions.avatarL,
            height: AppDimensions.avatarL,
            borderRadius: BorderRadius.circular(AppDimensions.radiusM),
          ),
          AppDimensions.gapM,

          // 2. Shimmer Metadata Line Fillers
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Header Line Row (Name + Button Frame)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: ShimmerBlock(
                        height: 16,
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusXS,
                        ),
                      ),
                    ),
                    AppDimensions.gapM,
                    const ShimmerBlock(
                      width: 24,
                      height: 24,
                      borderRadius: BorderRadius.all(Radius.circular(6)),
                    ),
                  ],
                ),
                AppDimensions.gapS,

                // Specialty Line Filler
                ShimmerBlock(
                  width: 140,
                  height: 14,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusXS),
                ),
                AppDimensions.gapS,

                // Bottom Wrap Metric Row (Star & Availability labels)
                Row(
                  children: [
                    ShimmerBlock(
                      width: 45,
                      height: 12,
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusXS,
                      ),
                    ),
                    AppDimensions.gapM,
                    ShimmerBlock(
                      width: 75,
                      height: 12,
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusXS,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
