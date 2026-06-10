// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';
// import '../widgets/detail/booking_action_bar.dart';
// import '../widgets/detail/booking_detail_header.dart';
// import '../widgets/detail/booking_info_section.dart';
// import '../widgets/detail/booking_price_breakdown.dart';

// class BookingDetailScreen extends StatelessWidget {
//   final Map<String, dynamic> bookingData;

//   const BookingDetailScreen({super.key, required this.bookingData});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     // Fallback default assignments for null safety protection layers
//     final String serviceTitle =
//         bookingData['service'] ?? bookingData['title'] ?? 'Service Detail';
//     final String providerName =
//         bookingData['provider'] ?? 'Verified Professional';
//     final String imageUrl =
//         bookingData['image'] ?? bookingData['imageUrl'] ?? '';
//     final String timeLabel =
//         bookingData['time'] ?? bookingData['dateTime'] ?? '';
//     final String priceLabel = bookingData['price'] ?? 'TSh 0';
//     final String statusLabel = bookingData['statusLabel'] ?? 'Confirmed';
//     final Color statusColor =
//         bookingData['statusColor'] ?? theme.colorScheme.primary;

//     return Scaffold(
//       backgroundColor: theme.colorScheme.surface,
//       appBar: AppBar(
//         backgroundColor: theme.colorScheme.surface,
//         elevation: 0,
//         leading: IconButton(
//           icon: Icon(
//             Icons.arrow_back_ios_new_rounded,
//             color: theme.colorScheme.onSurface,
//             size: AppDimensions.iconM,
//           ),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: Text(
//           'Reference #BK-2026-0892',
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
//                       // EXTRACTED WIDGET 1: Top Hero Identity & Status Block
//                       BookingDetailHeader(
//                         title: serviceTitle,
//                         provider: providerName,
//                         imageUrl: imageUrl,
//                         statusLabel: statusLabel,
//                         statusColor: statusColor,
//                       ),
//                       AppDimensions.gapL,

//                       // EXTRACTED WIDGET 2: Contextual Logistics & Schedule Data
//                       BookingInfoSection(
//                         timeLabel: timeLabel,
//                         addressLabel: 'Mwanza Campus, Rock City Area, Block G',
//                       ),
//                       AppDimensions.gapL,

//                       // EXTRACTED WIDGET 3: Itemized Financial Escrow Breakdown
//                       BookingPriceBreakdown(rawPrice: priceLabel),
//                     ],
//                   ),
//                 ),

//                 // EXTRACTED WIDGET 4: Contextual Interactive Bottom Action Controller
//                 BookingActionBar(statusLabel: statusLabel),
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
import '../../../../core/extensions/build_context_extensions.dart';
import '../widgets/detail/booking_action_bar.dart';
import '../widgets/detail/booking_detail_header.dart';
import '../widgets/detail/booking_info_section.dart';
import '../widgets/detail/booking_price_breakdown.dart';
import '../widgets/shimmers/booking_detail_skeleton.dart';

class BookingDetailScreen extends StatefulWidget {
  final Map<String, dynamic> bookingData;

  const BookingDetailScreen({super.key, required this.bookingData});

  @override
  State<BookingDetailScreen> createState() => _BookingDetailScreenState();
}

class _BookingDetailScreenState extends State<BookingDetailScreen> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _simulateNetworkFetch();
  }

  /// Simulates API latency before exposing the true ledger records
  void _simulateNetworkFetch() async {
    // Delays execution for 2000ms to allow users to appreciate the shimmer effect
    await Future.delayed(const Duration(milliseconds: 2000));

    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const BookingDetailSkeletonView();
    }

    final String serviceTitle =
        widget.bookingData['service'] ??
        widget.bookingData['title'] ??
        'Service Detail';
    final String providerName =
        widget.bookingData['provider'] ?? 'Verified Professional';
    final String imageUrl =
        widget.bookingData['image'] ?? widget.bookingData['imageUrl'] ?? '';
    final String timeLabel =
        widget.bookingData['time'] ?? widget.bookingData['dateTime'] ?? '';
    final String priceLabel = widget.bookingData['price'] ?? 'TSh 0';
    final String statusLabel = widget.bookingData['statusLabel'] ?? 'Confirmed';
    final Color statusColor =
        widget.bookingData['statusColor'] ?? context.colorScheme.primary;

    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: context.colorScheme.surface,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: context.colorScheme.onSurface,
            size: AppDimensions.iconM,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Reference #BK-2026-0892',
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
                      BookingDetailHeader(
                        title: serviceTitle,
                        provider: providerName,
                        imageUrl: imageUrl,
                        statusLabel: statusLabel,
                        statusColor: statusColor,
                      ),
                      AppDimensions.gapL,
                      BookingInfoSection(
                        timeLabel: timeLabel,
                        addressLabel: 'Mwanza Campus, Rock City Area, Block G',
                      ),
                      AppDimensions.gapL,
                      BookingPriceBreakdown(rawPrice: priceLabel),
                    ],
                  ),
                ),
                BookingActionBar(statusLabel: statusLabel),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
