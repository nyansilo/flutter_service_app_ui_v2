import 'package:flutter/material.dart';

enum BookingStatus { pending, confirmed, inProgress, completed, canceled }

class BookingStatusTag extends StatelessWidget {
  final BookingStatus status;

  const BookingStatusTag({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Map status types to corresponding theme color configurations
    final (backgroundColor, textColor, label) = switch (status) {
      BookingStatus.pending => (
        theme.colorScheme.surfaceContainerHighest,
        theme.colorScheme.onSurfaceVariant,
        'Pending Approval',
      ),
      BookingStatus.confirmed => (
        theme.colorScheme.primaryContainer,
        theme.colorScheme.onPrimaryContainer,
        'Confirmed',
      ),
      BookingStatus.inProgress => (
        theme.colorScheme.tertiaryContainer,
        theme.colorScheme.onTertiaryContainer,
        'In Progress',
      ),
      BookingStatus.completed => (
        theme.colorScheme.customSuccessContainer ?? Colors.green.shade100,
        theme.colorScheme.customOnSuccessContainer ?? Colors.green.shade900,
        'Completed',
      ),
      BookingStatus.canceled => (
        theme.colorScheme.errorContainer,
        theme.colorScheme.onErrorContainer,
        'Canceled',
      ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(100), // Perfect pill shape
      ),
      child: Text(
        label,
        style: theme.textTheme.labelSmall?.copyWith(
          color: textColor,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

// Extension to safely inject custom fallback success fields if not defined explicitly in the core scheme
extension on ColorScheme {
  Color? get customSuccessContainer => brightness == Brightness.light
      ? Colors.green.shade50
      : Colors.green.withValues(alpha: 0.2);
  Color? get customOnSuccessContainer => brightness == Brightness.light
      ? Colors.green.shade700
      : Colors.green.shade300;
}
