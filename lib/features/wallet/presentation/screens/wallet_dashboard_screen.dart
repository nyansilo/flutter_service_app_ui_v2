// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';
// import 'full_history_screen.dart';
// import '../widgets/wallet_dashboard/top_up_bottom_sheet.dart'; // IMPORTED: New extracted view
// import '../widgets/transaction_history_tile.dart';

// class WalletDashboardScreen extends StatefulWidget {
//   const WalletDashboardScreen({super.key});

//   @override
//   State<WalletDashboardScreen> createState() => _WalletDashboardScreenState();
// }

// class _WalletDashboardScreenState extends State<WalletDashboardScreen> {
//   final List<Map<String, dynamic>> _transactions = [
//     {
//       'title': 'Premium Vocal Tracking Session',
//       'id': 'TXN83918341',
//       'date': '02 Jun 2026',
//       'amount': 'TSh 150,000',
//       'status': 'completed',
//       'isCredit': false,
//     },
//     {
//       'title': 'Wallet Top-up via M-Pesa',
//       'id': 'TXN29482103',
//       'date': '01 Jun 2026',
//       'amount': 'TSh 200,000',
//       'status': 'completed',
//       'isCredit': true,
//     },
//     {
//       'title': 'AC Diagnostics Correction',
//       'id': 'TXN72019482',
//       'date': '28 May 2026',
//       'amount': 'TSh 45,000',
//       'status': 'failed',
//       'isCredit': false,
//     },
//   ];

//   // Logic pipeline framework connecting the UI hook to the payment gateway orchestration
//   void _triggerTopUpModalWorkflow() async {
//     final Map<String, dynamic>? transactionPayload =
//         await showModalBottomSheet<Map<String, dynamic>>(
//           context: context,
//           isScrollControlled: true,
//           backgroundColor: Colors.transparent,
//           builder: (context) => const TopUpBottomSheet(),
//         );

//     if (transactionPayload != null && mounted) {
//       final String finalAmount = transactionPayload['amount'] as String;
//       final String paymentMethod =
//           transactionPayload['payment_channel'] as String;

//       // Executing operational backend transaction push hooks
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(
//             'Initializing $paymentMethod STK Push for TSh $finalAmount...',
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
//         scrolledUnderElevation: 0,
//         leading: IconButton(
//           icon: Icon(
//             Icons.arrow_back_ios_new_rounded,
//             size: AppDimensions.iconXS, // FIXED: Replaced raw 18 sizing metrics
//           ),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: Text(
//           'Digital Wallet',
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
//                 // SECTION 1: VISUAL CARD SCOREBOARD HOLDING BALANCE RECORD
//                 Padding(
//                   padding: const EdgeInsets.all(AppDimensions.paddingM),
//                   child: Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.all(AppDimensions.paddingL),
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         colors: [
//                           theme.colorScheme.primary,
//                           theme.colorScheme.primaryContainer,
//                         ],
//                         begin: Alignment.topLeft,
//                         end: Alignment.bottomRight,
//                       ),
//                       borderRadius: BorderRadius.circular(
//                         AppDimensions.radiusXL,
//                       ),
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           'Available Balance',
//                           style: theme.textTheme.labelLarge?.copyWith(
//                             color: theme.colorScheme.onPrimary.withValues(
//                               alpha: 0.8,
//                             ),
//                           ),
//                         ),
//                         AppDimensions.gapXS,
//                         Text(
//                           'TSh 95,000',
//                           style: theme.textTheme.headlineMedium?.copyWith(
//                             color: theme.colorScheme.onPrimary,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         AppDimensions.gapL,
//                         Row(
//                           children: [
//                             Expanded(
//                               child: FilledButton.icon(
//                                 onPressed:
//                                     _triggerTopUpModalWorkflow, // HOOKED: Top up trigger link
//                                 style: FilledButton.styleFrom(
//                                   backgroundColor: theme.colorScheme.surface
//                                       .withValues(alpha: 0.25),
//                                   foregroundColor: theme.colorScheme.onPrimary,
//                                 ),
//                                 icon: Icon(
//                                   Icons.add_circle_outline_rounded,
//                                   size: AppDimensions
//                                       .iconXS, // FIXED: Replaced raw 18 sizing metrics
//                                 ),
//                                 label: const Text(
//                                   'Top Up',
//                                   style: TextStyle(fontWeight: FontWeight.bold),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),

//                 // SECTION 2: CHRONOLOGICAL STATEMENT TRANSACTIONS LOG HEADER
//                 Padding(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: AppDimensions.paddingM,
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         'Transaction Ledger',
//                         style: theme.textTheme.titleMedium?.copyWith(
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       IconButton(
//                         icon: Icon(
//                           Icons.history_toggle_off_rounded,
//                           color: theme
//                               .colorScheme
//                               .primary, // Pop with brand color to imply it is clickable
//                           size: AppDimensions.iconS,
//                         ),
//                         onPressed: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (_) => const FullHistoryScreen(),
//                             ),
//                           );
//                         },
//                         tooltip: 'View Full Statement',
//                       ),
//                     ],
//                   ),
//                 ),
//                 AppDimensions.gapS,

//                 // SECTION 3: CORE DATA STREAM ARRAY
//                 Expanded(
//                   child: ListView.separated(
//                     padding: const EdgeInsets.all(AppDimensions.paddingM),
//                     itemCount: _transactions.length,
//                     separatorBuilder: (context, index) => AppDimensions.gapM,
//                     itemBuilder: (context, index) {
//                       final item = _transactions[index];
//                       return TransactionHistoryTile(
//                         title: item['title'],
//                         transactionId: item['id'],
//                         dateString: item['date'],
//                         amount: item['amount'],
//                         status: item['status'],
//                         isCredit: item['isCredit'],
//                         onTap: () {},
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

import 'package:flutter/material.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/extensions/build_context_extensions.dart'; // Imported context layer shortcuts
import '../widgets/transaction_history_tile.dart';
import '../widgets/wallet_dashboard/top_up_bottom_sheet.dart';
import 'full_history_screen.dart';

class WalletDashboardScreen extends StatefulWidget {
  const WalletDashboardScreen({super.key});

  @override
  State<WalletDashboardScreen> createState() => _WalletDashboardScreenState();
}

class _WalletDashboardScreenState extends State<WalletDashboardScreen> {
  final List<Map<String, dynamic>> _transactions = [
    {
      'title': 'Premium Vocal Tracking Session',
      'id': 'TXN83918341',
      'date': '02 Jun 2026',
      'amount': 'TSh 150,000',
      'status': 'completed',
      'isCredit': false,
    },
    {
      'title': 'Wallet Top-up via M-Pesa',
      'id': 'TXN29482103',
      'date': '01 Jun 2026',
      'amount': 'TSh 200,000',
      'status': 'completed',
      'isCredit': true,
    },
    {
      'title': 'AC Diagnostics Correction',
      'id': 'TXN72019482',
      'date': '28 May 2026',
      'amount': 'TSh 45,000',
      'status': 'failed',
      'isCredit': false,
    },
  ];

  // Logic pipeline framework connecting the UI hook to the payment gateway orchestration
  void _triggerTopUpModalWorkflow() async {
    final Map<String, dynamic>? transactionPayload =
        await showModalBottomSheet<Map<String, dynamic>>(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (_) => const TopUpBottomSheet(),
        );

    if (transactionPayload != null && mounted) {
      final String finalAmount = transactionPayload['amount'] as String;
      final String paymentMethod =
          transactionPayload['payment_channel'] as String;

      // Executing operational backend transaction push hooks
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Initializing $paymentMethod STK Push for TSh $finalAmount...',
          ),
          backgroundColor: context.colorScheme.primary,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: context.colorScheme.surface,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            size: AppDimensions.iconXS,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Digital Wallet',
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
                // SECTION 1: VISUAL CARD SCOREBOARD HOLDING BALANCE RECORD
                Padding(
                  padding: const EdgeInsets.all(AppDimensions.paddingM),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(AppDimensions.paddingL),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          context.colorScheme.primary,
                          context.colorScheme.primaryContainer,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusXL,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Available Balance',
                          style: context.textTheme.labelLarge?.copyWith(
                            color: context.colorScheme.onPrimary.withValues(
                              alpha: 0.8,
                            ),
                          ),
                        ),
                        AppDimensions.gapXS,
                        Text(
                          'TSh 95,000',
                          style: context.textTheme.headlineMedium?.copyWith(
                            color: context.colorScheme.onPrimary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        AppDimensions.gapL,
                        Row(
                          children: [
                            Expanded(
                              child: FilledButton.icon(
                                onPressed: _triggerTopUpModalWorkflow,
                                style: FilledButton.styleFrom(
                                  backgroundColor: context.colorScheme.surface
                                      .withValues(alpha: 0.25),
                                  foregroundColor:
                                      context.colorScheme.onPrimary,
                                ),
                                icon: Icon(
                                  Icons.add_circle_outline_rounded,
                                  size: AppDimensions.iconXS,
                                ),
                                label: const Text(
                                  'Top Up',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // SECTION 2: CHRONOLOGICAL STATEMENT TRANSACTIONS LOG HEADER
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.paddingM,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Transaction Ledger',
                        style: context.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          Icons.history_toggle_off_rounded,
                          color: context.colorScheme.primary,
                          size: AppDimensions.iconS,
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const FullHistoryScreen(),
                            ),
                          );
                        },
                        tooltip: 'View Full Statement',
                      ),
                    ],
                  ),
                ),
                AppDimensions.gapS,

                // SECTION 3: CORE DATA STREAM ARRAY
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(AppDimensions.paddingM),
                    itemCount: _transactions.length,
                    separatorBuilder: (_, _) => AppDimensions.gapM,
                    itemBuilder: (_, index) {
                      final item = _transactions[index];
                      return TransactionHistoryTile(
                        title: item['title'],
                        transactionId: item['id'],
                        dateString: item['date'],
                        amount: item['amount'],
                        status: item['status'],
                        isCredit: item['isCredit'],
                        onTap: () {},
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
