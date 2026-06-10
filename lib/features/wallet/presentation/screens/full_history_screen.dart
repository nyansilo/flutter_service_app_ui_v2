// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';
// import '../widgets/full_history/history_filter_chips.dart';
// import '../widgets/transaction_history_tile.dart';

// class FullHistoryScreen extends StatefulWidget {
//   const FullHistoryScreen({super.key});

//   @override
//   State<FullHistoryScreen> createState() => _FullHistoryScreenState();
// }

// class _FullHistoryScreenState extends State<FullHistoryScreen> {
//   TransactionFilterType _currentFilter = TransactionFilterType.all;
//   String _searchQuery = '';
//   final TextEditingController _searchController = TextEditingController();

//   // Simulated master server data stream layout matrix
//   final List<Map<String, dynamic>> _masterLedger = [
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
//     {
//       'title': 'Studio Mixing & Mastering Payout',
//       'id': 'TXN10495823',
//       'date': '24 May 2026',
//       'amount': 'TSh 350,000',
//       'status': 'completed',
//       'isCredit': true,
//     },
//     {
//       'title': 'System Platform Booking Commission Charge',
//       'id': 'TXN99203912',
//       'date': '19 May 2026',
//       'amount': 'TSh 7,500',
//       'status': 'completed',
//       'isCredit': false,
//     },
//   ];

//   @override
//   void dispose() {
//     _searchController.dispose();
//     super.dispose();
//   }

//   // Computing search text and chip selections securely on the current thread
//   List<Map<String, dynamic>> get _filteredTransactions {
//     return _masterLedger.where((txn) {
//       final matchesSearch =
//           txn['title'].toString().toLowerCase().contains(
//             _searchQuery.toLowerCase(),
//           ) ||
//           txn['id'].toString().toLowerCase().contains(
//             _searchQuery.toLowerCase(),
//           );

//       final matchesFilter =
//           _currentFilter == TransactionFilterType.all ||
//           (_currentFilter == TransactionFilterType.credits &&
//               txn['isCredit'] == true) ||
//           (_currentFilter == TransactionFilterType.debits &&
//               txn['isCredit'] == false);

//       return matchesSearch && matchesFilter;
//     }).toList();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final displayedItems = _filteredTransactions;

//     return Scaffold(
//       backgroundColor: theme.colorScheme.surface,
//       appBar: AppBar(
//         backgroundColor: theme.colorScheme.surface,
//         elevation: 0,
//         scrolledUnderElevation: 0,
//         leading: IconButton(
//           icon: const Icon(
//             Icons.arrow_back_ios_new_rounded,
//             size: AppDimensions.iconXS,
//           ),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: Text(
//           'Statement Ledger',
//           style: theme.textTheme.titleMedium?.copyWith(
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         centerTitle: true,
//       ),
//       body: SafeArea(
//         child: Center(
//           // Responsive alignment constraint layout safeguard
//           child: ConstrainedBox(
//             constraints: const BoxConstraints(
//               maxWidth: AppDimensions.maxDashboardWidth,
//             ),
//             child: Column(
//               children: [
//                 // SECTION 1: SEARCH ROW INPUT BAR
//                 Padding(
//                   padding: const EdgeInsets.all(AppDimensions.paddingM),
//                   child: TextField(
//                     controller: _searchController,
//                     onChanged: (value) => setState(() => _searchQuery = value),
//                     decoration: InputDecoration(
//                       hintText: 'Search by title or reference ID...',
//                       prefixIcon: Icon(
//                         Icons.search_rounded,
//                         size: AppDimensions.iconS,
//                         color: theme.colorScheme.outline,
//                       ),
//                       suffixIcon: _searchQuery.isNotEmpty
//                           ? IconButton(
//                               icon: const Icon(
//                                 Icons.clear_rounded,
//                                 size: AppDimensions.iconS,
//                               ),
//                               onPressed: () {
//                                 _searchController.clear();
//                                 setState(() => _searchQuery = '');
//                               },
//                             )
//                           : null,
//                       filled: true,
//                       fillColor: theme.colorScheme.surfaceContainerHighest
//                           .withValues(alpha: 0.3),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(
//                           AppDimensions.radiusM,
//                         ),
//                         borderSide: BorderSide.none,
//                       ),
//                       contentPadding: const EdgeInsets.symmetric(
//                         vertical: AppDimensions.paddingS,
//                       ),
//                     ),
//                   ),
//                 ),

//                 // SECTION 2: EXTRACTED CATEGORY FILTER HUB ROW
//                 HistoryFilterChips(
//                   selectedFilter: _currentFilter,
//                   onFilterChanged: (newFilter) {
//                     setState(() => _currentFilter = newFilter);
//                   },
//                 ),
//                 AppDimensions.gapM,

//                 // SECTION 3: CONDITIONAL STATEMENT LOG RESULT CONTAINER
//                 Expanded(
//                   child: displayedItems.isEmpty
//                       ? _buildEmptyStatePlaceholder(theme)
//                       : ListView.separated(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: AppDimensions.paddingM,
//                           ),
//                           itemCount: displayedItems.length,
//                           separatorBuilder: (_, _) => AppDimensions.gapM,
//                           itemBuilder: (context, index) {
//                             final item = displayedItems[index];
//                             return TransactionHistoryTile(
//                               title: item['title'],
//                               transactionId: item['id'],
//                               dateString: item['date'],
//                               amount: item['amount'],
//                               status: item['status'],
//                               isCredit: item['isCredit'],
//                               onTap: () {
//                                 // Expand to present payment receipts details if required
//                               },
//                             );
//                           },
//                         ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   // Defensively isolates localized empty view trees
//   Widget _buildEmptyStatePlaceholder(ThemeData theme) {
//     return SingleChildScrollView(
//       child: Padding(
//         padding: const EdgeInsets.all(AppDimensions.paddingL),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             AppDimensions.gapXL,
//             Icon(
//               Icons.find_in_page_rounded,
//               size: AppDimensions.size48,
//               color: theme.colorScheme.outlineVariant,
//             ),
//             AppDimensions.gapM,
//             Text(
//               'No Records Tracked',
//               style: theme.textTheme.titleSmall?.copyWith(
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             AppDimensions.gapXS,
//             Text(
//               'We couldn\'t find any records checking your criteria. Try adjusting your input query parameters.',
//               textAlign: TextAlign.center,
//               style: theme.textTheme.bodySmall?.copyWith(
//                 color: theme.colorScheme.onSurfaceVariant,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';
// import '../../../../core/extensions/build_context_extensions.dart'; // Imported context layer shortcuts
// import '../widgets/full_history/history_filter_chips.dart';
// import '../widgets/transaction_history_tile.dart';

// class FullHistoryScreen extends StatefulWidget {
//   const FullHistoryScreen({super.key});

//   @override
//   State<FullHistoryScreen> createState() => _FullHistoryScreenState();
// }

// class _FullHistoryScreenState extends State<FullHistoryScreen> {
//   TransactionFilterType _currentFilter = TransactionFilterType.all;
//   String _searchQuery = '';
//   final TextEditingController _searchController = TextEditingController();

//   // Simulated master server data stream layout matrix
//   final List<Map<String, dynamic>> _masterLedger = [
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
//     {
//       'title': 'Studio Mixing & Mastering Payout',
//       'id': 'TXN10495823',
//       'date': '24 May 2026',
//       'amount': 'TSh 350,000',
//       'status': 'completed',
//       'isCredit': true,
//     },
//     {
//       'title': 'System Platform Booking Commission Charge',
//       'id': 'TXN99203912',
//       'date': '19 May 2026',
//       'amount': 'TSh 7,500',
//       'status': 'completed',
//       'isCredit': false,
//     },
//   ];

//   @override
//   void dispose() {
//     _searchController.dispose();
//     super.dispose();
//   }

//   // Computing search text and chip selections securely on the current thread
//   List<Map<String, dynamic>> get _filteredTransactions {
//     return _masterLedger.where((txn) {
//       final matchesSearch =
//           txn['title'].toString().toLowerCase().contains(
//             _searchQuery.toLowerCase(),
//           ) ||
//           txn['id'].toString().toLowerCase().contains(
//             _searchQuery.toLowerCase(),
//           );

//       final matchesFilter =
//           _currentFilter == TransactionFilterType.all ||
//           (_currentFilter == TransactionFilterType.credits &&
//               txn['isCredit'] == true) ||
//           (_currentFilter == TransactionFilterType.debits &&
//               txn['isCredit'] == false);

//       return matchesSearch && matchesFilter;
//     }).toList();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final displayedItems = _filteredTransactions;

//     return Scaffold(
//       backgroundColor: context.colorScheme.surface,
//       appBar: AppBar(
//         backgroundColor: context.colorScheme.surface,
//         elevation: 0,
//         scrolledUnderElevation: 0,
//         leading: IconButton(
//           icon: const Icon(
//             Icons.arrow_back_ios_new_rounded,
//             size: AppDimensions.iconXS,
//           ),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: Text(
//           'Statement Ledger',
//           style: context.textTheme.titleMedium?.copyWith(
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         centerTitle: true,
//       ),
//       body: SafeArea(
//         child: Center(
//           // Responsive alignment constraint layout safeguard
//           child: ConstrainedBox(
//             constraints: const BoxConstraints(
//               maxWidth: AppDimensions.maxDashboardWidth,
//             ),
//             child: Column(
//               children: [
//                 // SECTION 1: SEARCH ROW INPUT BAR
//                 Padding(
//                   padding: const EdgeInsets.all(AppDimensions.paddingM),
//                   child: TextField(
//                     controller: _searchController,
//                     onChanged: (value) => setState(() => _searchQuery = value),
//                     decoration: InputDecoration(
//                       hintText: 'Search by title or reference ID...',
//                       prefixIcon: Icon(
//                         Icons.search_rounded,
//                         size: AppDimensions.iconS,
//                         color: context.colorScheme.outline,
//                       ),
//                       suffixIcon: _searchQuery.isNotEmpty
//                           ? IconButton(
//                               icon: const Icon(
//                                 Icons.clear_rounded,
//                                 size: AppDimensions.iconS,
//                               ),
//                               onPressed: () {
//                                 _searchController.clear();
//                                 setState(() => _searchQuery = '');
//                               },
//                             )
//                           : null,
//                       filled: true,
//                       fillColor: context.colorScheme.surfaceContainerHighest
//                           .withValues(alpha: 0.3),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(
//                           AppDimensions.radiusM,
//                         ),
//                         borderSide: BorderSide.none,
//                       ),
//                       contentPadding: const EdgeInsets.symmetric(
//                         vertical: AppDimensions.paddingS,
//                       ),
//                     ),
//                   ),
//                 ),

//                 // SECTION 2: EXTRACTED CATEGORY FILTER HUB ROW
//                 HistoryFilterChips(
//                   selectedFilter: _currentFilter,
//                   onFilterChanged: (newFilter) {
//                     setState(() => _currentFilter = newFilter);
//                   },
//                 ),
//                 AppDimensions.gapM,

//                 // SECTION 3: CONDITIONAL STATEMENT LOG RESULT CONTAINER
//                 Expanded(
//                   child: displayedItems.isEmpty
//                       ? _buildEmptyStatePlaceholder(context)
//                       : ListView.separated(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: AppDimensions.paddingM,
//                           ),
//                           itemCount: displayedItems.length,
//                           separatorBuilder: (_, __) => AppDimensions.gapM,
//                           itemBuilder: (_, index) {
//                             final item = displayedItems[index];
//                             return TransactionHistoryTile(
//                               title: item['title'],
//                               transactionId: item['id'],
//                               dateString: item['date'],
//                               amount: item['amount'],
//                               status: item['status'],
//                               isCredit: item['isCredit'],
//                               onTap: () {
//                                 // Expand to present payment receipts details if required
//                               },
//                             );
//                           },
//                         ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   // Defensively isolates localized empty view trees
//   Widget _buildEmptyStatePlaceholder(BuildContext context) {
//     return SingleChildScrollView(
//       child: Padding(
//         padding: const EdgeInsets.all(AppDimensions.paddingL),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             AppDimensions.gapXL,
//             Icon(
//               Icons.find_in_page_rounded,
//               size: AppDimensions.size48,
//               color: context.colorScheme.outlineVariant,
//             ),
//             AppDimensions.gapM,
//             Text(
//               'No Records Tracked',
//               style: context.textTheme.titleSmall?.copyWith(
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             AppDimensions.gapXS,
//             Text(
//               'We couldn\'t find any records checking your criteria. Try adjusting your input query parameters.',
//               textAlign: TextAlign.center,
//               style: context.textTheme.bodySmall?.copyWith(
//                 color: context.colorScheme.onSurfaceVariant,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/extensions/build_context_extensions.dart'; // Imported context layer shortcuts
import '../../../../core/widgets/app_empty_state_placeholder.dart';
import '../widgets/full_history/history_filter_chips.dart';
import '../widgets/transaction_history_tile.dart';
// ASSUMED: Your shared placeholder import path

class FullHistoryScreen extends StatefulWidget {
  const FullHistoryScreen({super.key});

  @override
  State<FullHistoryScreen> createState() => _FullHistoryScreenState();
}

class _FullHistoryScreenState extends State<FullHistoryScreen> {
  TransactionFilterType _currentFilter = TransactionFilterType.all;
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  // Simulated master server data stream layout matrix
  final List<Map<String, dynamic>> _masterLedger = [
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
    {
      'title': 'Studio Mixing & Mastering Payout',
      'id': 'TXN10495823',
      'date': '24 May 2026',
      'amount': 'TSh 350,000',
      'status': 'completed',
      'isCredit': true,
    },
    {
      'title': 'System Platform Booking Commission Charge',
      'id': 'TXN99203912',
      'date': '19 May 2026',
      'amount': 'TSh 7,500',
      'status': 'completed',
      'isCredit': false,
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Computing search text and chip selections securely on the current thread
  List<Map<String, dynamic>> get _filteredTransactions {
    return _masterLedger.where((txn) {
      final matchesSearch =
          txn['title'].toString().toLowerCase().contains(
            _searchQuery.toLowerCase(),
          ) ||
          txn['id'].toString().toLowerCase().contains(
            _searchQuery.toLowerCase(),
          );

      final matchesFilter =
          _currentFilter == TransactionFilterType.all ||
          (_currentFilter == TransactionFilterType.credits &&
              txn['isCredit'] == true) ||
          (_currentFilter == TransactionFilterType.debits &&
              txn['isCredit'] == false);

      return matchesSearch && matchesFilter;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final displayedItems = _filteredTransactions;

    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: context.colorScheme.surface,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            size: AppDimensions.iconXS,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Statement Ledger',
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Center(
          // Responsive alignment constraint layout safeguard
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppDimensions.maxDashboardWidth,
            ),
            child: Column(
              children: [
                // SECTION 1: SEARCH ROW INPUT BAR
                Padding(
                  padding: const EdgeInsets.all(AppDimensions.paddingM),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (value) => setState(() => _searchQuery = value),
                    decoration: InputDecoration(
                      hintText: 'Search by title or reference ID...',
                      prefixIcon: Icon(
                        Icons.search_rounded,
                        size: AppDimensions.iconS,
                        color: context.colorScheme.outline,
                      ),
                      suffixIcon: _searchQuery.isNotEmpty
                          ? IconButton(
                              icon: const Icon(
                                Icons.clear_rounded,
                                size: AppDimensions.iconS,
                              ),
                              onPressed: () {
                                _searchController.clear();
                                setState(() => _searchQuery = '');
                              },
                            )
                          : null,
                      filled: true,
                      fillColor: context.colorScheme.surfaceContainerHighest
                          .withValues(alpha: 0.3),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusM,
                        ),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: AppDimensions.paddingS,
                      ),
                    ),
                  ),
                ),

                // SECTION 2: EXTRACTED CATEGORY FILTER HUB ROW
                HistoryFilterChips(
                  selectedFilter: _currentFilter,
                  onFilterChanged: (newFilter) {
                    setState(() => _currentFilter = newFilter);
                  },
                ),
                AppDimensions.gapM,

                // SECTION 3: CONDITIONAL STATEMENT LOG RESULT CONTAINER
                Expanded(
                  child: displayedItems.isEmpty
                      ? const AppEmptyStatePlaceholder(
                          icon: Icons.find_in_page_rounded,
                          message:
                              'No records tracked. We couldn\'t find any statement lines checking your criteria.',
                        )
                      : ListView.separated(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppDimensions.paddingM,
                          ),
                          itemCount: displayedItems.length,
                          separatorBuilder: (_, _) => AppDimensions.gapM,
                          itemBuilder: (_, index) {
                            final item = displayedItems[index];
                            return TransactionHistoryTile(
                              title: item['title'],
                              transactionId: item['id'],
                              dateString: item['date'],
                              amount: item['amount'],
                              status: item['status'],
                              isCredit: item['isCredit'],
                              onTap: () {
                                // Expand to present payment receipts details if required
                              },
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
