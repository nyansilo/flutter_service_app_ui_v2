import 'package:flutter/material.dart';

import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart';
import 'review_feed_card_skeleton.dart';
import 'reviews_metrics_panel_skeleton.dart';

class AllReviewsLoadingView extends StatelessWidget {
  const AllReviewsLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const ReviewsMetricsPanelSkeleton(),
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.paddingM,
            vertical: AppDimensions.paddingS,
          ),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Your Review Feed',
              style: context.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingM,
              vertical: AppDimensions.paddingXS,
            ),
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 2,
            separatorBuilder: (context, index) => AppDimensions.gapM,
            itemBuilder: (context, index) => const ReviewFeedCardSkeleton(),
          ),
        ),
      ],
    );
  }
}
