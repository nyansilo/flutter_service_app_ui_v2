import 'package:flutter/material.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/extensions/build_context_extensions.dart';

class FavoriteToggleButton extends StatelessWidget {
  const FavoriteToggleButton({super.key, required this.onRemoveBookmark});

  final VoidCallback onRemoveBookmark;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onRemoveBookmark,
      borderRadius: BorderRadius.circular(AppDimensions.radiusXS),
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingXXS),
        child: Icon(
          Icons.bookmark_remove_rounded,
          color: context
              .colorScheme
              .error, // Bound to the theme error state using context extension
          size: AppDimensions.iconM,
        ),
      ),
    );
  }
}
