import 'package:flutter/material.dart';

import '../../../../../core/constants/app_dimensions.dart';

class HomeFeaturedProfessionals extends StatelessWidget {
  const HomeFeaturedProfessionals({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final pros = [
      {
        'name': 'Alex Rivera',
        'job': 'Master Plumber',
        'rate': '\$65',
        'rating': '4.9',
        'reviews': '128',
        'dist': '1.8 miles',
        'jobs': '412',
        'avail': 'Available Now',
        'img':
            'https://images.unsplash.com/photo-1540569014015-19a7be504e3a?w=120&auto=format&fit=crop&q=80',
      },
      {
        'name': 'Marcus Vance',
        'job': 'HVAC Specialist',
        'rate': '\$80',
        'rating': '4.8',
        'reviews': '94',
        'dist': '3.2 miles',
        'jobs': '289',
        'avail': 'Next Available: 2 PM',
        'img':
            'https://images.unsplash.com/photo-1566492031773-4f4e44671857?w=120&auto=format&fit=crop&q=80',
      },
    ];

    return SizedBox(
      height: AppDimensions.featuredProScrollHeight,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingM),
        itemCount: pros.length,
        itemBuilder: (context, index) {
          final pro = pros[index];
          return Container(
            width: AppDimensions.featuredProCardWidth,
            margin: const EdgeInsets.only(right: AppDimensions.paddingM),
            padding: const EdgeInsets.all(AppDimensions.paddingM),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
              border: Border.all(color: theme.colorScheme.outlineVariant),
            ),
            child: Row(
              children: [
                Column(
                  children: [
                    Stack(
                      children: [
                        CircleAvatar(
                          radius: AppDimensions.avatarRadiusL,
                          backgroundImage: NetworkImage(pro['img']!),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            padding: const EdgeInsets.all(
                              AppDimensions.paddingXS,
                            ),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primary,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.verified_rounded,
                              size: AppDimensions.badgeIconSize,
                              color: theme.colorScheme.onPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    AppDimensions.gapS,
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.secondaryContainer,
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusS,
                        ),
                      ),
                      child: Text(
                        '${pro['rate']!}/hr',
                        style: theme.textTheme.labelSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: theme.colorScheme.onSecondaryContainer,
                        ),
                      ),
                    ),
                  ],
                ),
                AppDimensions.gapM,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              pro['name']!,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.favorite_border_rounded,
                              size: AppDimensions.iconM,
                            ),
                            onPressed: () {},
                          ),
                        ],
                      ),
                      Text(
                        pro['job']!,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      AppDimensions.gapXS,
                      Row(
                        children: [
                          Icon(
                            Icons.star_rounded,
                            size: AppDimensions.iconS,
                            color: Colors.amber[700],
                          ),
                          const SizedBox(width: 2),
                          Text(
                            pro['rating']!,
                            style: theme.textTheme.labelMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            ' (${pro['reviews']!})',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.outline,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '•  ${pro['dist']!}',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                      AppDimensions.gapS,
                      Text(
                        '${pro['jobs']} Jobs Completed',
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      AppDimensions.gapXS,
                      Text(
                        pro['avail']!,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
