import 'package:flutter/material.dart';
import '../constants/app_dimensions.dart';

/// Defines the different alert types for custom snackbars.
enum SnackBarType { success, error, warning }

extension BuildContextX on BuildContext {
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

  /// Displays a customizable SnackBar based on the [SnackBarType].
  /// Defaults to [SnackBarType.success].
  void showSnackBar(
    String message, {
    SnackBarType type = SnackBarType.success,
  }) {
    // Determine the background color based on the alert type
    final backgroundColor = switch (type) {
      SnackBarType.success =>
        colorScheme
            .primary, // Or colorScheme.secondary depending on your palette
      SnackBarType.error => colorScheme.error,
      SnackBarType.warning =>
        Colors.orange[700] ?? Colors.orange, // Standard warning color fallback
    };

    // Optional: Determine an icon for a better user experience
    final icon = switch (type) {
      SnackBarType.success => Icons.check_circle_outline,
      SnackBarType.error => Icons.error_outline,
      SnackBarType.warning => Icons.warning_amber_rounded,
    };

    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(icon, color: colorScheme.onPrimary),
            const SizedBox(
              width: AppDimensions.paddingS,
            ), // Ensure this exists in your AppDimensions
            Expanded(
              child: Text(
                message,
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onPrimary,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: backgroundColor,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(AppDimensions.paddingM),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusS),
        ),
      ),
    );
  }
}
