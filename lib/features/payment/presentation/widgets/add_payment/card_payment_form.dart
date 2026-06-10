// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// import '../../../../../core/constants/app_dimensions.dart';
// import 'card_expiry_input_formatter.dart';
// import 'card_number_input_formatter.dart';

// class CardPaymentForm extends StatelessWidget {
//   final TextEditingController nameController;
//   final TextEditingController numberController;
//   final TextEditingController expiryController;
//   final TextEditingController cvvController;

//   const CardPaymentForm({
//     super.key,
//     required this.nameController,
//     required this.numberController,
//     required this.expiryController,
//     required this.cvvController,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         _buildFieldLabel(theme, 'Cardholder Name'),
//         AppDimensions.gapXS,
//         TextFormField(
//           controller: nameController,
//           textCapitalization: TextCapitalization.characters,
//           style: theme.textTheme.bodyMedium,
//           decoration: _buildInputDecoration(
//             theme,
//             Icons.person_outline_rounded,
//             'e.g., DANIEL GEORGE DANIEL',
//           ),
//           validator: (val) =>
//               val == null || val.isEmpty ? 'Cardholder name is required' : null,
//         ),
//         AppDimensions.gapM,

//         _buildFieldLabel(theme, 'Card Number'),
//         AppDimensions.gapXS,
//         TextFormField(
//           controller: numberController,
//           keyboardType: TextInputType.number,
//           style: theme.textTheme.bodyMedium,
//           inputFormatters: [
//             FilteringTextInputFormatter.digitsOnly,
//             LengthLimitingTextInputFormatter(16),
//             CardNumberInputFormatter(),
//           ],
//           decoration: _buildInputDecoration(
//             theme,
//             Icons.credit_card_outlined,
//             '0000 0000 0000 0000',
//           ),
//           validator: (val) => val == null || val.length < 19
//               ? 'Enter a valid 16-digit card number'
//               : null,
//         ),
//         AppDimensions.gapM,

//         Row(
//           children: [
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   _buildFieldLabel(theme, 'Expiry Date'),
//                   AppDimensions.gapXS,
//                   TextFormField(
//                     controller: expiryController,
//                     keyboardType: TextInputType.number,
//                     style: theme.textTheme.bodyMedium,
//                     inputFormatters: [
//                       FilteringTextInputFormatter.digitsOnly,
//                       LengthLimitingTextInputFormatter(4),
//                       CardExpiryInputFormatter(),
//                     ],
//                     decoration: _buildInputDecoration(
//                       theme,
//                       Icons.calendar_today_rounded,
//                       'MM/YY',
//                     ),
//                     validator: (val) =>
//                         val == null || val.length < 5 ? 'Invalid date' : null,
//                   ),
//                 ],
//               ),
//             ),
//             AppDimensions.gapM,
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   _buildFieldLabel(theme, 'Security Code (CVV)'),
//                   AppDimensions.gapXS,
//                   TextFormField(
//                     controller: cvvController,
//                     keyboardType: TextInputType.number,
//                     obscureText: true,
//                     style: theme.textTheme.bodyMedium,
//                     inputFormatters: [
//                       FilteringTextInputFormatter.digitsOnly,
//                       LengthLimitingTextInputFormatter(3),
//                     ],
//                     decoration: _buildInputDecoration(
//                       theme,
//                       Icons.lock_outline_rounded,
//                       '•••',
//                     ),
//                     validator: (val) =>
//                         val == null || val.length < 3 ? 'Required' : null,
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ],
//     );
//   }

//   Widget _buildFieldLabel(ThemeData theme, String text) => Text(
//     text,
//     style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
//   );

//   InputDecoration _buildInputDecoration(
//     ThemeData theme,
//     IconData icon,
//     String hint,
//   ) {
//     return InputDecoration(
//       hintText: hint,
//       prefixIcon: Icon(
//         icon,
//         size: 20,
//         color: theme.colorScheme.onSurfaceVariant,
//       ),
//       filled: true,
//       fillColor: theme.colorScheme.surfaceContainerLow,
//       contentPadding: const EdgeInsets.symmetric(
//         vertical: AppDimensions.paddingM,
//         horizontal: AppDimensions.paddingM,
//       ),
//       border: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(AppDimensions.radiusM),
//         borderSide: BorderSide(color: theme.colorScheme.outlineVariant),
//       ),
//       enabledBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(AppDimensions.radiusM),
//         borderSide: BorderSide(color: theme.colorScheme.outlineVariant),
//       ),
//       focusedBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(AppDimensions.radiusM),
//         borderSide: BorderSide(color: theme.colorScheme.primary, width: 1.5),
//       ),
//       errorBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(AppDimensions.radiusM),
//         borderSide: BorderSide(color: theme.colorScheme.error),
//       ),
//     );
//   }
// }

// // features/payment/widgets/add_payment/card_payment_form.dart
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import '../../../../../core/constants/app_dimensions.dart';
// import '../../../../../core/widgets/app_text_field.dart';
// import 'card_expiry_input_formatter.dart';
// import 'card_number_input_formatter.dart';

// class CardPaymentForm extends StatelessWidget {
//   final TextEditingController nameController;
//   final TextEditingController numberController;
//   final TextEditingController expiryController;
//   final TextEditingController cvvController;

//   const CardPaymentForm({
//     super.key,
//     required this.nameController,
//     required this.numberController,
//     required this.expiryController,
//     required this.cvvController,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         AppTextField(
//           label: 'Cardholder Name',
//           hintText: 'e.g., DANIEL GEORGE DANIEL',
//           controller: nameController,
//           textCapitalization: TextCapitalization.characters,
//           prefixIcon: const Icon(
//             Icons.person_outline_rounded,
//             size: AppDimensions.iconM,
//           ),
//           validator: (val) =>
//               val == null || val.isEmpty ? 'Cardholder name is required' : null,
//         ),
//         AppDimensions.gapM,
//         AppTextField(
//           label: 'Card Number',
//           hintText: '0000 0000 0000 0000',
//           controller: numberController,
//           keyboardType: TextInputType.number,
//           prefixIcon: const Icon(
//             Icons.credit_card_outlined,
//             size: AppDimensions.iconM,
//           ),
//           inputFormatters: [
//             FilteringTextInputFormatter.digitsOnly,
//             LengthLimitingTextInputFormatter(16),
//             CardNumberInputFormatter(),
//           ],
//           validator: (val) => val == null || val.length < 19
//               ? 'Enter a valid 16-digit card number'
//               : null,
//         ),
//         AppDimensions.gapM,
//         Row(
//           children: [
//             Expanded(
//               child: AppTextField(
//                 label: 'Expiry Date',
//                 hintText: 'MM/YY',
//                 controller: expiryController,
//                 keyboardType: TextInputType.number,
//                 prefixIcon: const Icon(
//                   Icons.calendar_today_rounded,
//                   size: AppDimensions.iconM,
//                 ),
//                 inputFormatters: [
//                   FilteringTextInputFormatter.digitsOnly,
//                   LengthLimitingTextInputFormatter(4),
//                   CardExpiryInputFormatter(),
//                 ],
//                 validator: (val) =>
//                     val == null || val.length < 5 ? 'Invalid date' : null,
//               ),
//             ),
//             AppDimensions.gapM,
//             Expanded(
//               child: AppTextField(
//                 label: 'Security Code (CVV)',
//                 hintText: '•••',
//                 controller: cvvController,
//                 keyboardType: TextInputType.number,
//                 obscureText: true,
//                 prefixIcon: const Icon(
//                   Icons.lock_outline_rounded,
//                   size: AppDimensions.iconM,
//                 ),
//                 inputFormatters: [
//                   FilteringTextInputFormatter.digitsOnly,
//                   LengthLimitingTextInputFormatter(3),
//                 ],
//                 validator: (val) =>
//                     val == null || val.length < 3 ? 'Required' : null,
//               ),
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart';
import '../../../../../core/widgets/app_text_field.dart';
import 'card_expiry_input_formatter.dart';
import 'card_number_input_formatter.dart';

class CardPaymentForm extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController numberController;
  final TextEditingController expiryController;
  final TextEditingController cvvController;

  const CardPaymentForm({
    super.key,
    required this.nameController,
    required this.numberController,
    required this.expiryController,
    required this.cvvController,
  });

  @override
  Widget build(BuildContext context) {
    // Leverage the custom context engine to bind icon colors contextually
    final Color descriptiveIconColor = context.colorScheme.onSurfaceVariant;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppTextField(
          label: 'Cardholder Name',
          hintText: 'e.g., DANIEL GEORGE DANIEL',
          controller: nameController,
          textCapitalization: TextCapitalization.characters,
          prefixIcon: Icon(
            Icons.person_outline_rounded,
            size: AppDimensions.iconM,
            color: descriptiveIconColor,
          ),
          validator: (val) =>
              val == null || val.isEmpty ? 'Cardholder name is required' : null,
        ),
        AppDimensions.gapM,
        AppTextField(
          label: 'Card Number',
          hintText: '0000 0000 0000 0000',
          controller: numberController,
          keyboardType: TextInputType.number,
          prefixIcon: Icon(
            Icons.credit_card_outlined,
            size: AppDimensions.iconM,
            color: descriptiveIconColor,
          ),
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(16),
            CardNumberInputFormatter(),
          ],
          validator: (val) => val == null || val.length < 19
              ? 'Enter a valid 16-digit card number'
              : null,
        ),
        AppDimensions.gapM,
        Row(
          crossAxisAlignment: CrossAxisAlignment
              .start, // Prevents asymmetrical layout buckling during field error states
          children: [
            Expanded(
              child: AppTextField(
                label: 'Expiry Date',
                hintText: 'MM/YY',
                controller: expiryController,
                keyboardType: TextInputType.number,
                prefixIcon: Icon(
                  Icons.calendar_today_rounded,
                  size: AppDimensions.iconM,
                  color: descriptiveIconColor,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(4),
                  CardExpiryInputFormatter(),
                ],
                validator: (val) =>
                    val == null || val.length < 5 ? 'Invalid date' : null,
              ),
            ),
            AppDimensions.gapM,
            Expanded(
              child: AppTextField(
                label: 'Security Code (CVV)',
                hintText: '•••',
                controller: cvvController,
                keyboardType: TextInputType.number,
                obscureText: true,
                prefixIcon: Icon(
                  Icons.lock_outline_rounded,
                  size: AppDimensions.iconM,
                  color: descriptiveIconColor,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(3),
                ],
                validator: (val) =>
                    val == null || val.length < 3 ? 'Required' : null,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
