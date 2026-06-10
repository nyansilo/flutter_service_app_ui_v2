import 'package:flutter/material.dart';

import '../../../../../core/constants/app_dimensions.dart';
import '../payment_methods/payment_section_header.dart';
import 'payment_card_skeleton.dart';

class SavedPaymentMethodsLoadingView extends StatelessWidget {
  const SavedPaymentMethodsLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      physics:
          const NeverScrollableScrollPhysics(), // Prevent scrolling while loading
      children: [
        const PaymentSectionHeader(text: 'Mobile Money Accounts'),
        AppDimensions.gapS,
        const PaymentCardSkeleton(),
        AppDimensions.gapM,
        const PaymentCardSkeleton(),
        AppDimensions.gapXL,
        const PaymentSectionHeader(text: 'Saved Cards'),
        AppDimensions.gapS,
        const PaymentCardSkeleton(),
      ],
    );
  }
}
