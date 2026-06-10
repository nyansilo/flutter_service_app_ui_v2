import 'package:flutter/material.dart';
import '../../../../../core/constants/app_dimensions.dart';

class PromotionalBannerSlider extends StatelessWidget {
  const PromotionalBannerSlider({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Model data abstraction for active campaigns
    final campaigns = [
      {
        'title': 'AC Service Season Sale',
        'subtitle': 'Flat 20% off on all specialized technicians',
        'tag': 'LIMITED OFFER',
        'color': theme.colorScheme.primary,
        'onColor': theme.colorScheme.onPrimary,
      },
      {
        'title': 'Professional Home Deep Clean',
        'subtitle': 'Certified sanitary experts equipped with high-end tools',
        'tag': 'POPULAR',
        'color': theme.colorScheme.secondaryContainer,
        'onColor': theme.colorScheme.onSecondaryContainer,
      },
    ];

    return SizedBox(
      height: 140,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: campaigns.length,
        itemBuilder: (context, index) {
          final item = campaigns[index];
          return Container(
            width: MediaQuery.of(context).size.width * 0.82,
            // FIXED: Wrapped maxWidth inside a BoxConstraints object
            constraints: const BoxConstraints(maxWidth: 340),
            padding: const EdgeInsets.all(AppDimensions.paddingM),
            decoration: BoxDecoration(
              color: item['color'] as Color,
              borderRadius: BorderRadius.circular(AppDimensions.radiusL),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: (item['onColor'] as Color).withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(AppDimensions.radiusXS),
                  ),
                  child: Text(
                    item['tag'] as String,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: item['onColor'] as Color,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['title'] as String,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: item['onColor'] as Color,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item['subtitle'] as String,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: (item['onColor'] as Color).withValues(
                          alpha: 0.8,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
