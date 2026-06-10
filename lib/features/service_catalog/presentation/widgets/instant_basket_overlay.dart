import 'package:flutter/material.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/extensions/build_context_extensions.dart';
import '../screens/booking_checkout_screen.dart';

class InstantBasketOverlay extends StatelessWidget {
  final List<Map<String, dynamic>> basketItems;
  final VoidCallback onClearBasket;

  const InstantBasketOverlay({
    super.key,
    required this.basketItems,
    required this.onClearBasket,
  });

  @override
  Widget build(BuildContext context) {
    if (basketItems.isEmpty) return const SizedBox.shrink();

    return Positioned(
      left: AppDimensions.paddingM,
      right: AppDimensions.paddingM,
      bottom: AppDimensions.paddingM,
      child: Material(
        elevation: 6,
        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
        color: context.colorScheme.primaryContainer,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.paddingM,
            vertical: AppDimensions.paddingS,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '${basketItems.length} Selections Stacked',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: context.colorScheme.onPrimaryContainer,
                      ),
                    ),
                    Text(
                      'Ready to bundle schedule together',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.labelSmall?.copyWith(
                        color: context.colorScheme.onPrimaryContainer
                            .withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppDimensions.paddingS),
              TextButton.icon(
                onPressed: () {
                  final consolidatedTitles = basketItems
                      .map((e) => e['title'])
                      .join(' + ');
                  onClearBasket();
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BookingCheckoutScreen(
                        serviceTitle: consolidatedTitles,
                        basePrice: 'Combined Summary Total',
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.calendar_month_rounded, size: 16),
                label: const Text(
                  'Schedule Group',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                style: TextButton.styleFrom(
                  backgroundColor: context.colorScheme.primary,
                  foregroundColor: context.colorScheme.onPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
