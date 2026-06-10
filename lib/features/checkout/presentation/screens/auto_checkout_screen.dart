// // features/checkout/auto_checkout_screen.dart
// import 'package:flutter/material.dart';

// class AutoCheckoutScreen extends StatelessWidget {
//   final Map<String, dynamic> catalogConfiguration;

//   const AutoCheckoutScreen({
//     super.key,
//     required this.catalogConfiguration,
//   });

//   @override
//   Widget build(BuildContext context) {
//     // Pipeline reads: catalogConfiguration['serviceName']
//     // Pipeline reads: catalogConfiguration['basePriceQuote']
//     return Scaffold(
//       appBar: AppBar(title: const Text('Confirm Rebook Order')),
//       body: const Center(child: Text('Auto-Checkout Pipeline Active')),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';
// import '../../../booking/presentation/widgets/detail/booking_price_breakdown.dart';
// import '../widgets/checkout_summary_card.dart';
// import '../widgets/payment_selector_card.dart';

// class AutoCheckoutScreen extends StatefulWidget {
//   final Map<String, dynamic> catalogConfiguration;

//   const AutoCheckoutScreen({super.key, required this.catalogConfiguration});

//   @override
//   State<AutoCheckoutScreen> createState() => _AutoCheckoutScreenState();
// }

// class _AutoCheckoutScreenState extends State<AutoCheckoutScreen> {
//   String _selectedPaymentMethod =
//       'm_pesa'; // Default localized payment gate tracking

//   void _processPipelineCheckout() {
//     // Collect entire configuration frame for state processing engine
//     final finalPayload = {
//       ...widget.catalogConfiguration,
//       'paymentMethod': _selectedPaymentMethod,
//       'processedAt': DateTime.now().toIso8601String(),
//     };

//     // Execute remote transmission sequence to Laravel API Architecture endpoints
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) =>
//           const Center(child: CircularProgressIndicator.adaptive()),
//     );

//     // Simulated successful dispatch state routing callback pipeline
//     Future.delayed(const Duration(seconds: 2), () {
//       if (mounted) {
//         Navigator.pop(context); // Pop loading indicator
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text(
//               'Order Securely Dispatched for ${finalPayload['serviceName']}!',
//             ),
//             backgroundColor: Colors.green,
//           ),
//         );
//         Navigator.popUntil(context, (route) => route.isFirst);
//       }
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final config = widget.catalogConfiguration;

//     return Scaffold(
//       backgroundColor: theme.colorScheme.surface,
//       appBar: AppBar(
//         backgroundColor: theme.colorScheme.surface,
//         elevation: 0,
//         leading: IconButton(
//           icon: Icon(
//             Icons.close_rounded,
//             color: theme.colorScheme.onSurface,
//             size: AppDimensions.iconM,
//           ),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: Text(
//           'Confirm & Review',
//           style: theme.textTheme.titleMedium?.copyWith(
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         centerTitle: true,
//       ),
//       body: SafeArea(
//         child: Center(
//           child: ConstrainedBox(
//             constraints: const BoxConstraints(
//               maxWidth: AppDimensions.maxDashboardWidth,
//             ),
//             child: Column(
//               children: [
//                 Expanded(
//                   child: ListView(
//                     padding: const EdgeInsets.all(AppDimensions.paddingM),
//                     children: [
//                       // EXTRACTED WIDGET 1: Service Core Manifest Configuration
//                       CheckoutSummaryCard(
//                         serviceName:
//                             config['serviceName'] ??
//                             'Standard Order Allocation',
//                         providerName:
//                             config['preferredProviderName'] ??
//                             'Best Available Partner',
//                         imageUrl: config['targetThumbnailUrl'] ?? '',
//                         isRebook: config['isFastTrackRebook'] ?? false,
//                       ),
//                       AppDimensions.gapL,

//                       // EXTRACTED WIDGET 2: Mobile Money Integration Terminal Selector
//                       Text(
//                         'Payment Channels',
//                         style: theme.textTheme.titleSmall?.copyWith(
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       AppDimensions.gapS,
//                       PaymentSelectorCard(
//                         methodId: 'm_pesa',
//                         label: 'Vodacom M-Pesa',
//                         icon: Icons.phone_android_rounded,
//                         selectedMethodId: _selectedPaymentMethod,
//                         onSelect: (id) =>
//                             setState(() => _selectedPaymentMethod = id),
//                       ),
//                       AppDimensions.gapS,
//                       PaymentSelectorCard(
//                         methodId: 'tigo_pesa',
//                         label: 'Tigo Pesa Gateway',
//                         icon: Icons.account_balance_wallet_rounded,
//                         selectedMethodId: _selectedPaymentMethod,
//                         onSelect: (id) =>
//                             setState(() => _selectedPaymentMethod = id),
//                       ),
//                       AppDimensions.gapL,

//                       // EXTRACTED WIDGET 3: Re-use pricing component ledger framework assets
//                       BookingPriceBreakdown(
//                         rawPrice: config['basePriceQuote'] ?? 'TSh 0',
//                       ),
//                     ],
//                   ),
//                 ),

//                 // Bottom Fixed Absolute Checkout Execution Button Node
//                 Container(
//                   padding: const EdgeInsets.all(AppDimensions.paddingM),
//                   decoration: BoxDecoration(
//                     color: theme.colorScheme.surface,
//                     border: Border(
//                       top: BorderSide(
//                         color: theme.colorScheme.outlineVariant.withValues(
//                           alpha: AppDimensions.borderAlphaSubtle,
//                         ),
//                         width: AppDimensions.borderWidthThin,
//                       ),
//                     ),
//                   ),
//                   child: SizedBox(
//                     width: double.infinity,
//                     child: FilledButton(
//                       onPressed: _processPipelineCheckout,
//                       style: FilledButton.styleFrom(
//                         padding: const EdgeInsets.symmetric(
//                           vertical: AppDimensions.paddingM,
//                         ),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(
//                             AppDimensions.radiusM,
//                           ),
//                         ),
//                       ),
//                       child: Text(
//                         'Authorize Pipeline Payment',
//                         style: theme.textTheme.labelLarge?.copyWith(
//                           fontWeight: FontWeight.bold,
//                           color: theme.colorScheme.onPrimary,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/extensions/build_context_extensions.dart'; // Imported context layer shortcuts
import '../../../booking/presentation/widgets/detail/booking_price_breakdown.dart';
import '../widgets/checkout_summary_card.dart';
import '../widgets/payment_selector_card.dart';

class AutoCheckoutScreen extends StatefulWidget {
  final Map<String, dynamic> catalogConfiguration;

  const AutoCheckoutScreen({super.key, required this.catalogConfiguration});

  @override
  State<AutoCheckoutScreen> createState() => _AutoCheckoutScreenState();
}

class _AutoCheckoutScreenState extends State<AutoCheckoutScreen> {
  String _selectedPaymentMethod =
      'm_pesa'; // Default localized payment gate tracking

  void _processPipelineCheckout() {
    // Collect entire configuration frame for state processing engine
    final finalPayload = {
      ...widget.catalogConfiguration,
      'paymentMethod': _selectedPaymentMethod,
      'processedAt': DateTime.now().toIso8601String(),
    };

    // Execute remote transmission sequence to Laravel API Architecture endpoints
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) =>
          const Center(child: CircularProgressIndicator.adaptive()),
    );

    // Simulated successful dispatch state routing callback pipeline
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.pop(context); // Pop loading indicator
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Order Securely Dispatched for ${finalPayload['serviceName']}!',
            ),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.popUntil(context, (route) => route.isFirst);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final config = widget.catalogConfiguration;

    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: context.colorScheme.surface,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.close_rounded,
            color: context.colorScheme.onSurface,
            size: AppDimensions.iconM,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Confirm & Review',
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppDimensions.maxDashboardWidth,
            ),
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(AppDimensions.paddingM),
                    children: [
                      // EXTRACTED WIDGET 1: Service Core Manifest Configuration
                      CheckoutSummaryCard(
                        serviceName:
                            config['serviceName'] ??
                            'Standard Order Allocation',
                        providerName:
                            config['preferredProviderName'] ??
                            'Best Available Partner',
                        imageUrl: config['targetThumbnailUrl'] ?? '',
                        isRebook: config['isFastTrackRebook'] ?? false,
                      ),
                      AppDimensions.gapL,

                      // EXTRACTED WIDGET 2: Mobile Money Integration Terminal Selector
                      Text(
                        'Payment Channels',
                        style: context.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      AppDimensions.gapS,
                      PaymentSelectorCard(
                        methodId: 'm_pesa',
                        label: 'Vodacom M-Pesa',
                        icon: Icons.phone_android_rounded,
                        selectedMethodId: _selectedPaymentMethod,
                        onSelect: (id) =>
                            setState(() => _selectedPaymentMethod = id),
                      ),
                      AppDimensions.gapS,
                      PaymentSelectorCard(
                        methodId: 'tigo_pesa',
                        label: 'Tigo Pesa Gateway',
                        icon: Icons.account_balance_wallet_rounded,
                        selectedMethodId: _selectedPaymentMethod,
                        onSelect: (id) =>
                            setState(() => _selectedPaymentMethod = id),
                      ),
                      AppDimensions.gapL,

                      // EXTRACTED WIDGET 3: Re-use pricing component ledger framework assets
                      BookingPriceBreakdown(
                        rawPrice: config['basePriceQuote'] ?? 'TSh 0',
                      ),
                    ],
                  ),
                ),

                // Bottom Fixed Absolute Checkout Execution Button Node
                Container(
                  padding: const EdgeInsets.all(AppDimensions.paddingM),
                  decoration: BoxDecoration(
                    color: context.colorScheme.surface,
                    border: Border(
                      top: BorderSide(
                        color: context.colorScheme.outlineVariant.withValues(
                          alpha: AppDimensions.borderAlphaSubtle,
                        ),
                        width: AppDimensions.borderWidthThin,
                      ),
                    ),
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: _processPipelineCheckout,
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          vertical: AppDimensions.paddingM,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radiusM,
                          ),
                        ),
                      ),
                      child: Text(
                        'Authorize Pipeline Payment',
                        style: context.textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: context.colorScheme.onPrimary,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
