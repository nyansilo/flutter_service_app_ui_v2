// import 'package:flutter/material.dart';

// class PaymentSectionHeader extends StatelessWidget {
//   final String text;

//   const PaymentSectionHeader({super.key, required this.text});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     return Text(
//       text,
//       style: theme.textTheme.titleSmall?.copyWith(
//         fontWeight: FontWeight.bold,
//         color: theme.colorScheme.onSurfaceVariant,
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../../../core/extensions/build_context_extensions.dart';

class PaymentSectionHeader extends StatelessWidget {
  final String text;

  const PaymentSectionHeader({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: context.textTheme.titleSmall?.copyWith(
        fontWeight: FontWeight.bold,
        color: context.colorScheme.onSurfaceVariant,
      ),
    );
  }
}
