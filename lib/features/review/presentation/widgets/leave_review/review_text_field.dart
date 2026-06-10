// import 'package:flutter/material.dart';

// import '../../../../../core/constants/app_dimensions.dart';

// class ReviewTextField extends StatelessWidget {
//   final TextEditingController controller;
//   final ValueChanged<String> onChanged;

//   const ReviewTextField({
//     super.key,
//     required this.controller,
//     required this.onChanged,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Container(
//       decoration: BoxDecoration(
//         color: theme.colorScheme.surfaceContainerLow,
//         borderRadius: BorderRadius.circular(AppDimensions.radiusM),
//         border: Border.all(
//           color: theme.colorScheme.outlineVariant.withValues(
//             alpha: AppDimensions.borderAlphaMuted,
//           ),
//           width: AppDimensions.borderWidthThin,
//         ),
//       ),
//       child: TextField(
//         controller: controller,
//         onChanged: onChanged,
//         maxLines: 6,
//         minLines: 4,
//         textCapitalization: TextCapitalization.sentences,
//         style: theme.textTheme.bodyMedium?.copyWith(
//           height: AppDimensions.lineHeightTight,
//         ),
//         decoration: InputDecoration(
//           hintText:
//               'Share your detailed experience with this provider to help others make informed decisions...',
//           hintStyle: TextStyle(color: theme.colorScheme.outline),
//           contentPadding: const EdgeInsets.all(AppDimensions.paddingM),
//           border: InputBorder.none,
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart'; // Imported context layer extensions

class ReviewTextField extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  const ReviewTextField({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        border: Border.all(
          color: context.colorScheme.outlineVariant.withValues(
            alpha: AppDimensions.borderAlphaMuted,
          ),
          width: AppDimensions.borderWidthThin,
        ),
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        maxLines: 6,
        minLines: 4,
        textCapitalization: TextCapitalization.sentences,
        style: context.textTheme.bodyMedium?.copyWith(
          height: AppDimensions.lineHeightTight,
        ),
        decoration: InputDecoration(
          hintText:
              'Share your detailed experience with this provider to help others make informed decisions...',
          hintStyle: TextStyle(color: context.colorScheme.outline),
          contentPadding: const EdgeInsets.all(AppDimensions.paddingM),
          border: InputBorder.none,
        ),
      ),
    );
  }
}
