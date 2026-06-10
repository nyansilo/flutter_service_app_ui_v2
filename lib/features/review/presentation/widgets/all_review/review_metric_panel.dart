import 'package:flutter/material.dart';

import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart';

class ReviewsMetricsPanel extends StatelessWidget {
  const ReviewsMetricsPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(AppDimensions.paddingM),
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      decoration: BoxDecoration(
        color: context.colorScheme.primaryContainer.withValues(alpha: 0.25),
        borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
        border: Border.all(
          color: context.colorScheme.primaryContainer.withValues(alpha: 0.6),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          ReviewStatColumn(
            metric: '4.8',
            label: 'Avg Rating Given',
            icon: Icons.star_rounded,
            iconColor: Colors.amber.shade700,
          ),
          Container(
            width: 1,
            height: 40,
            color: context.colorScheme.outlineVariant.withValues(alpha: 0.5),
          ),
          ReviewStatColumn(
            metric: '14',
            label: 'Total Reviews',
            icon: Icons.rate_review_rounded,
            iconColor: context.colorScheme.primary,
          ),
        ],
      ),
    );
  }
}

class ReviewStatColumn extends StatelessWidget {
  final String metric;
  final String label;
  final IconData icon;
  final Color iconColor;

  const ReviewStatColumn({
    super.key,
    required this.metric,
    required this.label,
    required this.icon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: AppDimensions.iconM, color: iconColor),
            const SizedBox(width: AppDimensions.paddingXXS),
            Text(
              metric,
              style: context.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: context.colorScheme.onSurface,
              ),
            ),
          ],
        ),
        AppDimensions.gapHXXS,
        Text(
          label,
          style: context.textTheme.bodySmall?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
