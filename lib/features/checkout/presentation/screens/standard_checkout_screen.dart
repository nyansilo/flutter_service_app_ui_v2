// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';
// import '../../../booking/presentation/widgets/detail/booking_price_breakdown.dart';
// import '../widgets/payment_selector_card.dart';

// class StandardCheckoutScreen extends StatefulWidget {
//   final Map<String, dynamic> serviceData;

//   const StandardCheckoutScreen({super.key, required this.serviceData});

//   @override
//   State<StandardCheckoutScreen> createState() => _StandardCheckoutScreenState();
// }

// class _StandardCheckoutScreenState extends State<StandardCheckoutScreen> {
//   String _selectedPaymentMethod = 'm_pesa';
//   DateTime? _selectedDate;
//   TimeOfDay? _selectedTime;
//   final TextEditingController _notesController = TextEditingController();

//   @override
//   void dispose() {
//     _notesController.dispose();
//     super.dispose();
//   }

//   Future<void> _selectDate(BuildContext context) async {
//     final DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now().add(const Duration(days: 1)),
//       firstDate: DateTime.now(),
//       lastDate: DateTime.now().add(const Duration(days: 90)),
//     );
//     if (picked != null && picked != _selectedDate) {
//       setState(() => _selectedDate = picked);
//     }
//   }

//   Future<void> _selectTime(BuildContext context) async {
//     final TimeOfDay? picked = await showTimePicker(
//       context: context,
//       initialTime: const TimeOfDay(hour: 9, minute: 0),
//     );
//     if (picked != null && picked != _selectedTime) {
//       setState(() => _selectedTime = picked);
//     }
//   }

//   void _confirmStandardBooking() {
//     if (_selectedDate == null || _selectedTime == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Please select a preferred date and time slot.'),
//           backgroundColor: Colors.orange,
//         ),
//       );
//       return;
//     }

//     // Compile active client transaction map object
//     final appointmentPayload = {
//       'serviceId': widget.serviceData['id'],
//       'serviceName': widget.serviceData['title'],
//       'basePrice': widget.serviceData['price'],
//       'scheduledDate': _selectedDate!.toIso8601String().split('T')[0],
//       'scheduledTime':
//           '${_selectedTime!.hour}:${_selectedTime!.minute.toString().padLeft(2, '0')}',
//       'paymentMethod': _selectedPaymentMethod,
//       'userNotes': _notesController.text.trim(),
//     };

//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) =>
//           const Center(child: CircularProgressIndicator.adaptive()),
//     );

//     // Pipeline dispatch engine execution loop
//     Future.delayed(const Duration(seconds: 2), () {
//       if (mounted) {
//         Navigator.pop(context); // Dismiss loader
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text(
//               'Booking Confirmed for ${appointmentPayload['serviceName']}!',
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
//     final service = widget.serviceData;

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
//           'Book Appointment',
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
//                       // SECTION 1: Service Static Context Identification Card
//                       Container(
//                         padding: const EdgeInsets.all(AppDimensions.paddingM),
//                         decoration: BoxDecoration(
//                           color: theme.colorScheme.surfaceContainerLow,
//                           borderRadius: BorderRadius.circular(
//                             AppDimensions.radiusXL,
//                           ),
//                         ),
//                         child: Row(
//                           children: [
//                             Icon(
//                               Icons.gavel_rounded,
//                               color: theme.colorScheme.primary,
//                               size: 32,
//                             ),
//                             AppDimensions.gapM,
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text(
//                                     service['title'] ?? 'Selected Service',
//                                     style: theme.textTheme.titleSmall?.copyWith(
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                   const SizedBox(height: 2),
//                                   Text(
//                                     service['provider'] ??
//                                         'Provider Network Partner',
//                                     style: theme.textTheme.bodyMedium?.copyWith(
//                                       color: theme.colorScheme.onSurfaceVariant,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       AppDimensions.gapL,

//                       // SECTION 2: Dynamic Schedule Parameters (Mandatory Inputs)
//                       Text(
//                         'Select Schedule Slot',
//                         style: theme.textTheme.titleSmall?.copyWith(
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       AppDimensions.gapS,
//                       Row(
//                         children: [
//                           Expanded(
//                             child: OutlinedButton.icon(
//                               onPressed: () => _selectDate(context),
//                               icon: const Icon(
//                                 Icons.calendar_month_rounded,
//                                 size: 18,
//                               ),
//                               label: Text(
//                                 _selectedDate == null
//                                     ? 'Pick Date'
//                                     : '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
//                               ),
//                             ),
//                           ),
//                           AppDimensions.gapM,
//                           Expanded(
//                             child: OutlinedButton.icon(
//                               onPressed: () => _selectTime(context),
//                               icon: const Icon(
//                                 Icons.access_time_rounded,
//                                 size: 18,
//                               ),
//                               label: Text(
//                                 _selectedTime == null
//                                     ? 'Pick Time'
//                                     : _selectedTime!.format(context),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                       AppDimensions.gapL,

//                       // SECTION 3: Local Mobile Money Channels Gateway
//                       Text(
//                         'Payment Methods',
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

//                       // SECTION 4: Custom Notes/Instructions
//                       Text(
//                         'Special Requirements (Optional)',
//                         style: theme.textTheme.titleSmall?.copyWith(
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       AppDimensions.gapS,
//                       TextField(
//                         controller: _notesController,
//                         maxLines: 3,
//                         decoration: InputDecoration(
//                           hintText:
//                               'Add any specific requests or preparation layout descriptions...',
//                           hintStyle: theme.textTheme.bodyMedium?.copyWith(
//                             color: theme.colorScheme.outline,
//                           ),
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(
//                               AppDimensions.radiusM,
//                             ),
//                           ),
//                           filled: true,
//                           fillColor: theme.colorScheme.surfaceContainerLow,
//                         ),
//                       ),
//                       AppDimensions.gapL,

//                       // SECTION 5: Reused Pricing Calculator Ledger Component
//                       BookingPriceBreakdown(
//                         rawPrice: service['price'] ?? 'TSh 0',
//                       ),
//                     ],
//                   ),
//                 ),

//                 // Bottom CTA Button Anchor Block
//                 Container(
//                   padding: const EdgeInsets.all(AppDimensions.paddingM),
//                   decoration: BoxDecoration(
//                     color: theme.colorScheme.surface,
//                     border: Border(
//                       top: BorderSide(
//                         color: theme.colorScheme.outlineVariant,
//                         width: 0.5,
//                       ),
//                     ),
//                   ),
//                   child: SizedBox(
//                     width: double.infinity,
//                     child: FilledButton(
//                       onPressed: _confirmStandardBooking,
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
//                         'Confirm Appointment',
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
import '../widgets/payment_selector_card.dart';

class StandardCheckoutScreen extends StatefulWidget {
  final Map<String, dynamic> serviceData;

  const StandardCheckoutScreen({super.key, required this.serviceData});

  @override
  State<StandardCheckoutScreen> createState() => _StandardCheckoutScreenState();
}

class _StandardCheckoutScreenState extends State<StandardCheckoutScreen> {
  String _selectedPaymentMethod = 'm_pesa';
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  final TextEditingController _notesController = TextEditingController();

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 90)),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 9, minute: 0),
    );
    if (picked != null && picked != _selectedTime) {
      setState(() => _selectedTime = picked);
    }
  }

  void _confirmStandardBooking() {
    if (_selectedDate == null || _selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a preferred date and time slot.'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    // Compile active client transaction map object
    final appointmentPayload = {
      'serviceId': widget.serviceData['id'],
      'serviceName': widget.serviceData['title'],
      'basePrice': widget.serviceData['price'],
      'scheduledDate': _selectedDate!.toIso8601String().split('T')[0],
      'scheduledTime':
          '${_selectedTime!.hour}:${_selectedTime!.minute.toString().padLeft(2, '0')}',
      'paymentMethod': _selectedPaymentMethod,
      'userNotes': _notesController.text.trim(),
    };

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) =>
          const Center(child: CircularProgressIndicator.adaptive()),
    );

    // Pipeline dispatch engine execution loop
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.pop(context); // Dismiss loader
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Booking Confirmed for ${appointmentPayload['serviceName']}!',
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
    final service = widget.serviceData;

    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: context.colorScheme.surface,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: context.colorScheme.onSurface,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Book Appointment',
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
                      // SECTION 1: Service Static Context Identification Card
                      Container(
                        padding: const EdgeInsets.all(AppDimensions.paddingM),
                        decoration: BoxDecoration(
                          color: context.colorScheme.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radiusXL,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.gavel_rounded,
                              color: context.colorScheme.primary,
                              size: 32,
                            ),
                            AppDimensions.gapM,
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    service['title'] ?? 'Selected Service',
                                    style: context.textTheme.titleSmall
                                        ?.copyWith(fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    service['provider'] ??
                                        'Provider Network Partner',
                                    style: context.textTheme.bodyMedium
                                        ?.copyWith(
                                          color: context
                                              .colorScheme
                                              .onSurfaceVariant,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      AppDimensions.gapL,

                      // SECTION 2: Dynamic Schedule Parameters (Mandatory Inputs)
                      Text(
                        'Select Schedule Slot',
                        style: context.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      AppDimensions.gapS,
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () => _selectDate(context),
                              icon: const Icon(
                                Icons.calendar_month_rounded,
                                size: 18,
                              ),
                              label: Text(
                                _selectedDate == null
                                    ? 'Pick Date'
                                    : '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
                              ),
                            ),
                          ),
                          AppDimensions.gapM,
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () => _selectTime(context),
                              icon: const Icon(
                                Icons.access_time_rounded,
                                size: 18,
                              ),
                              label: Text(
                                _selectedTime == null
                                    ? 'Pick Time'
                                    : _selectedTime!.format(context),
                              ),
                            ),
                          ),
                        ],
                      ),
                      AppDimensions.gapL,

                      // SECTION 3: Local Mobile Money Channels Gateway
                      Text(
                        'Payment Methods',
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

                      // SECTION 4: Custom Notes/Instructions
                      Text(
                        'Special Requirements (Optional)',
                        style: context.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      AppDimensions.gapS,
                      TextField(
                        controller: _notesController,
                        maxLines: 3,
                        decoration: InputDecoration(
                          hintText:
                              'Add any specific requests or preparation layout descriptions...',
                          hintStyle: context.textTheme.bodyMedium?.copyWith(
                            color: context.colorScheme.outline,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(
                              AppDimensions.radiusM,
                            ),
                          ),
                          filled: true,
                          fillColor: context.colorScheme.surfaceContainerLow,
                        ),
                      ),
                      AppDimensions.gapL,

                      // SECTION 5: Reused Pricing Calculator Ledger Component
                      BookingPriceBreakdown(
                        rawPrice: service['price'] ?? 'TSh 0',
                      ),
                    ],
                  ),
                ),

                // Bottom CTA Button Anchor Block
                Container(
                  padding: const EdgeInsets.all(AppDimensions.paddingM),
                  decoration: BoxDecoration(
                    color: context.colorScheme.surface,
                    border: Border(
                      top: BorderSide(
                        color: context.colorScheme.outlineVariant,
                        width: 0.5,
                      ),
                    ),
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: _confirmStandardBooking,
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
                        'Confirm Appointment',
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
