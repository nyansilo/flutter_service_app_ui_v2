// import 'package:flutter/material.dart';
// import '../../../core/constants/app_dimensions.dart';

// class BookingCheckoutScreen extends StatefulWidget {
//   final String serviceTitle;
//   final String basePrice;

//   const BookingCheckoutScreen({
//     super.key,
//     required this.serviceTitle,
//     required this.basePrice,
//   });

//   @override
//   State<BookingCheckoutScreen> createState() => _BookingCheckoutScreenState();
// }

// class _BookingCheckoutScreenState extends State<BookingCheckoutScreen> {
//   int _selectedDateIndex = 0;
//   String _selectedTimeSlot = '10:00 AM';
//   final TextEditingController _addressController = TextEditingController();
//   final TextEditingController _notesController = TextEditingController();

//   // Generated dummy timeline data tracking the next few calendar days
//   final List<Map<String, String>> _dates = [
//     {'day': 'Mon', 'date': '01', 'month': 'Jun'},
//     {'day': 'Tue', 'date': '02', 'month': 'Jun'},
//     {'day': 'Wed', 'date': '03', 'month': 'Jun'},
//     {'day': 'Thu', 'date': '04', 'month': 'Jun'},
//     {'day': 'Fri', 'date': '05', 'month': 'Jun'},
//     {'day': 'Sat', 'date': '06', 'month': 'Jun'},
//   ];

//   final List<String> _timeSlots = [
//     '08:00 AM',
//     '10:00 AM',
//     '01:00 PM',
//     '03:00 PM',
//     '05:00 PM',
//   ];

//   @override
//   void dispose() {
//     _addressController.dispose();
//     _notesController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Scaffold(
//       backgroundColor: theme.colorScheme.surface,
//       appBar: AppBar(
//         title: const Text(
//           'Book Appointment',
//           style: TextStyle(fontWeight: FontWeight.bold),
//         ),
//         centerTitle: true,
//         backgroundColor: theme.colorScheme.surface,
//         scrolledUnderElevation: 0,
//       ),
//       body: Center(
//         child: ConstrainedBox(
//           constraints: const BoxConstraints(
//             maxWidth: AppDimensions.maxDashboardWidth,
//           ),
//           child: Column(
//             children: [
//               // 1. SCROLLABLE FORM SEGMENTS
//               Expanded(
//                 child: SingleChildScrollView(
//                   padding: const EdgeInsets.all(AppDimensions.paddingM),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Contextual Selected Summary Indicator Banner
//                       _buildServiceMiniCard(theme),
//                       AppDimensions.gapL,

//                       // SECTION A: DATE SELECTOR RIBBON
//                       Text(
//                         'Select Date',
//                         style: theme.textTheme.titleMedium?.copyWith(
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       AppDimensions.gapS,
//                       SizedBox(
//                         height: 75,
//                         child: ListView.separated(
//                           scrollDirection: Axis.horizontal,
//                           itemCount: _dates.length,
//                           separatorBuilder: (context, index) =>
//                               AppDimensions.gapS,
//                           itemBuilder: (context, index) {
//                             final isSelected = _selectedDateIndex == index;
//                             return InkWell(
//                               onTap: () =>
//                                   setState(() => _selectedDateIndex = index),
//                               borderRadius: BorderRadius.circular(
//                                 AppDimensions.radiusM,
//                               ),
//                               child: Container(
//                                 width: 65,
//                                 decoration: BoxDecoration(
//                                   color: isSelected
//                                       ? theme.colorScheme.primary
//                                       : theme.colorScheme.surfaceContainerLow,
//                                   borderRadius: BorderRadius.circular(
//                                     AppDimensions.radiusM,
//                                   ),
//                                   border: Border.all(
//                                     color: isSelected
//                                         ? Colors.transparent
//                                         : theme.colorScheme.outlineVariant,
//                                   ),
//                                 ),
//                                 child: Column(
//                                   mainAxisAlignment: MainAxisAlignment.center,
//                                   children: [
//                                     Text(
//                                       _dates[index]['day']!,
//                                       style: theme.textTheme.bodySmall
//                                           ?.copyWith(
//                                             color: isSelected
//                                                 ? theme.colorScheme.onPrimary
//                                                 : theme
//                                                       .colorScheme
//                                                       .onSurfaceVariant,
//                                           ),
//                                     ),
//                                     const SizedBox(height: 4),
//                                     Text(
//                                       _dates[index]['date']!,
//                                       style: theme.textTheme.titleMedium
//                                           ?.copyWith(
//                                             fontWeight: FontWeight.bold,
//                                             color: isSelected
//                                                 ? theme.colorScheme.onPrimary
//                                                 : theme.colorScheme.onSurface,
//                                           ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             );
//                           },
//                         ),
//                       ),
//                       AppDimensions.gapL,

//                       // SECTION B: TIME SLOTS GRID MATCHING
//                       Text(
//                         'Select Start Time',
//                         style: theme.textTheme.titleMedium?.copyWith(
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       AppDimensions.gapS,
//                       Wrap(
//                         spacing: 8,
//                         runSpacing: 8,
//                         children: _timeSlots.map((slot) {
//                           final isSelected = _selectedTimeSlot == slot;
//                           return ChoiceChip(
//                             label: Text(slot),
//                             selected: isSelected,
//                             onSelected: (selected) {
//                               if (selected)
//                                 setState(() => _selectedTimeSlot = slot);
//                             },
//                             selectedColor: theme.colorScheme.primaryContainer,
//                             labelStyle: TextStyle(
//                               color: isSelected
//                                   ? theme.colorScheme.onPrimaryContainer
//                                   : theme.colorScheme.onSurface,
//                               fontWeight: isSelected
//                                   ? FontWeight.bold
//                                   : FontWeight.normal,
//                             ),
//                           );
//                         }).toList(),
//                       ),
//                       AppDimensions.gapL,

//                       // SECTION C: LOCATION DETAILS INPUT
//                       Text(
//                         'Service Address',
//                         style: theme.textTheme.titleMedium?.copyWith(
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       AppDimensions.gapS,
//                       TextField(
//                         controller: _addressController,
//                         decoration: InputDecoration(
//                           hintText:
//                               'Enter complete drop-off location or street address',
//                           prefixIcon: Icon(
//                             Icons.location_on_outlined,
//                             color: theme.colorScheme.primary,
//                           ),
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(
//                               AppDimensions.radiusM,
//                             ),
//                           ),
//                         ),
//                       ),
//                       AppDimensions.gapL,

//                       // SECTION D: EXTRA WORK DETAILS/NOTES
//                       Text(
//                         'Additional Notes (Optional)',
//                         style: theme.textTheme.titleMedium?.copyWith(
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       AppDimensions.gapS,
//                       TextField(
//                         controller: _notesController,
//                         maxLines: 3,
//                         decoration: InputDecoration(
//                           hintText:
//                               'Share gate codes, pet alerts, or specific focal problem descriptions...',
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(
//                               AppDimensions.radiusM,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),

//               // 2. STICKY FINALIZE TRANSACTION CTA WRAPPER
//               Container(
//                 padding: const EdgeInsets.all(AppDimensions.paddingM),
//                 decoration: BoxDecoration(
//                   color: theme.colorScheme.surfaceContainer,
//                   border: Border(
//                     top: BorderSide(
//                       color: theme.colorScheme.outlineVariant,
//                       width: AppDimensions.navBorderThin,
//                     ),
//                   ),
//                 ),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text(
//                           'Total Cost',
//                           style: theme.textTheme.bodyMedium?.copyWith(
//                             color: theme.colorScheme.onSurfaceVariant,
//                           ),
//                         ),
//                         Text(
//                           widget.basePrice,
//                           style: theme.textTheme.titleLarge?.copyWith(
//                             color: theme.colorScheme.primary,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ],
//                     ),
//                     AppDimensions.gapM,
//                     SizedBox(
//                       width: double.infinity,
//                       child: FilledButton(
//                         onPressed: _handleBookingSubmission,
//                         style: FilledButton.styleFrom(
//                           padding: const EdgeInsets.symmetric(
//                             vertical: AppDimensions.paddingM,
//                           ),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(
//                               AppDimensions.radiusM,
//                             ),
//                           ),
//                         ),
//                         child: const Text(
//                           'Confirm & Schedule Appointment',
//                           style: TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontSize: 16,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: MediaQuery.of(context).padding.bottom),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildServiceMiniCard(ThemeData theme) {
//     return Container(
//       padding: const EdgeInsets.all(AppDimensions.paddingM),
//       decoration: BoxDecoration(
//         color: theme.colorScheme.primaryContainer.withValues(alpha: 0.15),
//         borderRadius: BorderRadius.circular(AppDimensions.radiusM),
//       ),
//       child: Row(
//         children: [
//           Icon(
//             Icons.assignment_turned_in_rounded,
//             color: theme.colorScheme.primary,
//           ),
//           AppDimensions.gapM,
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   widget.serviceTitle,
//                   style: theme.textTheme.bodyLarge?.copyWith(
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 const SizedBox(height: 2),
//                 Text(
//                   'Standard professional execution package',
//                   style: theme.textTheme.bodySmall?.copyWith(
//                     color: theme.colorScheme.onSurfaceVariant,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   void _handleBookingSubmission() {
//     if (_addressController.text.trim().isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text(
//             'Please append a service location address line before executing booking.',
//           ),
//         ),
//       );
//       return;
//     }

//     // Capture state variables to dispatch onward into backend endpoints or state blocks:
//     final selectedDate = _dates[_selectedDateIndex];
//     final fullScheduledTimestamp =
//         "${selectedDate['date']} ${selectedDate['month']} at $_selectedTimeSlot";

//     // Trigger localized visual feedback or route back to success screens
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) => AlertDialog(
//         title: const Icon(
//           Icons.check_circle_rounded,
//           color: Colors.green,
//           size: 54,
//         ),
//         content: Text(
//           'Your appointment for ${widget.serviceTitle} has been successfully registered for $fullScheduledTimestamp.',
//           textAlign: TextAlign.center,
//         ),
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.of(context).pop(); // Dismiss dialogue safely
//               Navigator.of(context).popUntil(
//                 (route) => route.isFirst,
//               ); // Return clear to clean container tree root
//             },
//             child: const Text('Return to Home'),
//           ),
//         ],
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import '../../../core/constants/app_dimensions.dart';
// // Reuse your modular payment layout component from the checkout features folder

// import '../checkouts/widgets/payment_selector_card.dart';

// class BookingCheckoutScreen extends StatefulWidget {
//   final String serviceTitle;
//   final String basePrice;

//   const BookingCheckoutScreen({
//     super.key,
//     required this.serviceTitle,
//     required this.basePrice,
//   });

//   @override
//   State<BookingCheckoutScreen> createState() => _BookingCheckoutScreenState();
// }

// class _BookingCheckoutScreenState extends State<BookingCheckoutScreen> {
//   int _selectedDateIndex = 0;
//   String _selectedTimeSlot = '10:00 AM';
//   String _selectedPaymentMethod =
//       'm_pesa'; // Added local payment tracking pipeline state
//   final TextEditingController _addressController = TextEditingController();
//   final TextEditingController _notesController = TextEditingController();

//   final List<Map<String, String>> _dates = [
//     {'day': 'Mon', 'date': '01', 'month': 'Jun'},
//     {'day': 'Tue', 'date': '02', 'month': 'Jun'},
//     {'day': 'Wed', 'date': '03', 'month': 'Jun'},
//     {'day': 'Thu', 'date': '04', 'month': 'Jun'},
//     {'day': 'Fri', 'date': '05', 'month': 'Jun'},
//     {'day': 'Sat', 'date': '06', 'month': 'Jun'},
//   ];

//   final List<String> _timeSlots = [
//     '08:00 AM',
//     '10:00 AM',
//     '01:00 PM',
//     '03:00 PM',
//     '05:00 PM',
//   ];

//   @override
//   void dispose() {
//     _addressController.dispose();
//     _notesController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Scaffold(
//       backgroundColor: theme.colorScheme.surface,
//       appBar: AppBar(
//         title: const Text(
//           'Book Appointment',
//           style: TextStyle(fontWeight: FontWeight.bold),
//         ),
//         centerTitle: true,
//         backgroundColor: theme.colorScheme.surface,
//         scrolledUnderElevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
//           onPressed: () => Navigator.pop(context),
//         ),
//       ),
//       body: Center(
//         child: ConstrainedBox(
//           constraints: const BoxConstraints(
//             maxWidth: AppDimensions.maxDashboardWidth,
//           ),
//           child: Column(
//             children: [
//               Expanded(
//                 child: SingleChildScrollView(
//                   padding: const EdgeInsets.all(AppDimensions.paddingM),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       _buildServiceMiniCard(theme),
//                       AppDimensions.gapL,

//                       // SECTION A: DATE SELECTOR RIBBON
//                       Text(
//                         'Select Date',
//                         style: theme.textTheme.titleMedium?.copyWith(
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       AppDimensions.gapS,
//                       SizedBox(
//                         height: 75,
//                         child: ListView.separated(
//                           scrollDirection: Axis.horizontal,
//                           itemCount: _dates.length,
//                           separatorBuilder: (context, index) =>
//                               AppDimensions.gapS,
//                           itemBuilder: (context, index) {
//                             final isSelected = _selectedDateIndex == index;
//                             return InkWell(
//                               onTap: () =>
//                                   setState(() => _selectedDateIndex = index),
//                               borderRadius: BorderRadius.circular(
//                                 AppDimensions.radiusM,
//                               ),
//                               child: Container(
//                                 width: 65,
//                                 decoration: BoxDecoration(
//                                   color: isSelected
//                                       ? theme.colorScheme.primary
//                                       : theme.colorScheme.surfaceContainerLow,
//                                   borderRadius: BorderRadius.circular(
//                                     AppDimensions.radiusM,
//                                   ),
//                                   border: Border.all(
//                                     color: isSelected
//                                         ? Colors.transparent
//                                         : theme.colorScheme.outlineVariant,
//                                   ),
//                                 ),
//                                 child: Column(
//                                   mainAxisAlignment: MainAxisAlignment.center,
//                                   children: [
//                                     Text(
//                                       _dates[index]['day']!,
//                                       style: theme.textTheme.bodySmall
//                                           ?.copyWith(
//                                             color: isSelected
//                                                 ? theme.colorScheme.onPrimary
//                                                 : theme
//                                                       .colorScheme
//                                                       .onSurfaceVariant,
//                                           ),
//                                     ),
//                                     const SizedBox(height: 4),
//                                     Text(
//                                       _dates[index]['date']!,
//                                       style: theme.textTheme.titleMedium
//                                           ?.copyWith(
//                                             fontWeight: FontWeight.bold,
//                                             color: isSelected
//                                                 ? theme.colorScheme.onPrimary
//                                                 : theme.colorScheme.onSurface,
//                                           ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             );
//                           },
//                         ),
//                       ),
//                       AppDimensions.gapL,

//                       // SECTION B: TIME SLOTS GRID
//                       Text(
//                         'Select Start Time',
//                         style: theme.textTheme.titleMedium?.copyWith(
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       AppDimensions.gapS,
//                       Wrap(
//                         spacing: 8,
//                         runSpacing: 8,
//                         children: _timeSlots.map((slot) {
//                           final isSelected = _selectedTimeSlot == slot;
//                           return ChoiceChip(
//                             label: Text(slot),
//                             selected: isSelected,
//                             onSelected: (selected) {
//                               if (selected)
//                                 setState(() => _selectedTimeSlot = slot);
//                             },
//                             selectedColor: theme.colorScheme.primaryContainer,
//                             labelStyle: TextStyle(
//                               color: isSelected
//                                   ? theme.colorScheme.onPrimaryContainer
//                                   : theme.colorScheme.onSurface,
//                               fontWeight: isSelected
//                                   ? FontWeight.bold
//                                   : Alignment.centerLeft == null
//                                   ? FontWeight.normal
//                                   : FontWeight.normal,
//                             ),
//                           );
//                         }).toList(),
//                       ),
//                       AppDimensions.gapL,

//                       // UPGRADE: SECTION C - PAYMENT SELECTION GATEWAYS
//                       Text(
//                         'Payment Channels',
//                         style: theme.textTheme.titleMedium?.copyWith(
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

//                       // SECTION D: LOCATION DETAILS INPUT
//                       Text(
//                         'Service Address',
//                         style: theme.textTheme.titleMedium?.copyWith(
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       AppDimensions.gapS,
//                       TextField(
//                         controller: _addressController,
//                         decoration: InputDecoration(
//                           hintText:
//                               'Enter complete drop-off location or street address',
//                           prefixIcon: Icon(
//                             Icons.location_on_outlined,
//                             color: theme.colorScheme.primary,
//                           ),
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(
//                               AppDimensions.radiusM,
//                             ),
//                           ),
//                         ),
//                       ),
//                       AppDimensions.gapL,

//                       // SECTION E: EXTRA WORK DETAILS/NOTES
//                       Text(
//                         'Additional Notes (Optional)',
//                         style: theme.textTheme.titleMedium?.copyWith(
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       AppDimensions.gapS,
//                       TextField(
//                         controller: _notesController,
//                         maxLines: 3,
//                         decoration: InputDecoration(
//                           hintText:
//                               'Share gate codes, pet alerts, or specific focal problem descriptions...',
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(
//                               AppDimensions.radiusM,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),

//               // 2. STICKY FINALIZE TRANSACTION CTA WRAPPER
//               Container(
//                 padding: const EdgeInsets.all(AppDimensions.paddingM),
//                 decoration: BoxDecoration(
//                   color: theme.colorScheme.surfaceContainer,
//                   border: Border(
//                     top: BorderSide(
//                       color: theme.colorScheme.outlineVariant,
//                       width: AppDimensions.navBorderThin,
//                     ),
//                   ),
//                 ),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text(
//                           'Total Cost',
//                           style: theme.textTheme.bodyMedium?.copyWith(
//                             color: theme.colorScheme.onSurfaceVariant,
//                           ),
//                         ),
//                         Text(
//                           widget.basePrice,
//                           style: theme.textTheme.titleLarge?.copyWith(
//                             color: theme.colorScheme.primary,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ],
//                     ),
//                     AppDimensions.gapM,
//                     SizedBox(
//                       width: double.infinity,
//                       child: FilledButton(
//                         onPressed: _handleBookingSubmission,
//                         style: FilledButton.styleFrom(
//                           padding: const EdgeInsets.symmetric(
//                             vertical: AppDimensions.paddingM,
//                           ),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(
//                               AppDimensions.radiusM,
//                             ),
//                           ),
//                         ),
//                         child: const Text(
//                           'Confirm & Schedule Appointment',
//                           style: TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontSize: 16,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: MediaQuery.of(context).padding.bottom),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildServiceMiniCard(ThemeData theme) {
//     return Container(
//       padding: const EdgeInsets.all(AppDimensions.paddingM),
//       decoration: BoxDecoration(
//         color: theme.colorScheme.primaryContainer.withValues(alpha: 0.15),
//         borderRadius: BorderRadius.circular(AppDimensions.radiusM),
//       ),
//       child: Row(
//         children: [
//           Icon(
//             Icons.assignment_turned_in_rounded,
//             color: theme.colorScheme.primary,
//           ),
//           AppDimensions.gapM,
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   widget.serviceTitle,
//                   style: theme.textTheme.bodyLarge?.copyWith(
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 const SizedBox(height: 2),
//                 Text(
//                   'Standard professional execution package',
//                   style: theme.textTheme.bodySmall?.copyWith(
//                     color: theme.colorScheme.onSurfaceVariant,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   void _handleBookingSubmission() {
//     if (_addressController.text.trim().isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text(
//             'Please append a service location address line before executing booking.',
//           ),
//         ),
//       );
//       return;
//     }

//     final selectedDate = _dates[_selectedDateIndex];
//     final fullScheduledTimestamp =
//         "${selectedDate['date']} ${selectedDate['month']} at $_selectedTimeSlot";

//     // You can now package up: _selectedPaymentMethod alongside your data to send to your API payload node
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) => AlertDialog(
//         title: const Icon(
//           Icons.check_circle_rounded,
//           color: Colors.green,
//           size: 54,
//         ),
//         content: Text(
//           'Your appointment for ${widget.serviceTitle} has been successfully registered via ${_selectedPaymentMethod.replaceAll('_', ' ').toUpperCase()} for $fullScheduledTimestamp.',
//           textAlign: TextAlign.center,
//         ),
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.of(context).pop();
//               Navigator.of(context).popUntil((route) => route.isFirst);
//             },
//             child: const Text('Return to Home'),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../checkout/presentation/widgets/payment_selector_card.dart';

class BookingCheckoutScreen extends StatefulWidget {
  final String serviceTitle;
  final String basePrice;

  const BookingCheckoutScreen({
    super.key,
    required this.serviceTitle,
    required this.basePrice,
  });

  @override
  State<BookingCheckoutScreen> createState() => _BookingCheckoutScreenState();
}

class _BookingCheckoutScreenState extends State<BookingCheckoutScreen> {
  DateTime? _selectedDate; // Managed via native picker engine
  TimeOfDay? _selectedTime; // Managed via native picker engine
  String _selectedPaymentMethod = 'm_pesa';
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  @override
  void dispose() {
    _addressController.dispose();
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
      initialTime: const TimeOfDay(hour: 10, minute: 0),
    );
    if (picked != null && picked != _selectedTime) {
      setState(() => _selectedTime = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: const Text(
          'Book Appointment',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: theme.colorScheme.surface,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppDimensions.maxDashboardWidth,
          ),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppDimensions.paddingM),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildServiceMiniCard(theme),
                      AppDimensions.gapL,

                      // UPGRADED SECTION: NEAT DATE & TIME SELECTION ROW
                      Text(
                        'Select Schedule Slot',
                        style: theme.textTheme.titleMedium?.copyWith(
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
                                    : '${_selectedDate!.day.toString().padLeft(2, '0')}/${_selectedDate!.month.toString().padLeft(2, '0')}/${_selectedDate!.year}',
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

                      // SECTION C - PAYMENT SELECTION GATEWAYS
                      Text(
                        'Payment Channels',
                        style: theme.textTheme.titleMedium?.copyWith(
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

                      // SECTION D: LOCATION DETAILS INPUT
                      Text(
                        'Service Address',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      AppDimensions.gapS,
                      TextField(
                        controller: _addressController,
                        decoration: InputDecoration(
                          hintText:
                              'Enter complete drop-off location or street address',
                          prefixIcon: Icon(
                            Icons.location_on_outlined,
                            color: theme.colorScheme.primary,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(
                              AppDimensions.radiusM,
                            ),
                          ),
                        ),
                      ),
                      AppDimensions.gapL,

                      // SECTION E: EXTRA WORK DETAILS/NOTES
                      Text(
                        'Additional Notes (Optional)',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      AppDimensions.gapS,
                      TextField(
                        controller: _notesController,
                        maxLines: 3,
                        decoration: InputDecoration(
                          hintText:
                              'Share gate codes, pet alerts, or specific focal problem descriptions...',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(
                              AppDimensions.radiusM,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // STICKY FINALIZE TRANSACTION CTA WRAPPER
              Container(
                padding: const EdgeInsets.all(AppDimensions.paddingM),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainer,
                  border: Border(
                    top: BorderSide(
                      color: theme.colorScheme.outlineVariant,
                      width: AppDimensions.navBorderThin,
                    ),
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Total Cost',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        Text(
                          widget.basePrice,
                          style: theme.textTheme.titleLarge?.copyWith(
                            color: theme.colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    AppDimensions.gapM,
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: _handleBookingSubmission,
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
                          'Confirm & Schedule Appointment',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: MediaQuery.of(context).padding.bottom),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildServiceMiniCard(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
      ),
      child: Row(
        children: [
          Icon(
            Icons.assignment_turned_in_rounded,
            color: theme.colorScheme.primary,
          ),
          AppDimensions.gapM,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.serviceTitle,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Standard professional execution package',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _handleBookingSubmission() {
    // Structural guard check: Ensure both slots have been selected
    if (_selectedDate == null || _selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a preferred date and time slot.'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    if (_addressController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please append a service location address line before executing booking.',
          ),
        ),
      );
      return;
    }

    final formattedDate =
        "${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}";
    final formattedTime = _selectedTime!.format(context);

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Icon(
          Icons.check_circle_rounded,
          color: Colors.green,
          size: 54,
        ),
        content: Text(
          'Your appointment for ${widget.serviceTitle} has been successfully registered via ${_selectedPaymentMethod.replaceAll('_', ' ').toUpperCase()} for $formattedDate at $formattedTime.',
          textAlign: TextAlign.center,
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
            child: const Text('Return to Home'),
          ),
        ],
      ),
    );
  }
}
