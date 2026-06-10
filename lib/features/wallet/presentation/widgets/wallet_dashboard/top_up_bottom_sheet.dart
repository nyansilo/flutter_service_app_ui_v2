// import 'package:flutter/material.dart';
// import '../../../../../core/constants/app_dimensions.dart';

// class TopUpBottomSheet extends StatefulWidget {
//   const TopUpBottomSheet({super.key});

//   @override
//   State<TopUpBottomSheet> createState() => _TopUpBottomSheetState();
// }

// class _TopUpBottomSheetState extends State<TopUpBottomSheet> {
//   final TextEditingController _amountController = TextEditingController();
//   String _selectedChannel = 'M-Pesa';
//   String? _selectedPresetAmount;

//   final List<String> _presetAmounts = ['10,000', '30,000', '50,000', '100,000'];
//   final List<Map<String, String>> _channels = [
//     {'name': 'M-Pesa', 'subtitle': 'Vodacom STK Push'},
//     {'name': 'Tigo Pesa', 'subtitle': 'Tigo STK Push'},
//     {'name': 'Airtel Money', 'subtitle': 'Airtel STK Push'},
//     {'name': 'Credit Card', 'subtitle': 'Visa / Mastercard'},
//   ];

//   @override
//   void dispose() {
//     _amountController.dispose();
//     super.dispose();
//   }

//   void _selectPreset(String amount) {
//     setState(() {
//       _selectedPresetAmount = amount;
//       _amountController.text = amount.replaceAll(',', '');
//     });
//   }

//   void _executeTopUpTransaction() {
//     final amountText = _amountController.text.trim();
//     if (amountText.isEmpty || double.tryParse(amountText) == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Please enter a valid amount to top up'),
//           behavior: SnackBarBehavior.floating,
//         ),
//       );
//       return;
//     }

//     final Map<String, dynamic> checkoutPayload = {
//       'amount': amountText,
//       'payment_channel': _selectedChannel,
//       'timestamp': DateTime.now().toIso8601String(),
//     };

//     Navigator.pop(context, checkoutPayload);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final mediaQuery = MediaQuery.of(context);
//     final screenHeight = mediaQuery.size.height;

//     return Container(
//       // Caps sheet height to 85% max viewport defensively to prevent absolute fullscreen takeover
//       constraints: BoxConstraints(maxHeight: screenHeight * 0.85),
//       padding: EdgeInsets.only(
//         left: AppDimensions.paddingM,
//         right: AppDimensions.paddingM,
//         top: AppDimensions
//             .paddingS, // Tighter top spacing to match the new header row
//         bottom: mediaQuery.viewInsets.bottom + AppDimensions.paddingM,
//       ),
//       decoration: BoxDecoration(
//         color: theme.colorScheme.surface,
//         borderRadius: const BorderRadius.vertical(
//           top: Radius.circular(AppDimensions.radiusXL),
//         ),
//       ),
//       child: SafeArea(
//         child: Align(
//           alignment: Alignment.topCenter,
//           child: ConstrainedBox(
//             constraints: const BoxConstraints(
//               maxWidth: AppDimensions.maxDashboardWidth,
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // SECTION 1: UX ACCESSIBILITY HEADER ROW
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       'Top Up Wallet',
//                       style: theme.textTheme.titleMedium?.copyWith(
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     IconButton(
//                       icon: Icon(
//                         Icons.close_rounded,
//                         size: AppDimensions.iconS,
//                         color: theme.colorScheme.onSurfaceVariant,
//                       ),
//                       onPressed: () =>
//                           Navigator.pop(context), // Clear structural exit point
//                       style: IconButton.styleFrom(
//                         backgroundColor: theme
//                             .colorScheme
//                             .surfaceContainerHighest
//                             .withValues(alpha: 0.4),
//                       ),
//                     ),
//                   ],
//                 ),
//                 AppDimensions.gapXS,

//                 Text(
//                   'Select a preset balance milestone or input a manual amount to fund your digital balance securely.',
//                   style: theme.textTheme.bodySmall?.copyWith(
//                     color: theme.colorScheme.onSurfaceVariant,
//                   ),
//                 ),
//                 AppDimensions.gapM,

//                 // SECTION 2: SCROLLABLE LAYOUT BODY CONTENT
//                 Expanded(
//                   child: SingleChildScrollView(
//                     physics: const ClampingScrollPhysics(),
//                     child: Column(
//                       mainAxisSize: MainAxisSize.min,
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         // Custom Amount Entry Row Infrastructure
//                         TextField(
//                           controller: _amountController,
//                           keyboardType: TextInputType.number,
//                           onChanged: (val) {
//                             if (_selectedPresetAmount != null) {
//                               setState(() => _selectedPresetAmount = null);
//                             }
//                           },
//                           decoration: InputDecoration(
//                             labelText: 'Enter Amount (TSh)',
//                             prefixText: 'TSh ',
//                             prefixStyle: TextStyle(
//                               color: theme.colorScheme.primary,
//                               fontWeight: FontWeight.bold,
//                             ),
//                             border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(
//                                 AppDimensions.radiusM,
//                               ),
//                             ),
//                           ),
//                         ),
//                         AppDimensions.gapS,

//                         // Horizontal Preset Quick Chips List
//                         SingleChildScrollView(
//                           scrollDirection: Axis.horizontal,
//                           child: Row(
//                             children: _presetAmounts.map((amount) {
//                               final isSelected =
//                                   _selectedPresetAmount == amount;
//                               return Padding(
//                                 padding: const EdgeInsets.only(
//                                   right: AppDimensions.paddingS,
//                                 ),
//                                 child: ChoiceChip(
//                                   label: Text('TSh $amount'),
//                                   selected: isSelected,
//                                   onSelected: (_) => _selectPreset(amount),
//                                   selectedColor:
//                                       theme.colorScheme.primaryContainer,
//                                   labelStyle: TextStyle(
//                                     color: isSelected
//                                         ? theme.colorScheme.onPrimaryContainer
//                                         : theme.colorScheme.onSurface,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               );
//                             }).toList(),
//                           ),
//                         ),
//                         AppDimensions.gapL,

//                         Text(
//                           'Select Payment Method Channel',
//                           style: theme.textTheme.titleSmall?.copyWith(
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         AppDimensions.gapS,

//                         // Payment Options Stream Configuration Matrix
//                         RadioGroup<String>(
//                           groupValue: _selectedChannel,
//                           onChanged: (val) {
//                             if (val != null) {
//                               setState(() => _selectedChannel = val);
//                             }
//                           },
//                           child: Column(
//                             mainAxisSize: MainAxisSize.min,
//                             children: _channels.map((channel) {
//                               final name = channel['name']!;
//                               final subtitle = channel['subtitle']!;
//                               final isSelected = _selectedChannel == name;

//                               return Padding(
//                                 padding: const EdgeInsets.only(
//                                   bottom: AppDimensions.paddingS,
//                                 ),
//                                 child: Material(
//                                   type: MaterialType.canvas,
//                                   color: isSelected
//                                       ? theme.colorScheme.primary.withValues(
//                                           alpha: 0.04,
//                                         )
//                                       : Colors.transparent,
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(
//                                       AppDimensions.radiusM,
//                                     ),
//                                     side: BorderSide(
//                                       color: isSelected
//                                           ? theme.colorScheme.primary
//                                           : theme.colorScheme.outlineVariant
//                                                 .withValues(alpha: 0.5),
//                                       width: isSelected
//                                           ? AppDimensions.borderThicknessMedium
//                                           : AppDimensions.borderThicknessThin,
//                                     ),
//                                   ),
//                                   clipBehavior: Clip.antiAlias,
//                                   child: RadioListTile<String>(
//                                     value: name,
//                                     selected: isSelected,
//                                     title: Text(
//                                       name,
//                                       style: const TextStyle(
//                                         fontWeight: FontWeight.bold,
//                                       ),
//                                     ),
//                                     subtitle: Text(subtitle),
//                                     activeColor: theme.colorScheme.primary,
//                                     controlAffinity:
//                                         ListTileControlAffinity.trailing,
//                                   ),
//                                 ),
//                               );
//                             }).toList(),
//                           ),
//                         ),
//                         AppDimensions.gapL,
//                       ],
//                     ),
//                   ),
//                 ),
//                 AppDimensions.gapS,

//                 // SECTION 3: STICKY FOOTER INTERACTION TRIGGER ACTION
//                 SizedBox(
//                   width: double.infinity,
//                   child: FilledButton(
//                     onPressed: _executeTopUpTransaction,
//                     style: FilledButton.styleFrom(
//                       padding: const EdgeInsets.symmetric(
//                         vertical: AppDimensions.paddingM,
//                       ),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(
//                           AppDimensions.radiusM,
//                         ),
//                       ),
//                     ),
//                     child: const Text(
//                       'Proceed to Pay',
//                       style: TextStyle(fontWeight: FontWeight.bold),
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
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart'; // Imported context layer shortcuts

class TopUpBottomSheet extends StatefulWidget {
  const TopUpBottomSheet({super.key});

  @override
  State<TopUpBottomSheet> createState() => _TopUpBottomSheetState();
}

class _TopUpBottomSheetState extends State<TopUpBottomSheet> {
  final TextEditingController _amountController = TextEditingController();
  String _selectedChannel = 'M-Pesa';
  String? _selectedPresetAmount;

  final List<String> _presetAmounts = ['10,000', '30,000', '50,000', '100,000'];
  final List<Map<String, String>> _channels = [
    {'name': 'M-Pesa', 'subtitle': 'Vodacom STK Push'},
    {'name': 'Tigo Pesa', 'subtitle': 'Tigo STK Push'},
    {'name': 'Airtel Money', 'subtitle': 'Airtel STK Push'},
    {'name': 'Credit Card', 'subtitle': 'Visa / Mastercard'},
  ];

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  void _selectPreset(String amount) {
    setState(() {
      _selectedPresetAmount = amount;
      _amountController.text = amount.replaceAll(',', '');
    });
  }

  void _executeTopUpTransaction() {
    final amountText = _amountController.text.trim();
    if (amountText.isEmpty || double.tryParse(amountText) == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid amount to top up'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final Map<String, dynamic> checkoutPayload = {
      'amount': amountText,
      'payment_channel': _selectedChannel,
      'timestamp': DateTime.now().toIso8601String(),
    };

    Navigator.pop(context, checkoutPayload);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      // Caps sheet height to 85% max viewport using context extension layout metrics
      constraints: BoxConstraints(maxHeight: context.screenHeight * 0.85),
      padding: EdgeInsets.only(
        left: AppDimensions.paddingM,
        right: AppDimensions.paddingM,
        top: AppDimensions.paddingS,
        // Adapts dynamically to keyboard states using the viewInsets extension property
        bottom: context.viewInsetsBottom + AppDimensions.paddingM,
      ),
      decoration: BoxDecoration(
        color: context.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppDimensions.radiusXL),
        ),
      ),
      child: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppDimensions.maxDashboardWidth,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // SECTION 1: UX ACCESSIBILITY HEADER ROW
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Top Up Wallet',
                      style: context.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        Icons.close_rounded,
                        size: AppDimensions.iconS,
                        color: context.colorScheme.onSurfaceVariant,
                      ),
                      onPressed: () => Navigator.pop(context),
                      style: IconButton.styleFrom(
                        backgroundColor: context
                            .colorScheme
                            .surfaceContainerHighest
                            .withValues(alpha: 0.4),
                      ),
                    ),
                  ],
                ),
                AppDimensions.gapXS,

                Text(
                  'Select a preset balance milestone or input a manual amount to fund your digital balance securely.',
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
                AppDimensions.gapM,

                // SECTION 2: SCROLLABLE LAYOUT BODY CONTENT
                Expanded(
                  child: SingleChildScrollView(
                    physics: const ClampingScrollPhysics(),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Custom Amount Entry Row Infrastructure
                        TextField(
                          controller: _amountController,
                          keyboardType: TextInputType.number,
                          onChanged: (val) {
                            if (_selectedPresetAmount != null) {
                              setState(() => _selectedPresetAmount = null);
                            }
                          },
                          decoration: InputDecoration(
                            labelText: 'Enter Amount (TSh)',
                            prefixText: 'TSh ',
                            prefixStyle: TextStyle(
                              color: context.colorScheme.primary,
                              fontWeight: FontWeight.bold,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                AppDimensions.radiusM,
                              ),
                            ),
                          ),
                        ),
                        AppDimensions.gapS,

                        // Horizontal Preset Quick Chips List
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: _presetAmounts.map((amount) {
                              final isSelected =
                                  _selectedPresetAmount == amount;
                              return Padding(
                                padding: const EdgeInsets.only(
                                  right: AppDimensions.paddingS,
                                ),
                                child: ChoiceChip(
                                  label: Text('TSh $amount'),
                                  selected: isSelected,
                                  onSelected: (_) => _selectPreset(amount),
                                  selectedColor:
                                      context.colorScheme.primaryContainer,
                                  labelStyle: TextStyle(
                                    color: isSelected
                                        ? context.colorScheme.onPrimaryContainer
                                        : context.colorScheme.onSurface,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                        AppDimensions.gapL,

                        Text(
                          'Select Payment Method Channel',
                          style: context.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        AppDimensions.gapS,

                        // Payment Options Stream Configuration Matrix
                        RadioGroup<String>(
                          groupValue: _selectedChannel,
                          onChanged: (val) {
                            if (val != null) {
                              setState(() => _selectedChannel = val);
                            }
                          },
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: _channels.map((channel) {
                              final name = channel['name']!;
                              final subtitle = channel['subtitle']!;
                              final isSelected = _selectedChannel == name;

                              return Padding(
                                padding: const EdgeInsets.only(
                                  bottom: AppDimensions.paddingS,
                                ),
                                child: Material(
                                  type: MaterialType.canvas,
                                  color: isSelected
                                      ? context.colorScheme.primary.withValues(
                                          alpha: 0.04,
                                        )
                                      : Colors.transparent,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                      AppDimensions.radiusM,
                                    ),
                                    side: BorderSide(
                                      color: isSelected
                                          ? context.colorScheme.primary
                                          : context.colorScheme.outlineVariant
                                                .withValues(alpha: 0.5),
                                      width: isSelected
                                          ? AppDimensions.borderThicknessMedium
                                          : AppDimensions.borderThicknessThin,
                                    ),
                                  ),
                                  clipBehavior: Clip.antiAlias,
                                  child: RadioListTile<String>(
                                    value: name,
                                    selected: isSelected,
                                    title: Text(
                                      name,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    subtitle: Text(subtitle),
                                    activeColor: context.colorScheme.primary,
                                    controlAffinity:
                                        ListTileControlAffinity.trailing,
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                        AppDimensions.gapL,
                      ],
                    ),
                  ),
                ),
                AppDimensions.gapS,

                // SECTION 3: STICKY FOOTER INTERACTION TRIGGER ACTION
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _executeTopUpTransaction,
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
                    child: const Text(
                      'Proceed to Pay',
                      style: TextStyle(fontWeight: FontWeight.bold),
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
