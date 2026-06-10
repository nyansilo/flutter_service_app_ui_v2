import 'package:flutter/material.dart';
import '../constants/app_dimensions.dart';

extension BuildContextXOld on BuildContext {
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => theme.textTheme;
  ColorScheme get colorScheme => theme.colorScheme;

  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;
  double get viewPaddingTop => MediaQuery.of(this).viewPadding.top;
  double get viewInsetsBottom => MediaQuery.of(this).viewInsets.bottom;

  // Responsive Breakpoint Helpers (Eliminates hardcoded `600` widths across views)
  bool get isTablet => screenWidth > AppDimensions.maxModalBottomSheetWidth;
  bool get isMobile => screenWidth <= AppDimensions.maxModalBottomSheetWidth;

  void unfocusKeyboard() {
    final currentFocus = FocusScope.of(this);
    if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
      FocusManager.instance.primaryFocus?.unfocus();
    }
  }

  void showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? colorScheme.error : colorScheme.primary,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(AppDimensions.paddingM),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusS),
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import '../constants/app_dimensions.dart';

// extension BuildContextX on BuildContext {
//   // Theme Shortcuts
//   ThemeData get theme => Theme.of(this);
//   TextTheme get textTheme => theme.textTheme;
//   ColorScheme get colorScheme => theme.colorScheme;

//   // Screen Size Metrics
//   double get screenWidth => MediaQuery.of(this).size.width;
//   double get screenHeight => MediaQuery.of(this).size.height;
//   double get viewPaddingTop => MediaQuery.of(this).viewPadding.top;
//   double get viewInsetsBottom => MediaQuery.of(this).viewInsets.bottom;

//   // Responsive Breakpoint Helpers (Eliminates hardcoded `600` widths across views)
//   bool get isTablet => screenWidth > AppDimensions.maxModalBottomSheetWidth;
//   bool get isMobile => screenWidth <= AppDimensions.maxModalBottomSheetWidth;

//   /// Safely dismisses active soft keyboard focus.
//   void unfocusKeyboard() {
//     final currentFocus = FocusScope.of(this);
//     if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
//       FocusManager.instance.primaryFocus?.unfocus();
//     }
//   }

//   /// Displays a consistent floating snack bar using centralized layout tokens.
//   void showSnackBar(String message, {bool isError = false}) {
//     ScaffoldMessenger.of(this).showSnackBar(
//       SnackBar(
//         content: Text(
//           message,
//           style: textTheme.bodyMedium?.copyWith(
//             color: isError ? colorScheme.onError : colorScheme.onPrimary,
//           ),
//         ),
//         backgroundColor: isError ? colorScheme.error : colorScheme.primary,
//         behavior: SnackBarBehavior.floating,
//         margin: const EdgeInsets.all(AppDimensions.paddingM),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(AppDimensions.radiusS),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import '../constants/app_dimensions.dart';

// extension BuildContextX on BuildContext {
//   // Theme Shortcuts
//   ThemeData get theme => Theme.of(this);
//   TextTheme get textTheme => theme.textTheme;
//   ColorScheme get colorScheme => theme.colorScheme;

//   // Screen Size Metrics
//   double get screenWidth => MediaQuery.of(this).size.width;
//   double get screenHeight => MediaQuery.of(this).size.height;
//   double get viewPaddingTop => MediaQuery.of(this).viewPadding.top;
//   double get viewInsetsBottom => MediaQuery.of(this).viewInsets.bottom;

//   // Responsive Breakpoint Helpers (Eliminates hardcoded `600` widths across views)
//   bool get isTablet => screenWidth > AppDimensions.maxModalBottomSheetWidth;
//   bool get isMobile => screenWidth <= AppDimensions.maxModalBottomSheetWidth;

//   /// Safely dismisses active soft keyboard focus.
//   void unfocusKeyboard() {
//     final currentFocus = FocusScope.of(this);
//     if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
//       FocusManager.instance.primaryFocus?.unfocus();
//     }
//   }

//   /// Displays a consistent floating snack bar using centralized layout tokens.
//   /// Modified to ensure error messages float above the edge without touching the sides.
//   void showSnackBar(
//     String message, {
//     bool isError = false,
//     double? bottomOffset,
//   }) {
//     // If a bottomOffset is passed (e.g. on MainLayout), use it; otherwise drop to the absolute bottom (0.0)
//     final double computedBottomMargin = bottomOffset ?? 0.0;

//     ScaffoldMessenger.of(this).showSnackBar(
//       SnackBar(
//         content: Text(
//           message,
//           style: textTheme.bodyMedium?.copyWith(
//             color: isError ? colorScheme.onError : colorScheme.onPrimary,
//           ),
//         ),
//         backgroundColor: isError ? colorScheme.error : colorScheme.primary,
//         behavior: SnackBarBehavior.floating,
//         // 💡 FIX: Keep padding on the left and right even when bottom offset is zero
//         margin: EdgeInsets.only(
//           bottom: computedBottomMargin == 0
//               ? AppDimensions.paddingS
//               : computedBottomMargin,
//           left: AppDimensions.paddingM,
//           right: AppDimensions.paddingM,
//         ),
//         // Always keep a clean rounded profile since it never touches the screen boundaries directly
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(AppDimensions.radiusS),
//         ),
//         duration: const Duration(seconds: 3),
//       ),
//     );
//   }
// }

// import 'dart:async';
// import 'package:flutter/material.dart';
// import '../../main.dart';
// import '../constants/app_dimensions.dart';

// extension BuildContextX on BuildContext {
//   ThemeData get theme => Theme.of(this);
//   TextTheme get textTheme => theme.textTheme;
//   ColorScheme get colorScheme => theme.colorScheme;

//   // Screen Size Metrics
//   double get screenWidth => MediaQuery.of(this).size.width;
//   double get screenHeight => MediaQuery.of(this).size.height;
//   double get viewPaddingTop => MediaQuery.of(this).viewPadding.top;
//   double get viewInsetsBottom => MediaQuery.of(this).viewInsets.bottom;

//   // Responsive Breakpoint Helpers (Eliminates hardcoded `600` widths across views)
//   bool get isTablet => screenWidth > AppDimensions.maxModalBottomSheetWidth;
//   bool get isMobile => screenWidth <= AppDimensions.maxModalBottomSheetWidth;

//   /// Safely dismisses active soft keyboard focus.
//   void unfocusKeyboard() {
//     final currentFocus = FocusScope.of(this);
//     if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
//       FocusManager.instance.primaryFocus?.unfocus();
//     }
//   }

//   /// Displays a consistent floating snack bar anchored to the BOTTOM.
//   /// Ideal for the Form validation state so it stays near the action buttons.
//   void showSnackBar(
//     String message, {
//     bool isError = false,
//     double? bottomOffset,
//   }) {
//     final double computedBottomMargin = bottomOffset ?? AppDimensions.paddingM;

//     ScaffoldMessenger.of(this).showSnackBar(
//       SnackBar(
//         content: Text(
//           message,
//           style: textTheme.bodyMedium?.copyWith(
//             color: isError ? colorScheme.onError : colorScheme.onPrimary,
//           ),
//         ),
//         backgroundColor: isError ? colorScheme.error : colorScheme.primary,
//         behavior: SnackBarBehavior.floating,
//         margin: EdgeInsets.only(
//           bottom: computedBottomMargin,
//           left: AppDimensions.paddingM,
//           right: AppDimensions.paddingM,
//         ),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(AppDimensions.radiusS),
//         ),
//         duration: const Duration(seconds: 3),
//       ),
//     );
//   }

//   /// Displays a floating overlay notification banner dropping down from the absolute TOP.
//   /// Uses a full-screen stack injection pattern to bypass named route and box alignment limits.
//   void showTopNotification(String message, {bool isError = false}) {
//     final rootOverlay = navigatorKey.currentState?.overlay;
//     if (rootOverlay == null) return;

//     late OverlayEntry overlayEntry;

//     overlayEntry = OverlayEntry(
//       builder: (context) {
//         // 💡 Hook directly into the physical screen's hardware top inset dimensions
//         final topPadding = MediaQuery.of(context).padding.top;

//         return Stack(
//           children: [
//             Positioned(
//               top: topPadding + AppDimensions.paddingM,
//               left: 0,
//               right: 0,
//               // Material ensures typography engines and design styling map properly
//               child: Material(
//                 color: Colors.transparent,
//                 child: Center(
//                   child: Padding(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: AppDimensions.paddingM,
//                     ),
//                     child: ConstrainedBox(
//                       constraints: const BoxConstraints(
//                         maxWidth: AppDimensions.maxDashboardWidth,
//                       ),
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(
//                           vertical: AppDimensions.paddingS + 4,
//                           horizontal: AppDimensions.paddingM,
//                         ),
//                         decoration: BoxDecoration(
//                           color: isError
//                               ? colorScheme.error
//                               : colorScheme.primary,
//                           borderRadius: BorderRadius.circular(
//                             AppDimensions.radiusM,
//                           ),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.25),
//                               blurRadius: 12,
//                               offset: const Offset(0, 4),
//                             ),
//                           ],
//                         ),
//                         child: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             Icon(
//                               isError
//                                   ? Icons.error_outline_rounded
//                                   : Icons.check_circle_outline_rounded,
//                               color: isError
//                                   ? colorScheme.onError
//                                   : colorScheme.onPrimary,
//                             ),
//                             AppDimensions.gapM,
//                             Expanded(
//                               child: Text(
//                                 message,
//                                 style: textTheme.bodyMedium?.copyWith(
//                                   color: isError
//                                       ? colorScheme.onError
//                                       : colorScheme.onPrimary,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         );
//       },
//     );

//     rootOverlay.insert(overlayEntry);

//     Timer(const Duration(seconds: 3), () {
//       if (overlayEntry.mounted) {
//         overlayEntry.remove();
//       }
//     });
//   }
// }
