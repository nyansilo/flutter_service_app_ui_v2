import 'package:flutter/material.dart';

import '../../../../../core/constants/app_dimensions.dart';
import 'favorite_provider_card_skeleton.dart';

class FavoriteListLoadingView extends StatelessWidget {
  const FavoriteListLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      physics: const NeverScrollableScrollPhysics(),
      itemCount:
          3, // Shows 3 shimmering blocks to cleanly fill the screen real estate
      separatorBuilder: (context, index) => AppDimensions.gapM,
      itemBuilder: (context, index) => const FavoriteProviderCardSkeleton(),
    );
  }
}
