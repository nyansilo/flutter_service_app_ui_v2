import 'package:flutter/material.dart';
import '../../../../../core/constants/app_dimensions.dart';

class TrendingServicesList extends StatelessWidget {
  const TrendingServicesList({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final trendingItems = [
      {
        'name': 'Sofa Deep Cleaning',
        'rating': '4.8 (1.2k)',
        'price': 'From TSh 45,000',
        'image':
            'https://images.unsplash.com/photo-1540518614846-7eded433c457?w=120&auto=format&fit=crop&q=80',
      },
      {
        'name': 'Plumbing Leak Fix',
        'rating': '4.9 (950)',
        'price': 'From TSh 15,000',
        'image':
            'https://images.unsplash.com/photo-1504328345606-18bbc8c9d7d1?w=120&auto=format&fit=crop&q=80',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Trending Services',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            TextButton(onPressed: () {}, child: const Text('See All')),
          ],
        ),
        const SizedBox(height: AppDimensions.paddingS),
        SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: trendingItems.length,
            itemBuilder: (context, index) {
              final item = trendingItems[index];
              return Container(
                width: 280,
                margin: const EdgeInsets.only(right: AppDimensions.paddingM),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusL),
                  border: Border.all(
                    color: theme.colorScheme.outlineVariant.withValues(
                      alpha: 0.4,
                    ),
                  ),
                ),
                child: // Fixed block inside widgets/trending_services_list.dart
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(AppDimensions.radiusL),
                        bottomLeft: Radius.circular(AppDimensions.radiusL),
                      ),
                      child: Image.network(
                        item['image']!,
                        width: 90,
                        height: 100,
                        fit: BoxFit.cover,
                      ),
                    ),
                    // FIXED: Moved padding inside a proper Padding widget under Expanded
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(AppDimensions.paddingS),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              item['name']!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Row(
                              children: [
                                Icon(
                                  Icons.star_rounded,
                                  color: Colors.amber.shade700,
                                  size: 14,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  item['rating']!,
                                  style: theme.textTheme.labelSmall,
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              item['price']!,
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: theme.colorScheme.primary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// Inline Helper to inject extension properties cleanly into localized Row structures
// extension on Widget {
//   Widget padding(EdgeInsets geometry) =>
//       Padding(padding: geometry, child: this);
// }
