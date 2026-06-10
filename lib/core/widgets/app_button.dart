// import 'package:flutter/material.dart';
// import '../constants/animation_constants.dart';
// import '../constants/app_dimensions.dart';
// import '../extensions/build_context_extensions.dart';

// class AppButton extends StatelessWidget {
//   final String text;
//   final VoidCallback? onPressed;
//   final bool isLoading;
//   final bool isSecondary;
//   final IconData? icon;

//   const AppButton({
//     super.key,
//     required this.text,
//     this.onPressed,
//     this.isLoading = false,
//     this.isSecondary = false,
//     this.icon,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final theme = context.theme;
//     final bool isDisabled = onPressed == null || isLoading;

//     final Color backgroundColor = isSecondary
//         ? context.colorScheme.secondaryContainer
//         : context.colorScheme.primary;

//     final Color foregroundColor = isSecondary
//         ? context.colorScheme.onSecondaryContainer
//         : context.colorScheme.onPrimary;

//     return AnimatedContainer(
//       duration: AnimationConstants.durationFast,
//       curve: AnimationConstants.curveDefaultEntrance,
//       width: double.infinity,
//       height: AppDimensions.targetButtonHeight,
//       child: ElevatedButton(
//         onPressed: isDisabled ? null : onPressed,
//         style: ElevatedButton.styleFrom(
//           backgroundColor: backgroundColor,
//           foregroundColor: foregroundColor,
//           disabledBackgroundColor: context.colorScheme.surfaceContainerHighest,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(AppDimensions.radiusL),
//           ),
//           elevation: isSecondary ? 0 : AppDimensions.borderWidthThick,
//         ),
//         child: isLoading
//             ? SizedBox(
//                 height: AppDimensions.size24,
//                 width: AppDimensions.size24,
//                 child: CircularProgressIndicator(
//                   strokeWidth: AppDimensions.borderWidthThick,
//                   valueColor: AlwaysStoppedAnimation<Color>(foregroundColor),
//                 ),
//               )
//             : Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   if (icon != null) ...[
//                     Icon(icon, size: AppDimensions.iconM),
//                     AppDimensions.gapHS,
//                   ],
//                   Text(
//                     text,
//                     style: context.textTheme.titleMedium?.copyWith(
//                       color: isDisabled
//                           ? context.colorScheme.onSurfaceVariant
//                           : foregroundColor,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ],
//               ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../constants/animation_constants.dart';
import '../constants/app_dimensions.dart';
import '../extensions/build_context_extensions.dart';

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isSecondary;
  final IconData? icon;

  const AppButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.isSecondary = false,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDisabled = onPressed == null || isLoading;

    final Color backgroundColor = isSecondary
        ? context.colorScheme.secondaryContainer
        : context.colorScheme.primary;

    final Color foregroundColor = isSecondary
        ? context.colorScheme.onSecondaryContainer
        : context.colorScheme.onPrimary;

    return AnimatedContainer(
      duration: AnimationConstants.durationFast,
      curve: AnimationConstants.curveDefaultEntrance,
      width: double.infinity,
      height: AppDimensions.targetButtonHeight,
      child: ElevatedButton(
        onPressed: isDisabled ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: foregroundColor,
          disabledBackgroundColor: context.colorScheme.surfaceContainerHighest,
          // FIX 1: Explicitly control horizontal padding to give content breathing room
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.paddingM,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radiusL),
          ),
          elevation: isSecondary ? 0 : AppDimensions.borderWidthThick,
        ),
        child: isLoading
            ? SizedBox(
                height: AppDimensions.size24,
                width: AppDimensions.size24,
                child: CircularProgressIndicator(
                  strokeWidth: AppDimensions.borderWidthThick,
                  valueColor: AlwaysStoppedAnimation<Color>(foregroundColor),
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize:
                    MainAxisSize.min, // Shrinks row container to content bounds
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: AppDimensions.iconM),
                    AppDimensions.gapHS,
                  ],
                  // FIX 2: Binds text down defensively to prevent right-edge overflows safely
                  Flexible(
                    child: Text(
                      text,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.titleMedium?.copyWith(
                        color: isDisabled
                            ? context.colorScheme.onSurfaceVariant
                            : foregroundColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
