// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';

// class AllReviewsScreen extends StatelessWidget {
//   const AllReviewsScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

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
//           'My Reviews & Ratings',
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
//                 // 1. GLOBAL CONTRIBUTION SUMMARY CARD
//                 _buildMetricsPanel(theme),

//                 // SECTION SEPARATOR TITLE
//                 Padding(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: AppDimensions.paddingM,
//                     vertical: AppDimensions.paddingS,
//                   ),
//                   child: Align(
//                     alignment: Alignment.centerLeft,
//                     child: Text(
//                       'Your Review Feed',
//                       style: theme.textTheme.titleSmall?.copyWith(
//                         fontWeight: FontWeight.bold,
//                         color: theme.colorScheme.onSurfaceVariant,
//                       ),
//                     ),
//                   ),
//                 ),

//                 // 2. SCROLLABLE REVIEW REPOSITORY FEED
//                 Expanded(
//                   child: ListView.separated(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: AppDimensions.paddingM,
//                       vertical: AppDimensions.paddingXS,
//                     ),
//                     itemCount: 2,
//                     separatorBuilder: (context, index) => AppDimensions.gapM,
//                     itemBuilder: (context, index) {
//                       return _buildReviewCard(
//                         theme: theme,
//                         serviceName: index == 0
//                             ? 'Premium Vocal Tracking'
//                             : 'Acoustic Guitar Setup',
//                         providerName: index == 0
//                             ? 'Studio A • City Center'
//                             : 'Highlands Audio',
//                         dateString: index == 0
//                             ? 'May 28, 2026'
//                             : 'April 14, 2026',
//                         ratingGiven: index == 0 ? 5.0 : 4.0,
//                         reviewText: index == 0
//                             ? 'The acoustic environment here is world-class. Sound insulation is flawless and the engineer knew exactly how to capture the nuances of the lower registers. Absolute five stars!'
//                             : 'Solid gear layout and timely assistance. The tracking rooms are clean. Only dropping one star because the monitors had minor balancing variations, but we handled it quickly.',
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

//   Widget _buildMetricsPanel(ThemeData theme) {
//     return Container(
//       margin: const EdgeInsets.all(AppDimensions.paddingM),
//       padding: const EdgeInsets.all(AppDimensions.paddingM),
//       decoration: BoxDecoration(
//         color: theme.colorScheme.primaryContainer.withValues(alpha: 0.25),
//         borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
//         border: Border.all(
//           color: theme.colorScheme.primaryContainer.withValues(alpha: 0.6),
//         ),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceAround,
//         children: [
//           _buildStatColumn(
//             theme,
//             '4.8',
//             'Avg Rating Given',
//             Icons.star_rounded,
//             Colors.amber.shade700,
//           ),
//           Container(
//             width: 1,
//             height: 40,
//             color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
//           ),
//           _buildStatColumn(
//             theme,
//             '14',
//             'Total Reviews',
//             Icons.rate_review_rounded,
//             theme.colorScheme.primary,
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildStatColumn(
//     ThemeData theme,
//     String metric,
//     String label,
//     IconData icon,
//     Color iconColor,
//   ) {
//     return Column(
//       children: [
//         Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Icon(icon, size: 20, color: iconColor),
//             const SizedBox(width: 6),
//             Text(
//               metric,
//               style: theme.textTheme.headlineMedium?.copyWith(
//                 fontWeight: FontWeight.bold,
//                 color: theme.colorScheme.onSurface,
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 2),
//         Text(
//           label,
//           style: theme.textTheme.bodySmall?.copyWith(
//             color: theme.colorScheme.onSurfaceVariant,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildReviewCard({
//     required ThemeData theme,
//     required String serviceName,
//     required String providerName,
//     required String dateString,
//     required double ratingGiven,
//     required String reviewText,
//   }) {
//     return Container(
//       padding: const EdgeInsets.all(AppDimensions.paddingM),
//       decoration: BoxDecoration(
//         color: theme.colorScheme.surfaceContainerLow,
//         borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
//         border: Border.all(
//           color: theme.colorScheme.outlineVariant.withValues(alpha: 0.3),
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // CARD TITLE HEADER & POPUP INTERACTION MENU
//           Row(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       serviceName,
//                       style: theme.textTheme.titleSmall?.copyWith(
//                         fontWeight: FontWeight.bold,
//                       ),
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                     Text(
//                       providerName,
//                       style: theme.textTheme.bodySmall?.copyWith(
//                         color: theme.colorScheme.onSurfaceVariant,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               IconButton(
//                 icon: Icon(
//                   Icons.more_horiz_rounded,
//                   color: theme.colorScheme.outline,
//                   size: 20,
//                 ),
//                 padding: EdgeInsets.zero,
//                 constraints: const BoxConstraints(),
//                 onPressed: () {
//                   // Contextual action framework (Edit / Delete Review)
//                 },
//               ),
//             ],
//           ),

//           const Padding(
//             padding: EdgeInsets.symmetric(vertical: AppDimensions.paddingXS),
//             child: Divider(height: 1, thickness: 0.3),
//           ),

//           // RATINGS STAR TRACK MATRIX & DATE ROW
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Row(
//                 children: List.generate(5, (index) {
//                   return Icon(
//                     index < ratingGiven
//                         ? Icons.star_rounded
//                         : Icons.star_outline_rounded,
//                     color: Colors.amber.shade700,
//                     size: 16,
//                   );
//                 }),
//               ),
//               Text(
//                 dateString,
//                 style: theme.textTheme.bodySmall?.copyWith(
//                   color: theme.colorScheme.outline,
//                 ),
//               ),
//             ],
//           ),

//           AppDimensions.gapS,

//           // CONTENT FEEDBACK TEXT LAYER
//           Text(
//             reviewText,
//             style: theme.textTheme.bodyMedium?.copyWith(
//               color: theme.colorScheme.onSurface.withValues(alpha: 0.9),
//               height: 1.4,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';
// import '../../../../core/extensions/build_context_extensions.dart'; // Imported the context layer extensions

// class AllReviewsScreen extends StatelessWidget {
//   const AllReviewsScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: context.colorScheme.surface,
//       appBar: AppBar(
//         backgroundColor: context.colorScheme.surface,
//         elevation: 0,
//         leading: IconButton(
//           icon: Icon(
//             Icons.arrow_back_ios_new_rounded,
//             color: context.colorScheme.onSurface,
//             size: AppDimensions.iconM,
//           ),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: Text(
//           'My Reviews & Ratings',
//           style: context.textTheme.titleMedium?.copyWith(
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
//                 // 1. GLOBAL CONTRIBUTION SUMMARY CARD
//                 _buildMetricsPanel(context),

//                 // SECTION SEPARATOR TITLE
//                 Padding(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: AppDimensions.paddingM,
//                     vertical: AppDimensions.paddingS,
//                   ),
//                   child: Align(
//                     alignment: Alignment.centerLeft,
//                     child: Text(
//                       'Your Review Feed',
//                       style: context.textTheme.titleSmall?.copyWith(
//                         fontWeight: FontWeight.bold,
//                         color: context.colorScheme.onSurfaceVariant,
//                       ),
//                     ),
//                   ),
//                 ),

//                 // 2. SCROLLABLE REVIEW REPOSITORY FEED
//                 Expanded(
//                   child: ListView.separated(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: AppDimensions.paddingM,
//                       vertical: AppDimensions.paddingXS,
//                     ),
//                     itemCount: 2,
//                     separatorBuilder: (context, index) => AppDimensions.gapM,
//                     itemBuilder: (context, index) {
//                       return _buildReviewCard(
//                         context: context,
//                         serviceName: index == 0
//                             ? 'Premium Vocal Tracking'
//                             : 'Acoustic Guitar Setup',
//                         providerName: index == 0
//                             ? 'Studio A • City Center'
//                             : 'Highlands Audio',
//                         dateString: index == 0
//                             ? 'May 28, 2026'
//                             : 'April 14, 2026',
//                         ratingGiven: index == 0 ? 5.0 : 4.0,
//                         reviewText: index == 0
//                             ? 'The acoustic environment here is world-class. Sound insulation is flawless and the engineer knew exactly how to capture the nuances of the lower registers. Absolute five stars!'
//                             : 'Solid gear layout and timely assistance. The tracking rooms are clean. Only dropping one star because the monitors had minor balancing variations, but we handled it quickly.',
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

//   Widget _buildMetricsPanel(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.all(AppDimensions.paddingM),
//       padding: const EdgeInsets.all(AppDimensions.paddingM),
//       decoration: BoxDecoration(
//         color: context.colorScheme.primaryContainer.withValues(alpha: 0.25),
//         borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
//         border: Border.all(
//           color: context.colorScheme.primaryContainer.withValues(alpha: 0.6),
//         ),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceAround,
//         children: [
//           _buildStatColumn(
//             context,
//             '4.8',
//             'Avg Rating Given',
//             Icons.star_rounded,
//             Colors.amber.shade700,
//           ),
//           Container(
//             width: 1,
//             height: 40,
//             color: context.colorScheme.outlineVariant.withValues(alpha: 0.5),
//           ),
//           _buildStatColumn(
//             context,
//             '14',
//             'Total Reviews',
//             Icons.rate_review_rounded,
//             context.colorScheme.primary,
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildStatColumn(
//     BuildContext context,
//     String metric,
//     String label,
//     IconData icon,
//     Color iconColor,
//   ) {
//     return Column(
//       children: [
//         Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Icon(icon, size: AppDimensions.iconM, color: iconColor),
//             const SizedBox(width: AppDimensions.paddingXXS),
//             Text(
//               metric,
//               style: context.textTheme.headlineMedium?.copyWith(
//                 fontWeight: FontWeight.bold,
//                 color: context.colorScheme.onSurface,
//               ),
//             ),
//           ],
//         ),
//         AppDimensions.gapHXXS,
//         Text(
//           label,
//           style: context.textTheme.bodySmall?.copyWith(
//             color: context.colorScheme.onSurfaceVariant,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildReviewCard({
//     required BuildContext context,
//     required String serviceName,
//     required String providerName,
//     required String dateString,
//     required double ratingGiven,
//     required String reviewText,
//   }) {
//     return Container(
//       padding: const EdgeInsets.all(AppDimensions.paddingM),
//       decoration: BoxDecoration(
//         color: context.colorScheme.surfaceContainerLow,
//         borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
//         border: Border.all(
//           color: context.colorScheme.outlineVariant.withValues(alpha: 0.3),
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // CARD TITLE HEADER & POPUP INTERACTION MENU
//           Row(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       serviceName,
//                       style: context.textTheme.titleSmall?.copyWith(
//                         fontWeight: FontWeight.bold,
//                       ),
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                     Text(
//                       providerName,
//                       style: context.textTheme.bodySmall?.copyWith(
//                         color: context.colorScheme.onSurfaceVariant,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               IconButton(
//                 icon: Icon(
//                   Icons.more_horiz_rounded,
//                   color: context.colorScheme.outline,
//                   size: AppDimensions.iconM,
//                 ),
//                 padding: EdgeInsets.zero,
//                 constraints: const BoxConstraints(),
//                 onPressed: () {
//                   // Contextual action framework (Edit / Delete Review)
//                 },
//               ),
//             ],
//           ),

//           const Padding(
//             padding: EdgeInsets.symmetric(vertical: AppDimensions.paddingXS),
//             child: Divider(height: 1, thickness: 0.3),
//           ),

//           // RATINGS STAR TRACK MATRIX & DATE ROW
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Row(
//                 children: List.generate(5, (index) {
//                   return Icon(
//                     index < ratingGiven
//                         ? Icons.star_rounded
//                         : Icons.star_outline_rounded,
//                     color: Colors.amber.shade700,
//                     size: AppDimensions.iconS,
//                   );
//                 }),
//               ),
//               Text(
//                 dateString,
//                 style: context.textTheme.bodySmall?.copyWith(
//                   color: context.colorScheme.outline,
//                 ),
//               ),
//             ],
//           ),

//           AppDimensions.gapS,

//           // CONTENT FEEDBACK TEXT LAYER
//           Text(
//             reviewText,
//             style: context.textTheme.bodyMedium?.copyWith(
//               color: context.colorScheme.onSurface.withValues(alpha: 0.9),
//               height: 1.4,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';
// import '../../../../core/extensions/build_context_extensions.dart';
// import '../widgets/all_review/review_feed_card.dart';
// import '../widgets/all_review/review_metric_panel.dart';

// class AllReviewsScreen extends StatelessWidget {
//   const AllReviewsScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: context.colorScheme.surface,
//       appBar: AppBar(
//         backgroundColor: context.colorScheme.surface,
//         elevation: 0,
//         leading: IconButton(
//           icon: Icon(
//             Icons.arrow_back_ios_new_rounded,
//             color: context.colorScheme.onSurface,
//             size: AppDimensions.iconM,
//           ),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: Text(
//           'My Reviews & Ratings',
//           style: context.textTheme.titleMedium?.copyWith(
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
//                 // 1. GLOBAL CONTRIBUTION SUMMARY CARD Component
//                 const ReviewsMetricsPanel(),

//                 // SECTION SEPARATOR TITLE
//                 Padding(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: AppDimensions.paddingM,
//                     vertical: AppDimensions.paddingS,
//                   ),
//                   child: Align(
//                     alignment: Alignment.centerLeft,
//                     child: Text(
//                       'Your Review Feed',
//                       style: context.textTheme.titleSmall?.copyWith(
//                         fontWeight: FontWeight.bold,
//                         color: context.colorScheme.onSurfaceVariant,
//                       ),
//                     ),
//                   ),
//                 ),

//                 // 2. SCROLLABLE REVIEW REPOSITORY FEED
//                 Expanded(
//                   child: ListView.separated(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: AppDimensions.paddingM,
//                       vertical: AppDimensions.paddingXS,
//                     ),
//                     itemCount: 2,
//                     separatorBuilder: (context, index) => AppDimensions.gapM,
//                     itemBuilder: (context, index) {
//                       return ReviewFeedCard(
//                         serviceName: index == 0
//                             ? 'Premium Vocal Tracking'
//                             : 'Acoustic Guitar Setup',
//                         providerName: index == 0
//                             ? 'Studio A • City Center'
//                             : 'Highlands Audio',
//                         dateString: index == 0
//                             ? 'May 28, 2026'
//                             : 'April 14, 2026',
//                         ratingGiven: index == 0 ? 5.0 : 4.0,
//                         reviewText: index == 0
//                             ? 'The acoustic environment here is world-class. Sound insulation is flawless and the engineer knew exactly how to capture the nuances of the lower registers. Absolute five stars!'
//                             : 'Solid gear layout and timely assistance. The tracking rooms are clean. Only dropping one star because the monitors had minor balancing variations, but we handled it quickly.',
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

import 'dart:async'; // Required for Timer implementation
import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/extensions/build_context_extensions.dart';
import '../widgets/all_review/review_feed_card.dart';
import '../widgets/all_review/review_metric_panel.dart';
import '../widgets/shimmers/all_review_loading_view.dart';

class AllReviewsScreen extends StatefulWidget {
  const AllReviewsScreen({super.key});

  @override
  State<AllReviewsScreen> createState() => _AllReviewsScreenState();
}

class _AllReviewsScreenState extends State<AllReviewsScreen> {
  bool _isLoading = true;
  Timer? _loadingTimer;

  @override
  void initState() {
    super.initState();
    // Simulate API pipeline delay of 2 seconds
    _loadingTimer = Timer(const Duration(milliseconds: 2000), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    });
  }

  @override
  void dispose() {
    // Explicitly cancel timer thread to prevent memory leak/setState crashes on pop
    _loadingTimer?.cancel();
    super.dispose();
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
            size: AppDimensions.iconM,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'My Reviews & Ratings',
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
            // Dynamic swap state container
            child: _isLoading
                ? const AllReviewsLoadingView()
                : Column(
                    children: [
                      // 1. GLOBAL CONTRIBUTION SUMMARY CARD Component
                      const ReviewsMetricsPanel(),

                      // SECTION SEPARATOR TITLE
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppDimensions.paddingM,
                          vertical: AppDimensions.paddingS,
                        ),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Your Review Feed',
                            style: context.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: context.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ),

                      // 2. SCROLLABLE REVIEW REPOSITORY FEED
                      Expanded(
                        child: ListView.separated(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppDimensions.paddingM,
                            vertical: AppDimensions.paddingXS,
                          ),
                          itemCount: 2,
                          separatorBuilder: (context, index) =>
                              AppDimensions.gapM,
                          itemBuilder: (context, index) {
                            return ReviewFeedCard(
                              serviceName: index == 0
                                  ? 'Premium Vocal Tracking'
                                  : 'Acoustic Guitar Setup',
                              providerName: index == 0
                                  ? 'Studio A • City Center'
                                  : 'Highlands Audio',
                              dateString: index == 0
                                  ? 'May 28, 2026'
                                  : 'April 14, 2026',
                              ratingGiven: index == 0 ? 5.0 : 4.0,
                              reviewText: index == 0
                                  ? 'The acoustic environment here is world-class. Sound insulation is flawless and the engineer knew exactly how to capture the nuances of the lower registers. Absolute five stars!'
                                  : 'Solid gear layout and timely assistance. The tracking rooms are clean. Only dropping one star because the monitors had minor balancing variations, but we handled it quickly.',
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
