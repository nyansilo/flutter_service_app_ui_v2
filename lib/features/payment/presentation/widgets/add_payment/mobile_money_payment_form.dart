// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// import '../../../../../core/constants/app_dimensions.dart';

// class MobileMoneyPaymentForm extends StatelessWidget {
//   final TextEditingController phoneController;
//   final String selectedProvider;
//   final ValueChanged<String?> onProviderChanged;

//   const MobileMoneyPaymentForm({
//     super.key,
//     required this.phoneController,
//     required this.selectedProvider,
//     required this.onProviderChanged,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final providers = ['M-Pesa', 'Tigo Pesa', 'Airtel Money', 'HaloPesa'];

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           'Select Provider Network',
//           style: theme.textTheme.bodyMedium?.copyWith(
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         AppDimensions.gapXS,
//         DropdownButtonFormField<String>(
//           initialValue: selectedProvider,
//           style: theme.textTheme.bodyMedium?.copyWith(
//             color: theme.colorScheme.onSurface,
//           ),
//           decoration: InputDecoration(
//             filled: true,
//             fillColor: theme.colorScheme.surfaceContainerLow,
//             prefixIcon: Icon(
//               Icons.account_balance_wallet_rounded,
//               size: 20,
//               color: theme.colorScheme.primary,
//             ),
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(AppDimensions.radiusM),
//               borderSide: BorderSide(color: theme.colorScheme.outlineVariant),
//             ),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(AppDimensions.radiusM),
//               borderSide: BorderSide(color: theme.colorScheme.outlineVariant),
//             ),
//           ),
//           items: providers
//               .map((p) => DropdownMenuItem(value: p, child: Text(p)))
//               .toList(),
//           onChanged: onProviderChanged,
//         ),
//         AppDimensions.gapM,

//         Text(
//           'Registered Mobile Number',
//           style: theme.textTheme.bodyMedium?.copyWith(
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         AppDimensions.gapXS,
//         TextFormField(
//           controller: phoneController,
//           keyboardType: TextInputType.phone,
//           style: theme.textTheme.bodyMedium,
//           inputFormatters: [FilteringTextInputFormatter.digitsOnly],
//           decoration: InputDecoration(
//             hintText: 'e.g., 0712345678',
//             prefixIcon: Icon(
//               Icons.phone_iphone_rounded,
//               size: 20,
//               color: theme.colorScheme.onSurfaceVariant,
//             ),
//             filled: true,
//             fillColor: theme.colorScheme.surfaceContainerLow,
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(AppDimensions.radiusM),
//               borderSide: BorderSide(color: theme.colorScheme.outlineVariant),
//             ),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(AppDimensions.radiusM),
//               borderSide: BorderSide(color: theme.colorScheme.outlineVariant),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(AppDimensions.radiusM),
//               borderSide: BorderSide(
//                 color: theme.colorScheme.primary,
//                 width: 1.5,
//               ),
//             ),
//             errorBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(AppDimensions.radiusM),
//               borderSide: BorderSide(color: theme.colorScheme.error),
//             ),
//           ),
//           validator: (val) {
//             if (val == null || val.isEmpty) return 'Phone number required';
//             if (val.length < 10) return 'Enter a valid mobile operator number';
//             return null;
//           },
//         ),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart';

class MobileMoneyPaymentForm extends StatelessWidget {
  final TextEditingController phoneController;
  final String selectedProvider;
  final ValueChanged<String?> onProviderChanged;

  const MobileMoneyPaymentForm({
    super.key,
    required this.phoneController,
    required this.selectedProvider,
    required this.onProviderChanged,
  });

  @override
  Widget build(BuildContext context) {
    final providers = ['M-Pesa', 'Tigo Pesa', 'Airtel Money', 'HaloPesa'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select Provider Network',
          style: context.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        AppDimensions.gapXS,
        DropdownButtonFormField<String>(
          initialValue: selectedProvider,
          style: context.textTheme.bodyMedium?.copyWith(
            color: context.colorScheme.onSurface,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: context.colorScheme.surfaceContainerLow,
            prefixIcon: Icon(
              Icons.account_balance_wallet_rounded,
              size: AppDimensions.iconM,
              color: context.colorScheme.primary,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppDimensions.radiusM),
              borderSide: BorderSide(color: context.colorScheme.outlineVariant),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppDimensions.radiusM),
              borderSide: BorderSide(color: context.colorScheme.outlineVariant),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppDimensions.radiusM),
              borderSide: BorderSide(
                color: context.colorScheme.primary,
                width: AppDimensions.borderWidthThin,
              ),
            ),
          ),
          items: providers
              .map((p) => DropdownMenuItem(value: p, child: Text(p)))
              .toList(),
          onChanged: onProviderChanged,
        ),
        AppDimensions.gapM,

        Text(
          'Registered Mobile Number',
          style: context.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        AppDimensions.gapXS,
        TextFormField(
          controller: phoneController,
          keyboardType: TextInputType.phone,
          style: context.textTheme.bodyMedium,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: InputDecoration(
            hintText: 'e.g., 0712345678',
            prefixIcon: Icon(
              Icons.phone_iphone_rounded,
              size: AppDimensions.iconM,
              color: context.colorScheme.onSurfaceVariant,
            ),
            filled: true,
            fillColor: context.colorScheme.surfaceContainerLow,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppDimensions.radiusM),
              borderSide: BorderSide(color: context.colorScheme.outlineVariant),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppDimensions.radiusM),
              borderSide: BorderSide(color: context.colorScheme.outlineVariant),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppDimensions.radiusM),
              borderSide: BorderSide(
                color: context.colorScheme.primary,
                width: AppDimensions.borderWidthThin,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppDimensions.radiusM),
              borderSide: BorderSide(color: context.colorScheme.error),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppDimensions.radiusM),
              borderSide: BorderSide(
                color: context.colorScheme.error,
                width: AppDimensions.borderWidthThin,
              ),
            ),
          ),
          validator: (val) {
            if (val == null || val.isEmpty) return 'Phone number required';
            if (val.length < 10) return 'Enter a valid mobile operator number';
            return null;
          },
        ),
      ],
    );
  }
}
