// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';
// import '../widgets/payment_methods/mobile_money_account_card.dart';
// import '../widgets/payment_methods/payment_section_header.dart';
// import '../widgets/payment_methods/saved_credit_card.dart';
// import 'add_payment_method_screen.dart';

// class SavedPaymentMethodsScreen extends StatelessWidget {
//   const SavedPaymentMethodsScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Scaffold(
//       backgroundColor: theme.colorScheme.surface,
//       appBar: AppBar(
//         backgroundColor: theme.colorScheme.surface,
//         elevation: 0,
//         leading: IconButton(
//           icon: Icon(
//             Icons.arrow_back_ios_new_rounded,
//             color: theme.colorScheme.onSurface,
//             size: 20,
//           ),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: Text(
//           'Payment Methods',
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
//                       // SECTION 1: MOBILE MONEY WALLETS
//                       const PaymentSectionHeader(text: 'Mobile Money Accounts'),
//                       AppDimensions.gapS,
//                       Colors.red.shade700.run(
//                         (redColor) => MobileMoneyAccountCard(
//                           providerName: 'M-Pesa',
//                           phoneNumber: '07xx xxx 432',
//                           isDefault: true,
//                           brandColor: redColor,
//                         ),
//                       ),
//                       AppDimensions.gapM,
//                       Colors.blue.shade800.run(
//                         (blueColor) => MobileMoneyAccountCard(
//                           providerName: 'Tigo Pesa',
//                           phoneNumber: '06xx xxx 891',
//                           isDefault: false,
//                           brandColor: blueColor,
//                         ),
//                       ),

//                       AppDimensions.gapXL,

//                       // SECTION 2: CREDIT / DEBIT CARDS
//                       const PaymentSectionHeader(text: 'Saved Cards'),
//                       AppDimensions.gapS,
//                       const SavedCreditCardCard(
//                         cardBrand: 'Visa',
//                         maskedNumber: '•••• •••• •••• 5642',
//                         expiryDate: '09/29',
//                         isDefault: false,
//                       ),
//                       AppDimensions.gapM,
//                       const SavedCreditCardCard(
//                         cardBrand: 'Mastercard',
//                         maskedNumber: '•••• •••• •••• 1108',
//                         expiryDate: '04/28',
//                         isDefault: false,
//                       ),
//                     ],
//                   ),
//                 ),

//                 // PINNED BOTTOM BUTTON (ADD METHOD ACTION)
//                 Container(
//                   padding: const EdgeInsets.all(AppDimensions.paddingM),
//                   decoration: BoxDecoration(
//                     color: theme.colorScheme.surface,
//                     border: Border(
//                       top: BorderSide(
//                         color: theme.colorScheme.outlineVariant.withValues(
//                           alpha: 0.5,
//                         ),
//                         width: 0.5,
//                       ),
//                     ),
//                   ),
//                   child: SizedBox(
//                     width: double.infinity,
//                     child: FilledButton.icon(
//                       onPressed: () {
//                         // Open selection modal sheet component setup
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) =>
//                                 const AddPaymentMethodScreen(),
//                           ),
//                         );
//                       },
//                       icon: const Icon(Icons.add_card_rounded, size: 20),
//                       label: Text(
//                         'Add Payment Method',
//                         style: theme.textTheme.labelLarge?.copyWith(
//                           fontWeight: FontWeight.bold,
//                           color: theme.colorScheme.onPrimary,
//                         ),
//                       ),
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

// // Simple layout scoping extension to keep code clean
// extension ScopeExtension<T> on T {
//   R run<R>(R Function(T) block) => block(this);
// }

// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';
// import '../../../../core/extensions/build_context_extensions.dart'; // 1. Imported the BuildContextX extension
// import '../../../../core/widgets/app_button.dart';
// import '../widgets/payment_methods/mobile_money_account_card.dart';
// import '../widgets/payment_methods/payment_section_header.dart';
// import '../widgets/payment_methods/saved_credit_card.dart';
// import 'add_payment_method_screen.dart';

// class SavedPaymentMethodsScreen extends StatelessWidget {
//   const SavedPaymentMethodsScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     // Note: Removed 'final theme = Theme.of(context);' entirely

//     return Scaffold(
//       backgroundColor:
//           context.colorScheme.surface, // 2. Using context shortcuts directly
//       appBar: AppBar(
//         backgroundColor: context.colorScheme.surface,
//         elevation: 0,
//         leading: IconButton(
//           icon: Icon(
//             Icons.arrow_back_ios_new_rounded,
//             color: context.colorScheme.onSurface,
//             size: AppDimensions.iconM,
//           ),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: Text(
//           'Payment Methods',
//           style: context.textTheme.titleMedium?.copyWith(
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
//                       const PaymentSectionHeader(text: 'Mobile Money Accounts'),
//                       AppDimensions.gapS,
//                       Colors.red.shade700.run(
//                         (redColor) => const MobileMoneyAccountCard(
//                           providerName: 'M-Pesa',
//                           phoneNumber: '07xx xxx 432',
//                           isDefault: true,
//                           brandColor: Colors.red,
//                         ),
//                       ),
//                       AppDimensions.gapM,
//                       Colors.blue.shade800.run(
//                         (blueColor) => const MobileMoneyAccountCard(
//                           providerName: 'Tigo Pesa',
//                           phoneNumber: '06xx xxx 891',
//                           isDefault: false,
//                           brandColor: Colors.blue,
//                         ),
//                       ),
//                       AppDimensions.gapXL,
//                       const PaymentSectionHeader(text: 'Saved Cards'),
//                       AppDimensions.gapS,
//                       const SavedCreditCardCard(
//                         cardBrand: 'Visa',
//                         maskedNumber: '•••• •••• •••• 5642',
//                         expiryDate: '09/29',
//                         isDefault: false,
//                       ),
//                       AppDimensions.gapM,
//                       const SavedCreditCardCard(
//                         cardBrand: 'Mastercard',
//                         maskedNumber: '•••• •••• •••• 1108',
//                         expiryDate: '04/28',
//                         isDefault: false,
//                       ),
//                     ],
//                   ),
//                 ),
//                 Container(
//                   padding: const EdgeInsets.all(AppDimensions.paddingM),
//                   decoration: BoxDecoration(
//                     color: context.colorScheme.surface,
//                     border: Border(
//                       top: BorderSide(
//                         color: context.colorScheme.outlineVariant.withValues(
//                           alpha: AppDimensions.borderAlphaSubtle,
//                         ),
//                         width: AppDimensions.navBorderThin,
//                       ),
//                     ),
//                   ),
//                   child: AppButton(
//                     text: 'Add Payment Method',
//                     icon: Icons.add_card_rounded,
//                     onPressed: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (context) => const AddPaymentMethodScreen(),
//                         ),
//                       );
//                     },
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

// extension ScopeExtension<T> on T {
//   R run<R>(R Function(T) block) => block(this);
// }

import 'dart:async'; // 1. Imported dart:async for the Timer utility
import 'package:flutter/material.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/extensions/build_context_extensions.dart';
import '../../../../core/widgets/app_button.dart';
import '../widgets/payment_methods/mobile_money_account_card.dart';
import '../widgets/payment_methods/payment_section_header.dart';
import '../widgets/payment_methods/saved_credit_card.dart';
import '../widgets/shimmers/saved_payment_method_loading_view.dart';
import 'add_payment_method_screen.dart';
// Import your skeleton view class

class SavedPaymentMethodsScreen extends StatefulWidget {
  const SavedPaymentMethodsScreen({super.key});

  @override
  State<SavedPaymentMethodsScreen> createState() =>
      _SavedPaymentMethodsScreenState();
}

class _SavedPaymentMethodsScreenState extends State<SavedPaymentMethodsScreen> {
  bool _isLoading = true;
  Timer? _simulationTimer;

  @override
  void initState() {
    super.initState();

    // 2. Start a 2.5-second timer to simulate checking network records
    _simulationTimer = Timer(const Duration(milliseconds: 3000), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    });
  }

  @override
  void dispose() {
    // 3. Always cancel your asynchronous timers during teardown to avoid memory leaks
    _simulationTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: context.colorScheme.surface,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: context.colorScheme.onSurface,
            size: AppDimensions.iconM,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Payment Methods',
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
                // 4. Smooth structural swap: loading view vs full active list view
                Expanded(
                  child: _isLoading
                      ? const SavedPaymentMethodsLoadingView()
                      : ListView(
                          padding: const EdgeInsets.all(AppDimensions.paddingM),
                          children: [
                            const PaymentSectionHeader(
                              text: 'Mobile Money Accounts',
                            ),
                            AppDimensions.gapS,
                            Colors.red.shade700.run(
                              (redColor) => const MobileMoneyAccountCard(
                                providerName: 'M-Pesa',
                                phoneNumber: '07xx xxx 432',
                                isDefault: true,
                                brandColor: Colors.red,
                              ),
                            ),
                            AppDimensions.gapM,
                            Colors.blue.shade800.run(
                              (blueColor) => const MobileMoneyAccountCard(
                                providerName: 'Tigo Pesa',
                                phoneNumber: '06xx xxx 891',
                                isDefault: false,
                                brandColor: Colors.blue,
                              ),
                            ),
                            AppDimensions.gapXL,
                            const PaymentSectionHeader(text: 'Saved Cards'),
                            AppDimensions.gapS,
                            const SavedCreditCardCard(
                              cardBrand: 'Visa',
                              maskedNumber: '•••• •••• •••• 5642',
                              expiryDate: '09/29',
                              isDefault: false,
                            ),
                            AppDimensions.gapM,
                            const SavedCreditCardCard(
                              cardBrand: 'Mastercard',
                              maskedNumber: '•••• •••• •••• 1108',
                              expiryDate: '04/28',
                              isDefault: false,
                            ),
                          ],
                        ),
                ),
                Container(
                  padding: const EdgeInsets.all(AppDimensions.paddingM),
                  decoration: BoxDecoration(
                    color: context.colorScheme.surface,
                    border: Border(
                      top: BorderSide(
                        color: context.colorScheme.outlineVariant.withValues(
                          alpha: AppDimensions.borderAlphaSubtle,
                        ),
                        width: AppDimensions.navBorderThin,
                      ),
                    ),
                  ),
                  child: AppButton(
                    text: 'Add Payment Method',
                    icon: Icons.add_card_rounded,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AddPaymentMethodScreen(),
                        ),
                      );
                    },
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

extension ScopeExtension<T> on T {
  R run<R>(R Function(T) block) => block(this);
}
