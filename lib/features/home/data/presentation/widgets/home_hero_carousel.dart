import 'package:flutter/material.dart';
import '../../../../../core/constants/app_dimensions.dart';

class HomeHeroCarousel extends StatelessWidget {
  const HomeHeroCarousel({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;

    final banners = [
      {
        'title': 'Spring Cleaning Sale',
        'desc': 'Get up to 30% off your home sanitization requests this week.',
        'tag': 'Special Offer',
        'color': theme.colorScheme.primaryContainer,
        'text': theme.colorScheme.onPrimaryContainer,
      },
      {
        'title': 'AC Service Express',
        'desc':
            'Stay chill ahead of the summer rush. Certified pros ready in 1 hour.',
        'tag': 'Seasonal',
        'color': theme.colorScheme.tertiaryContainer,
        'text': theme.colorScheme.onTertiaryContainer,
      },
    ];

    return SizedBox(
      height: AppDimensions.heroCarouselHeight,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingM),
        itemCount: banners.length,
        itemBuilder: (context, index) {
          final item = banners[index];
          return Container(
            // Enforces 85% of screen width, but caps it perfectly at your token maximum
            width: (size.width * 0.85).clamp(
              0.0,
              AppDimensions.heroBannerWidthMobileMax,
            ),
            margin: const EdgeInsets.only(right: AppDimensions.paddingM),
            padding: const EdgeInsets.all(AppDimensions.paddingL),
            decoration: BoxDecoration(
              color: item['color'] as Color,
              borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.paddingS,
                    vertical: AppDimensions.paddingXS,
                  ),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(AppDimensions.radiusS),
                  ),
                  child: Text(
                    item['tag'] as String,
                    style: theme.textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                AppDimensions.gapS,
                Text(
                  item['title'] as String,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: item['text'] as Color,
                  ),
                ),
                AppDimensions.gapXS,
                Text(
                  item['desc'] as String,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: (item['text'] as Color).withValues(alpha: 0.8),
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
