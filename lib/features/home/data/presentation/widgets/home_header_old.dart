import 'package:flutter/material.dart';

import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart';
import '../../../../../core/widgets/app_circle_avatar.dart';
import '../../../../notification/presentation/screens/notification_screen.dart';
import '../../../../search/presentation/screens/search_screen.dart';

class HomeHeaderOld extends StatelessWidget {
  const HomeHeaderOld({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingM),
      child: Column(
        children: [
          Row(
            children: [
              // Fix: Replaced raw CircleAvatar with robust, error-handling AppCircleAvatar
              const AppCircleAvatar(
                imageUrl:
                    'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100&auto=format&fit=crop&q=80',
                radius: AppDimensions.avatarRadiusM,
              ),
              AppDimensions.gapM,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Good morning 👋',
                      style: context.textTheme.labelMedium?.copyWith(
                        color: context.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    Text(
                      'Jane Doe',
                      style: context.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              InkWell(
                onTap: () {},
                borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.paddingM,
                    vertical: AppDimensions.paddingS,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: context.colorScheme.outlineVariant,
                    ),
                    borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.location_on_rounded,
                        size: AppDimensions.iconS,
                        color: context.colorScheme.primary,
                      ),
                      AppDimensions.gapXS,
                      Text(
                        'Downtown, NY',
                        style: context.textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Icon(
                        Icons.arrow_drop_down,
                        size: AppDimensions.iconS,
                      ),
                    ],
                  ),
                ),
              ),
              AppDimensions.gapS,
              IconButton.outlined(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const NotificationScreen(),
                    ),
                  );
                },
                icon: const Badge(
                  child: Icon(Icons.notifications_none_rounded),
                ),
              ),
            ],
          ),
          AppDimensions.gapL,
          SearchBar(
            hintText: 'Search for cleaners, plumbers, handymen...',
            leading: const Icon(Icons.search_rounded),
            trailing: [
              IconButton(
                icon: const Icon(Icons.tune_rounded),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SearchScreen()),
                  );
                },
              ),
            ],
            elevation: WidgetStateProperty.all(0),
            backgroundColor: WidgetStateProperty.all(
              context.colorScheme.surfaceContainerLow,
            ),
            shape: WidgetStateProperty.all(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppDimensions.radiusL),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
