// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';
// import '../../../checkout/presentation/screens/auto_checkout_screen.dart';
// import '../../../review/presentation/screens/leave_review_screen.dart';
// import 'booking_detail_screen.dart';

// class BookingHistoryScreen extends StatelessWidget {
//   const BookingHistoryScreen({super.key});

//   void _openReviewModal(
//     BuildContext context,
//     String name,
//     String service,
//   ) async {
//     final Map<String, dynamic>? reviewResult =
//         await Navigator.push<Map<String, dynamic>>(
//           context,
//           MaterialPageRoute(
//             builder: (context) =>
//                 AddReviewScreen(providerName: name, serviceTag: service),
//             fullscreenDialog: true,
//           ),
//         );

//     if (reviewResult != null && context.mounted) {
//       final int rating = reviewResult['rating'] as int;
//       final String comment = reviewResult['comment'] as String;

//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Review submitted! $rating Stars: "$comment"'),
//           backgroundColor: Colors.green,
//           behavior: SnackBarBehavior.floating,
//         ),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return DefaultTabController(
//       length: 3,
//       child: Scaffold(
//         backgroundColor: theme.colorScheme.surface,
//         appBar: AppBar(
//           backgroundColor: theme.colorScheme.surface,
//           elevation: 0,
//           leading: IconButton(
//             icon: Icon(
//               Icons.arrow_back_ios_new_rounded,
//               color: theme.colorScheme.onSurface,
//               size: AppDimensions.iconS, // UPDATED: Replaced hardcoded size
//             ),
//             onPressed: () => Navigator.pop(context),
//           ),
//           title: Text(
//             'Booking History',
//             style: theme.textTheme.titleMedium?.copyWith(
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           centerTitle: true,
//         ),
//         body: SafeArea(
//           child: Center(
//             child: ConstrainedBox(
//               constraints: const BoxConstraints(
//                 maxWidth: AppDimensions.maxDashboardWidth,
//               ),
//               child: Column(
//                 children: [
//                   // 1. STICKY FILTER BAR (TABBAR) WITHIN CONSTRAINT BOUNDS
//                   Container(
//                     color: theme.colorScheme.surface,
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: AppDimensions.paddingM,
//                       vertical: AppDimensions.paddingXS,
//                     ),
//                     child: TabBar(
//                       isScrollable: false,
//                       dividerColor: Colors.transparent,
//                       indicatorSize: TabBarIndicatorSize.tab,
//                       indicator: BoxDecoration(
//                         borderRadius: BorderRadius.circular(
//                           AppDimensions.radiusL,
//                         ),
//                         color: theme.colorScheme.primaryContainer.withValues(
//                           alpha: 0.4,
//                         ),
//                       ),
//                       labelColor: theme.colorScheme.onPrimaryContainer,
//                       unselectedLabelColor: theme.colorScheme.onSurfaceVariant,
//                       labelStyle: theme.textTheme.labelLarge?.copyWith(
//                         fontWeight: FontWeight.bold,
//                       ),
//                       unselectedLabelStyle: theme.textTheme.labelLarge,
//                       tabs: const [
//                         Tab(text: 'Upcoming'),
//                         Tab(text: 'Completed'),
//                         Tab(text: 'Canceled'),
//                       ],
//                     ),
//                   ),

//                   // 2. MAIN LIST VIEWS FOR EACH STATUS TIER
//                   Expanded(
//                     child: TabBarView(
//                       children: [
//                         _buildUpcomingList(context, theme),
//                         _buildCompletedList(context, theme),
//                         _buildEmptyState(
//                           theme,
//                           Icons.calendar_today_outlined,
//                           'No canceled bookings found.',
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildUpcomingList(BuildContext context, ThemeData theme) {
//     return ListView.separated(
//       padding: const EdgeInsets.all(AppDimensions.paddingM),
//       itemCount: 2,
//       separatorBuilder: (context, index) => AppDimensions.gapM,
//       itemBuilder: (context, index) {
//         final title = index == 0
//             ? 'Premium Vocal Tracking'
//             : 'Full Track Mastering';
//         final provider = index == 0
//             ? 'Studio A • City Center'
//             : 'Waves Engineering';
//         final dateTime = index == 0 ? 'Tomorrow • 14:00' : 'Fri, Jun 5 • 10:00';
//         final price = index == 0 ? 'TSh 150,000' : 'TSh 90,000';
//         final statusLabel = index == 0 ? 'Confirmed' : 'Pending Approval';
//         final statusColor = index == 0 ? Colors.green : Colors.orange;
//         final imageUrl =
//             'https://images.unsplash.com/photo-1598488035139-bdbb2231ce04?w=150&auto=format&fit=crop&q=80';

//         return _buildHistoryCard(
//           theme: theme,
//           title: title,
//           provider: provider,
//           dateTime: dateTime,
//           price: price,
//           statusLabel: statusLabel,
//           statusColor: statusColor,
//           imageUrl: imageUrl,
//           onTapDetail: () => _navigateToDetail(context, {
//             'service': title,
//             'provider': provider,
//             'time': dateTime,
//             'price': price,
//             'statusLabel': statusLabel,
//             'statusColor': statusColor,
//             'image': imageUrl,
//           }),
//           actionButton: FilledButton.tonal(
//             onPressed: () {},
//             style: FilledButton.styleFrom(
//               padding: const EdgeInsets.symmetric(
//                 horizontal: AppDimensions.paddingM,
//               ),
//               visualDensity: VisualDensity.compact,
//             ),
//             child: const Text('Track Live'),
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildCompletedList(BuildContext context, ThemeData theme) {
//     return ListView.separated(
//       padding: const EdgeInsets.all(AppDimensions.paddingM),
//       itemCount: 1,
//       separatorBuilder: (context, index) => AppDimensions.gapM,
//       itemBuilder: (context, index) {
//         const title = 'Acoustic Guitar Session';
//         const provider = 'Highlands Audio';
//         const dateTime = 'May 14, 2026';
//         const price = 'TSh 120,000';
//         const statusLabel = 'Completed';
//         final statusColor = theme.colorScheme.outline;
//         const imageUrl =
//             'https://images.unsplash.com/photo-1510915361894-db8b60106cb1?w=150&auto=format&fit=crop&q=80';

//         return _buildHistoryCard(
//           theme: theme,
//           title: title,
//           provider: provider,
//           dateTime: dateTime,
//           price: price,
//           statusLabel: statusLabel,
//           statusColor: statusColor,
//           imageUrl: imageUrl,
//           onTapDetail: () => _navigateToDetail(context, {
//             'service': title,
//             'provider': provider,
//             'time': dateTime,
//             'price': price,
//             'statusLabel': statusLabel,
//             'statusColor': statusColor,
//             'image': imageUrl,
//           }),
//           actionButton: Wrap(
//             spacing: AppDimensions.paddingS,
//             runSpacing: AppDimensions.paddingXS,
//             alignment: WrapAlignment.end,
//             crossAxisAlignment: WrapCrossAlignment.center,
//             children: [
//               OutlinedButton(
//                 onPressed: () => _openReviewModal(context, provider, title),
//                 style: OutlinedButton.styleFrom(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: AppDimensions.paddingM,
//                   ),
//                   visualDensity: VisualDensity.compact,
//                   side: BorderSide(color: theme.colorScheme.primary),
//                 ),
//                 child: const Text('Review'),
//               ),
//               OutlinedButton(
//                 onPressed: () => _navigateToAutoCheckout(context, {
//                   'serviceName': title,
//                   'preferredProviderName': provider,
//                   'targetThumbnailUrl': imageUrl,
//                   'basePriceQuote': price,
//                   'isFastTrackRebook': true,
//                 }),
//                 style: OutlinedButton.styleFrom(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: AppDimensions.paddingM,
//                   ),
//                   visualDensity: VisualDensity.compact,
//                   backgroundColor: theme.colorScheme.primary,
//                   foregroundColor: theme.colorScheme.onPrimary,
//                 ),
//                 child: const Text('Book Again'),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   void _navigateToDetail(BuildContext context, Map<String, dynamic> data) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => BookingDetailScreen(bookingData: data),
//       ),
//     );
//   }

//   void _navigateToAutoCheckout(
//     BuildContext context,
//     Map<String, dynamic> config,
//   ) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => AutoCheckoutScreen(catalogConfiguration: config),
//       ),
//     );
//   }

//   Widget _buildHistoryCard({
//     required ThemeData theme,
//     required String title,
//     required String provider,
//     required String dateTime,
//     required String price,
//     required String statusLabel,
//     required Color statusColor,
//     required String imageUrl,
//     required VoidCallback onTapDetail,
//     required Widget actionButton,
//   }) {
//     return Container(
//       decoration: BoxDecoration(
//         color: theme.colorScheme.surfaceContainerLow,
//         borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
//         border: Border.all(
//           color: theme.colorScheme.outlineVariant.withValues(alpha: 0.3),
//         ),
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(AppDimensions.paddingM),
//         child: Column(
//           children: [
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // SERVICE THUMBNAIL IMAGE WITH NETWORK DEFENSE PROTECTION
//                 ClipRRect(
//                   borderRadius: BorderRadius.circular(AppDimensions.radiusM),
//                   child: Image.network(
//                     imageUrl,
//                     width:
//                         AppDimensions.size64, // UPDATED: Standard layout token
//                     height:
//                         AppDimensions.size64, // UPDATED: Standard layout token
//                     fit: BoxFit.cover,
//                     errorBuilder: (context, error, stackTrace) {
//                       return Container(
//                         width: AppDimensions
//                             .size64, // UPDATED: Standard layout token
//                         height: AppDimensions
//                             .size64, // UPDATED: Standard layout token
//                         color: theme.colorScheme.surfaceContainerHigh,
//                         child: Icon(
//                           Icons.image_not_supported_rounded,
//                           color: theme.colorScheme.outlineVariant,
//                           size: AppDimensions.iconS, // UPDATED: Token mapping
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//                 AppDimensions.gapM,

//                 // ITEM TEXT METADATA
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         title,
//                         style: theme.textTheme.titleSmall?.copyWith(
//                           fontWeight: FontWeight.bold,
//                         ),
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                       AppDimensions
//                           .gapXXS, // UPDATED: Token for structural layout height
//                       Text(
//                         provider,
//                         style: theme.textTheme.bodyMedium?.copyWith(
//                           color: theme.colorScheme.onSurfaceVariant,
//                         ),
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                       AppDimensions.gapXS,
//                       Text(
//                         dateTime,
//                         style: theme.textTheme.bodySmall?.copyWith(
//                           color: theme.colorScheme.primary,
//                           fontWeight: FontWeight.bold,
//                         ),
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                     ],
//                   ),
//                 ),
//                 AppDimensions.gapS,

//                 // PRICE & TOP BADGE PIPELINE
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.end,
//                   children: [
//                     Text(
//                       price,
//                       style: theme.textTheme.bodyMedium?.copyWith(
//                         fontWeight: FontWeight.bold,
//                       ),
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                     AppDimensions
//                         .gapXS, // UPDATED: Replaced structural layout height spacer
//                     Container(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: AppDimensions
//                             .paddingS, // UPDATED: Design system token mapping
//                         vertical: AppDimensions
//                             .paddingXS, // UPDATED: Design system token mapping
//                       ),
//                       decoration: BoxDecoration(
//                         color: statusColor.withValues(alpha: 0.1),
//                         borderRadius: BorderRadius.circular(
//                           AppDimensions.radiusS,
//                         ),
//                       ),
//                       child: Text(
//                         statusLabel,
//                         style: theme.textTheme.labelSmall?.copyWith(
//                           color: statusColor,
//                           fontWeight: FontWeight.bold,
//                         ),
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//             const Padding(
//               padding: EdgeInsets.symmetric(vertical: AppDimensions.paddingM),
//               child: Divider(
//                 height: 1,
//                 thickness: AppDimensions
//                     .borderThicknessThin, // UPDATED: Token for precise layout weights
//               ),
//             ),

//             // CARD BASE INTERACTION FOOTER
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Expanded(
//                   child: GestureDetector(
//                     onTap: onTapDetail,
//                     behavior: HitTestBehavior.opaque,
//                     child: Text(
//                       'view details',
//                       style: theme.textTheme.bodySmall?.copyWith(
//                         color: theme.colorScheme.outline,
//                       ),
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                   ),
//                 ),
//                 AppDimensions.gapS,
//                 Flexible(flex: 2, child: actionButton),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildEmptyState(ThemeData theme, IconData icon, String message) {
//     return Padding(
//       padding: const EdgeInsets.all(AppDimensions.paddingXXL),
//       child: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(
//               icon,
//               size: AppDimensions.iconL,
//               color: theme.colorScheme.outlineVariant,
//             ),
//             AppDimensions.gapM,
//             Text(
//               message,
//               style: theme.textTheme.bodyMedium?.copyWith(
//                 color: theme.colorScheme.onSurfaceVariant,
//               ),
//               textAlign: TextAlign.center,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';
// import '../../../../core/extensions/build_context_extensions.dart';
// import '../../../../core/widgets/app_empty_state_placeholder.dart';
// import '../../../checkout/presentation/screens/auto_checkout_screen.dart';
// import '../../../review/presentation/screens/leave_review_screen.dart';
// import '../widgets/history/booking_history_card.dart';
// import 'booking_detail_screen.dart';

// class BookingHistoryScreen extends StatelessWidget {
//   const BookingHistoryScreen({super.key});

//   void _openReviewModal(
//     BuildContext context,
//     String name,
//     String service,
//   ) async {
//     final Map<String, dynamic>? reviewResult =
//         await Navigator.push<Map<String, dynamic>>(
//           context,
//           MaterialPageRoute(
//             builder: (context) =>
//                 AddReviewScreen(providerName: name, serviceTag: service),
//             fullscreenDialog: true,
//           ),
//         );

//     if (reviewResult != null && context.mounted) {
//       final int rating = reviewResult['rating'] as int;
//       final String comment = reviewResult['comment'] as String;
//       context.showSnackBar('Review submitted! $rating Stars: "$comment"');
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return DefaultTabController(
//       length: 3,
//       child: Scaffold(
//         backgroundColor: context.colorScheme.surface,
//         appBar: AppBar(
//           backgroundColor: context.colorScheme.surface,
//           elevation: 0,
//           leading: IconButton(
//             icon: Icon(
//               Icons.arrow_back_ios_new_rounded,
//               color: context.colorScheme.onSurface,
//               size: AppDimensions.iconS,
//             ),
//             onPressed: () => Navigator.pop(context),
//           ),
//           title: Text(
//             'Booking History',
//             style: context.textTheme.titleMedium?.copyWith(
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           centerTitle: true,
//         ),
//         body: SafeArea(
//           child: Center(
//             child: ConstrainedBox(
//               constraints: const BoxConstraints(
//                 maxWidth: AppDimensions.maxDashboardWidth,
//               ),
//               child: Column(
//                 children: [
//                   Container(
//                     color: context.colorScheme.surface,
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: AppDimensions.paddingM,
//                       vertical: AppDimensions.paddingXS,
//                     ),
//                     child: TabBar(
//                       isScrollable: false,
//                       dividerColor: Colors.transparent,
//                       indicatorSize: TabBarIndicatorSize.tab,
//                       indicator: BoxDecoration(
//                         borderRadius: BorderRadius.circular(
//                           AppDimensions.radiusL,
//                         ),
//                         color: context.colorScheme.primaryContainer.withValues(
//                           alpha: 0.4,
//                         ),
//                       ),
//                       labelColor: context.colorScheme.onPrimaryContainer,
//                       unselectedLabelColor:
//                           context.colorScheme.onSurfaceVariant,
//                       labelStyle: context.textTheme.labelLarge?.copyWith(
//                         fontWeight: FontWeight.bold,
//                       ),
//                       unselectedLabelStyle: context.textTheme.labelLarge,
//                       tabs: const [
//                         Tab(text: 'Upcoming'),
//                         Tab(text: 'Completed'),
//                         Tab(text: 'Canceled'),
//                       ],
//                     ),
//                   ),
//                   Expanded(
//                     child: TabBarView(
//                       children: [
//                         _buildUpcomingList(context),
//                         _buildCompletedList(context),
//                         const AppEmptyStatePlaceholder(
//                           icon: Icons.calendar_today_outlined,
//                           message: 'No canceled bookings found.',
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildUpcomingList(BuildContext context) {
//     return ListView.separated(
//       padding: const EdgeInsets.all(AppDimensions.paddingM),
//       itemCount: 2,
//       separatorBuilder: (context, index) => AppDimensions.gapM,
//       itemBuilder: (context, index) {
//         final title = index == 0
//             ? 'Premium Vocal Tracking'
//             : 'Full Track Mastering';
//         final provider = index == 0
//             ? 'Studio A • City Center'
//             : 'Waves Engineering';
//         final dateTime = index == 0 ? 'Tomorrow • 14:00' : 'Fri, Jun 5 • 10:00';
//         final price = index == 0 ? 'TSh 150,000' : 'TSh 90,000';
//         final statusLabel = index == 0 ? 'Confirmed' : 'Pending Approval';
//         final statusColor = index == 0 ? Colors.green : Colors.orange;
//         const imageUrl =
//             'https://images.unsplash.com/photo-1598488035139-bdbb2231ce04?w=150&auto=format&fit=crop&q=80';

//         return BookingHistoryCard(
//           title: title,
//           provider: provider,
//           dateTime: dateTime,
//           price: price,
//           statusLabel: statusLabel,
//           statusColor: statusColor,
//           imageUrl: imageUrl,
//           onTapDetail: () => _navigateToDetail(context, {
//             'service': title,
//             'provider': provider,
//             'time': dateTime,
//             'price': price,
//             'statusLabel': statusLabel,
//             'statusColor': statusColor,
//             'image': imageUrl,
//           }),
//           actionButton: FilledButton.tonal(
//             onPressed: () {},
//             style: FilledButton.styleFrom(
//               padding: const EdgeInsets.symmetric(
//                 horizontal: AppDimensions.paddingM,
//               ),
//               visualDensity: VisualDensity.compact,
//             ),
//             child: const Text('Track Live'),
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildCompletedList(BuildContext context) {
//     return ListView.separated(
//       padding: const EdgeInsets.all(AppDimensions.paddingM),
//       itemCount: 1,
//       separatorBuilder: (context, index) => AppDimensions.gapM,
//       itemBuilder: (context, index) {
//         const title = 'Acoustic Guitar Session';
//         const provider = 'Highlands Audio';
//         const dateTime = 'May 14, 2026';
//         const price = 'TSh 120,000';
//         const statusLabel = 'Completed';
//         final statusColor = context.colorScheme.outline;
//         const imageUrl =
//             'https://images.unsplash.com/photo-1510915361894-db8b60106cb1?w=150&auto=format&fit=crop&q=80';

//         return BookingHistoryCard(
//           title: title,
//           provider: provider,
//           dateTime: dateTime,
//           price: price,
//           statusLabel: statusLabel,
//           statusColor: statusColor,
//           imageUrl: imageUrl,
//           onTapDetail: () => _navigateToDetail(context, {
//             'service': title,
//             'provider': provider,
//             'time': dateTime,
//             'price': price,
//             'statusLabel': statusLabel,
//             'statusColor': statusColor,
//             'image': imageUrl,
//           }),
//           actionButton: Wrap(
//             spacing: AppDimensions.paddingS,
//             runSpacing: AppDimensions.paddingXS,
//             alignment: WrapAlignment.end,
//             crossAxisAlignment: WrapCrossAlignment.center,
//             children: [
//               OutlinedButton(
//                 onPressed: () => _openReviewModal(context, provider, title),
//                 style: OutlinedButton.styleFrom(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: AppDimensions.paddingM,
//                   ),
//                   visualDensity: VisualDensity.compact,
//                   side: BorderSide(color: context.colorScheme.primary),
//                 ),
//                 child: const Text('Review'),
//               ),
//               OutlinedButton(
//                 onPressed: () => _navigateToAutoCheckout(context, {
//                   'serviceName': title,
//                   'preferredProviderName': provider,
//                   'targetThumbnailUrl': imageUrl,
//                   'basePriceQuote': price,
//                   'isFastTrackRebook': true,
//                 }),
//                 style: OutlinedButton.styleFrom(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: AppDimensions.paddingM,
//                   ),
//                   visualDensity: VisualDensity.compact,
//                   backgroundColor: context.colorScheme.primary,
//                   foregroundColor: context.colorScheme.onPrimary,
//                 ),
//                 child: const Text('Book Again'),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   void _navigateToDetail(BuildContext context, Map<String, dynamic> data) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => BookingDetailScreen(bookingData: data),
//       ),
//     );
//   }

//   void _navigateToAutoCheckout(
//     BuildContext context,
//     Map<String, dynamic> config,
//   ) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => AutoCheckoutScreen(catalogConfiguration: config),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';
// import '../../../../core/extensions/build_context_extensions.dart';
// import '../../../../core/widgets/app_empty_state_placeholder.dart';
// import '../widgets/history/booking_completed_listview.dart';
// import '../widgets/history/booking_card.dart';
// import 'booking_detail_screen.dart';

// class BookingHistoryScreen extends StatelessWidget {
//   const BookingHistoryScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return DefaultTabController(
//       length: 3,
//       child: Scaffold(
//         backgroundColor: context.colorScheme.surface,
//         appBar: AppBar(
//           backgroundColor: context.colorScheme.surface,
//           elevation: 0,
//           leading: IconButton(
//             icon: Icon(
//               Icons.arrow_back_ios_new_rounded,
//               color: context.colorScheme.onSurface,
//               size: AppDimensions.iconS,
//             ),
//             onPressed: () => Navigator.pop(context),
//           ),
//           title: Text(
//             'Booking History',
//             style: context.textTheme.titleMedium?.copyWith(
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           centerTitle: true,
//         ),
//         body: SafeArea(
//           child: Center(
//             child: ConstrainedBox(
//               constraints: const BoxConstraints(
//                 maxWidth: AppDimensions.maxDashboardWidth,
//               ),
//               child: Column(
//                 children: [
//                   Container(
//                     color: context.colorScheme.surface,
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: AppDimensions.paddingM,
//                       vertical: AppDimensions.paddingXS,
//                     ),
//                     child: TabBar(
//                       isScrollable: false,
//                       dividerColor: Colors.transparent,
//                       indicatorSize: TabBarIndicatorSize.tab,
//                       indicator: BoxDecoration(
//                         borderRadius: BorderRadius.circular(
//                           AppDimensions.radiusL,
//                         ),
//                         color: context.colorScheme.primaryContainer.withValues(
//                           alpha: 0.4,
//                         ),
//                       ),
//                       labelColor: context.colorScheme.onPrimaryContainer,
//                       unselectedLabelColor:
//                           context.colorScheme.onSurfaceVariant,
//                       labelStyle: context.textTheme.labelLarge?.copyWith(
//                         fontWeight: FontWeight.bold,
//                       ),
//                       unselectedLabelStyle: context.textTheme.labelLarge,
//                       tabs: const [
//                         Tab(text: 'Upcoming'),
//                         Tab(text: 'Completed'),
//                         Tab(text: 'Canceled'),
//                       ],
//                     ),
//                   ),
//                   Expanded(
//                     child: TabBarView(
//                       children: [
//                         _buildUpcomingList(context),
//                         const BookingCompletedListView(), // Seamless drop-in placement
//                         const AppEmptyStatePlaceholder(
//                           icon: Icons.calendar_today_outlined,
//                           message: 'No canceled bookings found.',
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildUpcomingList(BuildContext context) {
//     return ListView.separated(
//       padding: const EdgeInsets.all(AppDimensions.paddingM),
//       itemCount: 2,
//       separatorBuilder: (context, index) => AppDimensions.gapM,
//       itemBuilder: (context, index) {
//         final title = index == 0
//             ? 'Premium Vocal Tracking'
//             : 'Full Track Mastering';
//         final provider = index == 0
//             ? 'Studio A • City Center'
//             : 'Waves Engineering';
//         final dateTime = index == 0 ? 'Tomorrow • 14:00' : 'Fri, Jun 5 • 10:00';
//         final price = index == 0 ? 'TSh 150,000' : 'TSh 90,000';
//         final statusLabel = index == 0 ? 'Confirmed' : 'Pending Approval';
//         final statusColor = index == 0 ? Colors.green : Colors.orange;
//         const imageUrl =
//             'https://images.unsplash.com/photo-1598488035139-bdbb2231ce04?w=150&auto=format&fit=crop&q=80';

//         return BookingCard(
//           title: title,
//           provider: provider,
//           dateTime: dateTime,
//           price: price,
//           statusLabel: statusLabel,
//           statusColor: statusColor,
//           imageUrl: imageUrl,
//           onTapDetail: () => _navigateToDetail(context, {
//             'service': title,
//             'provider': provider,
//             'time': dateTime,
//             'price': price,
//             'statusLabel': statusLabel,
//             'statusColor': statusColor,
//             'image': imageUrl,
//           }),
//           actionButton: FilledButton.tonal(
//             onPressed: () {},
//             style: FilledButton.styleFrom(
//               padding: const EdgeInsets.symmetric(
//                 horizontal: AppDimensions.paddingM,
//               ),
//               visualDensity: VisualDensity.compact,
//             ),
//             child: const Text('Track Live'),
//           ),
//         );
//       },
//     );
//   }

//   void _navigateToDetail(BuildContext context, Map<String, dynamic> data) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => BookingDetailScreen(bookingData: data),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';
// import '../../../../core/extensions/build_context_extensions.dart';
// import '../../../../core/widgets/app_empty_state_placeholder.dart';
// import '../widgets/history/booking_completed_listview.dart';
// import '../widgets/history/booking_upcoming_listview.dart';
// // Import your newly separated widget file

// class BookingHistoryScreen extends StatelessWidget {
//   const BookingHistoryScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return DefaultTabController(
//       length: 3,
//       child: Scaffold(
//         backgroundColor: context.colorScheme.surface,
//         appBar: AppBar(
//           backgroundColor: context.colorScheme.surface,
//           elevation: 0,
//           leading: IconButton(
//             icon: Icon(
//               Icons.arrow_back_ios_new_rounded,
//               color: context.colorScheme.onSurface,
//               size: AppDimensions.iconS,
//             ),
//             onPressed: () => Navigator.pop(context),
//           ),
//           title: Text(
//             'Booking History',
//             style: context.textTheme.titleMedium?.copyWith(
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           centerTitle: true,
//         ),
//         body: SafeArea(
//           child: Center(
//             child: ConstrainedBox(
//               constraints: const BoxConstraints(
//                 maxWidth: AppDimensions.maxDashboardWidth,
//               ),
//               child: Column(
//                 children: [
//                   Container(
//                     color: context.colorScheme.surface,
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: AppDimensions.paddingM,
//                       vertical: AppDimensions.paddingXS,
//                     ),
//                     child: TabBar(
//                       isScrollable: false,
//                       dividerColor: Colors.transparent,
//                       indicatorSize: TabBarIndicatorSize.tab,
//                       indicator: BoxDecoration(
//                         borderRadius: BorderRadius.circular(
//                           AppDimensions.radiusL,
//                         ),
//                         color: context.colorScheme.primaryContainer.withValues(
//                           alpha: 0.4,
//                         ),
//                       ),
//                       labelColor: context.colorScheme.onPrimaryContainer,
//                       unselectedLabelColor:
//                           context.colorScheme.onSurfaceVariant,
//                       labelStyle: context.textTheme.labelLarge?.copyWith(
//                         fontWeight: FontWeight.bold,
//                       ),
//                       unselectedLabelStyle: context.textTheme.labelLarge,
//                       tabs: const [
//                         Tab(text: 'Upcoming'),
//                         Tab(text: 'Completed'),
//                         Tab(text: 'Canceled'),
//                       ],
//                     ),
//                   ),
//                   Expanded(
//                     child: TabBarView(
//                       children: [
//                         const BookingUpcomingListView(), // Seamless, clean drop-in placement
//                         const BookingCompletedListView(),
//                         const AppEmptyStatePlaceholder(
//                           icon: Icons.calendar_today_outlined,
//                           message: 'No canceled bookings found.',
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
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
import '../../../../core/widgets/app_empty_state_placeholder.dart';
import '../widgets/history/booking_completed_listview.dart';
import '../widgets/history/booking_upcoming_listview.dart'; // Make sure this is imported
import '../widgets/shimmers/booking_completed_list_skeleton.dart';

class BookingHistoryScreen extends StatefulWidget {
  const BookingHistoryScreen({super.key});

  @override
  State<BookingHistoryScreen> createState() => _BookingHistoryScreenState();
}

class _BookingHistoryScreenState extends State<BookingHistoryScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Independent state indicators for each transaction list view
  bool _isUpcomingLoading = true;
  bool _isCompletedLoading = false;
  bool _isCanceledLoading = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);

    // Track tab focus updates to lazy-fire network simulations
    _tabController.addListener(_handleTabSelection);

    // Initial load for the primary active view
    _simulateUpcomingLoading();
  }

  @override
  void dispose() {
    _tabController.removeListener(_handleTabSelection);
    _tabController.dispose();
    super.dispose();
  }

  /// Evaluates target index changes on click or swipe sequences
  void _handleTabSelection() {
    if (_tabController.indexIsChanging) {
      switch (_tabController.index) {
        case 0:
          _simulateUpcomingLoading();
          break;
        case 1:
          _simulateCompletedLoading();
          break;
        case 2:
          _simulateCanceledLoading();
          break;
      }
    }
  }

  /// Simulation payload pipeline for Upcoming entries
  void _simulateUpcomingLoading() async {
    if (_isUpcomingLoading && _tabController.index != 0) return;

    setState(() => _isUpcomingLoading = true);
    await Future.delayed(const Duration(milliseconds: 2500));

    if (mounted) {
      setState(() => _isUpcomingLoading = false);
    }
  }

  /// Simulation payload pipeline for historical completed actions
  void _simulateCompletedLoading() async {
    if (_isCompletedLoading) return;

    setState(() => _isCompletedLoading = true);
    // Executing your specified 6000ms delay window
    await Future.delayed(const Duration(milliseconds: 6000));

    if (mounted) {
      setState(() => _isCompletedLoading = false);
    }
  }

  /// Simulation payload pipeline for Canceled empty ledger states
  void _simulateCanceledLoading() async {
    if (_isCanceledLoading) return;

    setState(() => _isCanceledLoading = true);
    await Future.delayed(const Duration(milliseconds: 1500));

    if (mounted) {
      setState(() => _isCanceledLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: context.colorScheme.surface,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: context.colorScheme.onSurface,
            size: AppDimensions.iconS,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Booking History',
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
                // 1. STICKY TAB FILTER NAVIGATION STRIP
                Container(
                  color: context.colorScheme.surface,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.paddingM,
                    vertical: AppDimensions.paddingXS,
                  ),
                  child: TabBar(
                    controller: _tabController,
                    isScrollable: false,
                    dividerColor: Colors.transparent,
                    indicatorSize: TabBarIndicatorSize.tab,
                    indicator: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusL,
                      ),
                      color: context.colorScheme.primaryContainer.withValues(
                        alpha: 0.4,
                      ),
                    ),
                    labelColor: context.colorScheme.onPrimaryContainer,
                    unselectedLabelColor: context.colorScheme.onSurfaceVariant,
                    labelStyle: context.textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    unselectedLabelStyle: context.textTheme.labelLarge,
                    tabs: const [
                      Tab(text: 'Upcoming'),
                      Tab(text: 'Completed'),
                      Tab(text: 'Canceled'),
                    ],
                  ),
                ),

                // 2. MAIN LIST VIEWS BINDING ACTIVE LOAD DRIVERS
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      // Upcoming View Interface Pane
                      BookingUpcomingListView(isLoading: _isUpcomingLoading),

                      // Completed History View Interface Pane
                      BookingCompletedListView(isLoading: _isCompletedLoading),

                      // Canceled Empty Placeholder State with structural simulation handler
                      _isCanceledLoading
                          ? const BookingCompletedSkeletonList(
                              itemCount: 1,
                            ) // Using a matching layout skeleton frame
                          : const AppEmptyStatePlaceholder(
                              icon: Icons.calendar_today_outlined,
                              message: 'No canceled bookings found.',
                            ),
                    ],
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
