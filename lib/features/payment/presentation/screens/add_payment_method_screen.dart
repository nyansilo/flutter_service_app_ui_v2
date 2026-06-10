// import 'package:flutter/material.dart';

// import '../../../../core/constants/app_dimensions.dart';
// import '../widgets/add_payment/card_payment_form.dart';
// import '../widgets/add_payment/mobile_money_payment_form.dart';
// import '../widgets/add_payment/payment_type_selector.dart';

// class AddPaymentMethodScreen extends StatefulWidget {
//   const AddPaymentMethodScreen({super.key});

//   @override
//   State<AddPaymentMethodScreen> createState() => _AddPaymentMethodScreenState();
// }

// class _AddPaymentMethodScreenState extends State<AddPaymentMethodScreen> {
//   String _selectedMethodType = 'card'; // Options: 'card' or 'mobile_money'
//   final _formKey = GlobalKey<FormState>();

//   // Form Controllers
//   final _cardNameController = TextEditingController();
//   final _cardNumberController = TextEditingController();
//   final _cardExpiryController = TextEditingController();
//   final _cardCvvController = TextEditingController();

//   final _phoneController = TextEditingController();
//   String _selectedMobileProvider = 'M-Pesa';

//   @override
//   void dispose() {
//     _cardNameController.dispose();
//     _cardNumberController.dispose();
//     _cardExpiryController.dispose();
//     _cardCvvController.dispose();
//     _phoneController.dispose();
//     super.dispose();
//   }

//   void _handleSave() {
//     if (_formKey.currentState!.validate()) {
//       Map<String, dynamic> payload = {};

//       if (_selectedMethodType == 'card') {
//         payload = {
//           'type': 'card',
//           'cardholderName': _cardNameController.text.trim(),
//           'cardNumber': _cardNumberController.text.replaceAll(' ', ''),
//           'expiry': _cardExpiryController.text.trim(),
//         };
//       } else {
//         payload = {
//           'type': 'mobile_money',
//           'provider': _selectedMobileProvider,
//           'phoneNumber': _phoneController.text.trim(),
//         };
//       }

//       Navigator.pop(context, payload);
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(
//             '$_selectedMobileProvider payment method linked successfully',
//           ),
//           backgroundColor: Theme.of(context).colorScheme.primary,
//           behavior: SnackBarBehavior.floating,
//         ),
//       );
//     }
//   }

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
//           'Add Payment Method',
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
//                   child: SingleChildScrollView(
//                     padding: const EdgeInsets.all(AppDimensions.paddingM),
//                     child: Form(
//                       key: _formKey,
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           // 1. EXTRACTED TYPE SWITCHER SEGMENT
//                           PaymentTypeSelector(
//                             selectedType: _selectedMethodType,
//                             onTypeChanged: (type) {
//                               setState(() {
//                                 _selectedMethodType = type;
//                               });
//                             },
//                           ),
//                           AppDimensions.gapXL,

//                           // 2. DYNAMIC FORM CONDITIONAL ROUTER
//                           if (_selectedMethodType == 'card')
//                             CardPaymentForm(
//                               nameController: _cardNameController,
//                               numberController: _cardNumberController,
//                               expiryController: _cardExpiryController,
//                               cvvController: _cardCvvController,
//                             )
//                           else
//                             MobileMoneyPaymentForm(
//                               phoneController: _phoneController,
//                               selectedProvider: _selectedMobileProvider,
//                               onProviderChanged: (provider) {
//                                 setState(() {
//                                   _selectedMobileProvider =
//                                       provider ?? 'M-Pesa';
//                                 });
//                               },
//                             ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),

//                 // 3. PERSISTENT TRANSACTIONAL ARCHOR BUTTON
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
//                     child: FilledButton(
//                       onPressed: _handleSave,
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
//                         _selectedMethodType == 'card'
//                             ? 'Link Secure Card'
//                             : 'Authorize Mobile Account',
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
import '../../../../core/extensions/build_context_extensions.dart'; // 1. Imported the BuildContextX extension
import '../../../../core/widgets/app_button.dart';
import '../widgets/add_payment/card_payment_form.dart';
import '../widgets/add_payment/mobile_money_payment_form.dart';
import '../widgets/add_payment/payment_type_selector.dart';

class AddPaymentMethodScreen extends StatefulWidget {
  const AddPaymentMethodScreen({super.key});

  @override
  State<AddPaymentMethodScreen> createState() => _AddPaymentMethodScreenState();
}

class _AddPaymentMethodScreenState extends State<AddPaymentMethodScreen> {
  String _selectedMethodType = 'card';
  final _formKey = GlobalKey<FormState>();

  final _cardNameController = TextEditingController();
  final _cardNumberController = TextEditingController();
  final _cardExpiryController = TextEditingController();
  final _cardCvvController = TextEditingController();
  final _phoneController = TextEditingController();
  String _selectedMobileProvider = 'M-Pesa';

  @override
  void dispose() {
    _cardNameController.dispose();
    _cardNumberController.dispose();
    _cardExpiryController.dispose();
    _cardCvvController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _handleSave() {
    if (_formKey.currentState!.validate()) {
      Map<String, dynamic> payload = {};
      if (_selectedMethodType == 'card') {
        payload = {
          'type': 'card',
          'cardholderName': _cardNameController.text.trim(),
          'cardNumber': _cardNumberController.text.replaceAll(' ', ''),
          'expiry': _cardExpiryController.text.trim(),
        };
      } else {
        payload = {
          'type': 'mobile_money',
          'provider': _selectedMobileProvider,
          'phoneNumber': _phoneController.text.trim(),
        };
      }

      Navigator.pop(context, payload);

      // 2. Clean up snackbar logic using the extension method shortcut
      context.showSnackBar(
        '$_selectedMobileProvider method linked successfully',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Note: Removed 'final theme = Theme.of(context);' entirely

    return Scaffold(
      backgroundColor:
          context.colorScheme.surface, // 3. Used context shortcut directly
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
          'Add Payment Method',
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
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(AppDimensions.paddingM),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          PaymentTypeSelector(
                            selectedType: _selectedMethodType,
                            onTypeChanged: (type) {
                              setState(() {
                                _selectedMethodType = type;
                              });
                            },
                          ),
                          AppDimensions.gapXL,
                          if (_selectedMethodType == 'card')
                            CardPaymentForm(
                              nameController: _cardNameController,
                              numberController: _cardNumberController,
                              expiryController: _cardExpiryController,
                              cvvController: _cardCvvController,
                            )
                          else
                            MobileMoneyPaymentForm(
                              phoneController: _phoneController,
                              selectedProvider: _selectedMobileProvider,
                              onProviderChanged: (provider) {
                                setState(() {
                                  _selectedMobileProvider =
                                      provider ?? 'M-Pesa';
                                });
                              },
                            ),
                        ],
                      ),
                    ),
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
                    text: _selectedMethodType == 'card'
                        ? 'Link Secure Card'
                        : 'Authorize Mobile Account',
                    onPressed: _handleSave,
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
