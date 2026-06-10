import 'package:flutter/material.dart';

import '../../../../../core/constants/app_dimensions.dart';

class HomeSectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback onTapAll;

  const HomeSectionHeader({
    super.key,
    required this.title,
    required this.onTapAll,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingM),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          TextButton(onPressed: onTapAll, child: const Text('See All')),
        ],
      ),
    );
  }
}
