import 'package:flutter/material.dart';
import '../../../../../core/extensions/build_context_extensions.dart';

class BookingPriceRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isTotal;

  const BookingPriceRow({
    super.key,
    required this.label,
    required this.value,
    this.isTotal = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Line Item Label Title Box
        Text(
          label,
          style: isTotal
              ? context.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                )
              : context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
        ),

        // Contextual Financial Valuation Matrix
        Text(
          value,
          style: context.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: isTotal
                ? context.colorScheme.primary
                : context.colorScheme.onSurface,
          ),
        ),
      ],
    );
  }
}
