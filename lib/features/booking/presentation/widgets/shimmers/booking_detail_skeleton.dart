import 'package:flutter/material.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart';
import '../../../../../core/widgets/shimmer_block.dart'; // Update with your actual path

/// COMPOSITE CONTAINER: Replicates the complete viewport profile of BookingDetailScreen
class BookingDetailSkeletonView extends StatelessWidget {
  const BookingDetailSkeletonView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: context.colorScheme.surface,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: context.colorScheme.outlineVariant,
            size: AppDimensions.iconM,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: ShimmerBlock(
          width: 140,
          height: 16,
          borderRadius: BorderRadius.circular(AppDimensions.radiusXS),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppDimensions.maxDashboardWidth,
            ),
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(AppDimensions.paddingM),
                    physics: const NeverScrollableScrollPhysics(),
                    children: const [
                      BookingDetailHeaderSkeleton(),
                      AppDimensions.gapL,
                      BookingInfoSectionSkeleton(),
                      AppDimensions.gapL,
                      BookingPriceBreakdownSkeleton(),
                    ],
                  ),
                ),
                // Bounding box frame matching the bottom action bar profile layout
                Padding(
                  padding: const EdgeInsets.all(AppDimensions.paddingM),
                  child: ShimmerBlock(
                    width: double.infinity,
                    height: 48,
                    borderRadius: BorderRadius.circular(AppDimensions.radiusL),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// SUB-COMPONENT: Replicates BookingDetailHeader layout tree
class BookingDetailHeaderSkeleton extends StatelessWidget {
  const BookingDetailHeaderSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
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
          // Matches AppDimensions.avatarSizeLarge profile exactly
          ShimmerBlock(
            width: AppDimensions.avatarSizeLarge,
            height: AppDimensions.avatarSizeLarge,
            borderRadius: BorderRadius.circular(AppDimensions.radiusM),
          ),
          AppDimensions.gapM,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title Text placeholder
                ShimmerBlock(
                  width: 180,
                  height: 14,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusXS),
                ),
                AppDimensions.gapXXS,
                // Provider Text placeholder
                ShimmerBlock(
                  width: 120,
                  height: 12,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusXS),
                ),
                AppDimensions.gapSM,
                // Status Pill Capsule placeholder
                ShimmerBlock(
                  width: 75,
                  height: 20,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusS),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// SUB-COMPONENT: Replicates BookingInfoSection container wrapper logic
class BookingInfoSectionSkeleton extends StatelessWidget {
  const BookingInfoSectionSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
        border: Border.all(
          color: context.colorScheme.outlineVariant.withValues(
            alpha: AppDimensions.borderAlphaMuted,
          ),
          width: AppDimensions.borderWidthThin,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const BookingInfoRowSkeleton(),
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: AppDimensions.paddingM,
            ),
            child: Divider(
              height: AppDimensions.borderWidthThin,
              thickness: AppDimensions.borderWidthThin,
              color: context.colorScheme.outlineVariant.withValues(
                alpha: AppDimensions.borderAlphaSubtle,
              ),
            ),
          ),
          const BookingInfoRowSkeleton(
            subtitleWidth: 240,
          ), // Slightly wider to mock an address string
        ],
      ),
    );
  }
}

/// SUB-COMPONENT: Replicates BookingInfoRow micro-layout
class BookingInfoRowSkeleton extends StatelessWidget {
  final double subtitleWidth;

  const BookingInfoRowSkeleton({super.key, this.subtitleWidth = 140});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Replicates the padded circle profile container shape metric
        ShimmerBlock(
          width: 32,
          height: 32,
          borderRadius: BorderRadius.circular(100),
        ),
        AppDimensions.gapM,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Section Category Label placeholder
              ShimmerBlock(
                width: 110,
                height: 10,
                borderRadius: BorderRadius.circular(AppDimensions.radiusXS),
              ),
              AppDimensions.gapXXS,
              // Content description string placeholder
              ShimmerBlock(
                width: subtitleWidth,
                height: 12,
                borderRadius: BorderRadius.circular(AppDimensions.radiusXS),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// SUB-COMPONENT: Replicates BookingPriceBreakdown payment balance panel
class BookingPriceBreakdownSkeleton extends StatelessWidget {
  const BookingPriceBreakdownSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
        border: Border.all(
          color: context.colorScheme.outlineVariant.withValues(
            alpha: AppDimensions.borderAlphaMuted,
          ),
          width: AppDimensions.borderWidthThin,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title Header placeholder
          ShimmerBlock(
            width: 190,
            height: 14,
            borderRadius: BorderRadius.circular(AppDimensions.radiusXS),
          ),
          AppDimensions.gapM,

          // 1. Base Rate row placeholder
          const BookingPriceRowSkeleton(labelWidth: 130, valueWidth: 75),
          AppDimensions.gapS,

          // 2. Levy row placeholder
          const BookingPriceRowSkeleton(labelWidth: 160, valueWidth: 55),

          // Structural Demarcation Section Divider Line
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: AppDimensions.paddingSM,
            ),
            child: Divider(
              height: AppDimensions.borderWidthThin,
              color: context.colorScheme.outlineVariant.withValues(
                alpha: AppDimensions.borderAlphaSubtle,
              ),
            ),
          ),

          // 3. Final Total balance aggregation row placeholder
          const BookingPriceRowSkeleton(labelWidth: 140, valueWidth: 80),
        ],
      ),
    );
  }
}

/// SUB-COMPONENT: Replicates BookingPriceRow baseline alignment structure
class BookingPriceRowSkeleton extends StatelessWidget {
  final double labelWidth;
  final double valueWidth;

  const BookingPriceRowSkeleton({
    super.key,
    required this.labelWidth,
    required this.valueWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        ShimmerBlock(
          width: labelWidth,
          height: 12,
          borderRadius: BorderRadius.circular(AppDimensions.radiusXS),
        ),
        ShimmerBlock(
          width: valueWidth,
          height: 12,
          borderRadius: BorderRadius.circular(AppDimensions.radiusXS),
        ),
      ],
    );
  }
}
