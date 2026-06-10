// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';
// import '../widgets/active_bookings_tab.dart';
// import '../widgets/history_bookings_tab.dart';

// class BookingDasnboardScreen extends StatelessWidget {
//   const BookingDasnboardScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return DefaultTabController(
//       length: 2,
//       child: Scaffold(
//         backgroundColor: theme.colorScheme.surface,
//         appBar: AppBar(
//           title: const Text('My Bookings'),
//           centerTitle: true,
//           backgroundColor: theme.colorScheme.surface,
//           elevation: 0,
//           bottom: TabBar(
//             indicatorColor: theme.colorScheme.primary,
//             labelColor: theme.colorScheme.primary,
//             unselectedLabelColor: theme.colorScheme.outline,
//             labelStyle: const TextStyle(fontWeight: FontWeight.bold),
//             tabs: const [
//               Tab(text: 'Active Jobs'),
//               Tab(text: 'History'),
//             ],
//           ),
//         ),
//         body: SafeArea(
//           child: Center(
//             child: ConstrainedBox(
//               constraints: const BoxConstraints(
//                 maxWidth: AppDimensions.maxDashboardWidth,
//               ),
//               child: const TabBarView(
//                 children: [ActiveBookingsTab(), HistoryBookingsTab()],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';
// import '../../../../core/extensions/build_context_extensions.dart';
// import '../widgets/dashboard/active_bookings_tab.dart';
// import '../widgets/dashboard/history_bookings_tab.dart';

// class BookingDashboardScreen extends StatelessWidget {
//   const BookingDashboardScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return DefaultTabController(
//       length: 2,
//       child: Scaffold(
//         backgroundColor: context.colorScheme.surface,
//         appBar: AppBar(
//           title: const Text('My Bookings'),
//           centerTitle: true,
//           backgroundColor: context.colorScheme.surface,
//           elevation: 0,
//           bottom: TabBar(
//             indicatorColor: context.colorScheme.primary,
//             labelColor: context.colorScheme.primary,
//             unselectedLabelColor: context.colorScheme.outline,
//             labelStyle: const TextStyle(fontWeight: FontWeight.bold),
//             tabs: const [
//               Tab(text: 'Active Jobs'),
//               Tab(text: 'History'),
//             ],
//           ),
//         ),
//         body: SafeArea(
//           child: Center(
//             child: ConstrainedBox(
//               constraints: const BoxConstraints(
//                 maxWidth: AppDimensions.maxDashboardWidth,
//               ),
//               child: const TabBarView(
//                 children: [ActiveBookingsTab(), HistoryBookingsTab()],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/extensions/build_context_extensions.dart';
import '../widgets/dashboard/active_bookings_tab.dart';
import '../widgets/dashboard/history_bookings_tab.dart';

class BookingDashboardScreen extends StatefulWidget {
  const BookingDashboardScreen({super.key});

  @override
  State<BookingDashboardScreen> createState() => _BookingDashboardScreenState();
}

class _BookingDashboardScreenState extends State<BookingDashboardScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Independent loading states for each tab
  bool _isActiveLoading = true;
  bool _isHistoryLoading = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

    // Attach listener to catch tab transitions
    _tabController.addListener(_handleTabSelection);

    // Initial simulation fire for the default starting tab (Active Jobs)
    _simulateActiveLoading();
  }

  @override
  void dispose() {
    _tabController.removeListener(_handleTabSelection);
    _tabController.dispose();
    super.dispose();
  }

  void _handleTabSelection() {
    // indexIsChanging ensures this logic triggers once per discrete click/swipe action
    if (_tabController.indexIsChanging) {
      if (_tabController.index == 0) {
        _simulateActiveLoading();
      } else if (_tabController.index == 1) {
        _simulateHistoryLoading();
      }
    }
  }

  void _simulateActiveLoading() async {
    // Do not re-trigger if already loading
    if (_isActiveLoading && _tabController.index != 0) return;

    setState(() => _isActiveLoading = true);
    await Future.delayed(
      const Duration(milliseconds: 3000),
    ); // Configured to 3s for fast validation
    if (mounted) {
      setState(() => _isActiveLoading = false);
    }
  }

  void _simulateHistoryLoading() async {
    setState(() => _isHistoryLoading = true);
    await Future.delayed(
      const Duration(milliseconds: 4500),
    ); // Different duration to simulate decoupled payloads
    if (mounted) {
      setState(() => _isHistoryLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: context.colorScheme.surface,
      appBar: AppBar(
        title: const Text('My Bookings'),
        centerTitle: true,
        backgroundColor: context.colorScheme.surface,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: context.colorScheme.primary,
          labelColor: context.colorScheme.primary,
          unselectedLabelColor: context.colorScheme.outline,
          labelStyle: const TextStyle(fontWeight: FontWeight.bold),
          tabs: const [
            Tab(text: 'Active Jobs'),
            Tab(text: 'History'),
          ],
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppDimensions.maxDashboardWidth,
            ),
            child: TabBarView(
              controller: _tabController,
              children: [
                // Pass the custom asynchronous states down cleanly
                ActiveBookingsTab(isLoading: _isActiveLoading),
                HistoryBookingsTab(isLoading: _isHistoryLoading),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
