// import 'package:flutter/material.dart';
// import '../../../../../core/constants/app_dimensions.dart';

// class StarRatingBar extends StatelessWidget {
//   final int currentRating;
//   final ValueChanged<int> onRatingChanged;

//   const StarRatingBar({
//     super.key,
//     required this.currentRating,
//     required this.onRatingChanged,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisSize: MainAxisSize.min,
//       children: List.generate(5, (index) {
//         final starValue = index + 1;
//         final isSelected = starValue <= currentRating;

//         return GestureDetector(
//           onTap: () => onRatingChanged(starValue),
//           behavior: HitTestBehavior.opaque,
//           child: Padding(
//             padding: const EdgeInsets.symmetric(
//               horizontal: AppDimensions.paddingXS,
//             ),
//             child: Icon(
//               isSelected ? Icons.star_rounded : Icons.star_outline_rounded,
//               color: isSelected
//                   ? Colors.amber
//                   : Theme.of(context).colorScheme.outlineVariant,
//               size:
//                   AppDimensions.iconXXL, // Massive 48px touch friendly targets
//             ),
//           ),
//         );
//       }),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart'; // Imported context layer extensions

class StarRatingBar extends StatelessWidget {
  final int currentRating;
  final ValueChanged<int> onRatingChanged;

  const StarRatingBar({
    super.key,
    required this.currentRating,
    required this.onRatingChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        final starValue = index + 1;
        final isSelected = starValue <= currentRating;

        return GestureDetector(
          onTap: () => onRatingChanged(starValue),
          behavior: HitTestBehavior.opaque,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingXS,
            ),
            child: Icon(
              isSelected ? Icons.star_rounded : Icons.star_outline_rounded,
              color: isSelected
                  ? Colors.amber
                  : context
                        .colorScheme
                        .outlineVariant, // Dynamic theme binding via extension
              size:
                  AppDimensions.iconXXL, // Massive 48px touch friendly targets
            ),
          ),
        );
      }),
    );
  }
}
