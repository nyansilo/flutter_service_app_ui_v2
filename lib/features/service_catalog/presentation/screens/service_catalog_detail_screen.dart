// import 'package:flutter/material.dart';
// import '../../../core/constants/app_dimensions.dart';
// import 'booking_checkout_screen.dart';

// class ServiceDetailScreen extends StatelessWidget {
//   final String title;
//   final String price;
//   final String duration;
//   final double rating;
//   final String imageUrl;

//   const ServiceDetailScreen({
//     super.key,
//     required this.title,
//     required this.price,
//     required this.duration,
//     required this.rating,
//     required this.imageUrl,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     // Contextual list representing explicitly covered work boundaries
//     final List<String> inclusions = [
//       'Comprehensive inspection of functional nodes',
//       'High-grade eco-friendly cleaning agents included',
//       'Post-service structural testing & safety check',
//       '30-day labor assurance warranty protection',
//     ];

//     return Scaffold(
//       backgroundColor: theme.colorScheme.surface,
//       body: SafeArea(
//         top:
//             false, // Allows image banner to float flush behind system status bars
//         child: Center(
//           child: ConstrainedBox(
//             constraints: const BoxConstraints(
//               maxWidth: AppDimensions.maxDashboardWidth,
//             ),
//             child: Column(
//               children: [
//                 // 1. MAIN SCROLLABLE SERVICE PROFILES MATRIX
//                 Expanded(
//                   child: CustomScrollView(
//                     slivers: [
//                       // Modern Collapsing Header Image Space
//                       SliverAppBar(
//                         expandedHeight: 260,
//                         pinned: true,
//                         backgroundColor: theme.colorScheme.surface,
//                         elevation: 0,
//                         scrolledUnderElevation: 0,
//                         leading: CircleAvatar(
//                           backgroundColor: theme.colorScheme.surface.withValues(
//                             alpha: 0.8,
//                           ),
//                           child: IconButton(
//                             icon: const Icon(
//                               Icons.arrow_back_ios_new_rounded,
//                               size: 18,
//                             ),
//                             onPressed: () => Navigator.pop(context),
//                           ),
//                         ),
//                         flexibleSpace: FlexibleSpaceBar(
//                           background: Stack(
//                             fit: StackFit.expand,
//                             children: [
//                               Image.network(imageUrl, fit: BoxFit.cover),
//                               // Smooth dark gradient blend on bottom edge for text legibility
//                               Container(
//                                 decoration: BoxDecoration(
//                                   gradient: LinearGradient(
//                                     begin: Alignment.topCenter,
//                                     end: Alignment.bottomCenter,
//                                     colors: [
//                                       Colors.transparent,
//                                       Colors.black.withValues(alpha: 0.4),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),

//                       // Core Service Details Information Blocks
//                       SliverPadding(
//                         padding: const EdgeInsets.all(AppDimensions.paddingM),
//                         sliver: SliverList(
//                           delegate: SliverChildListDelegate([
//                             // Title & Price Header Row
//                             Row(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Expanded(
//                                   child: Text(
//                                     title,
//                                     style: theme.textTheme.headlineSmall
//                                         ?.copyWith(fontWeight: FontWeight.bold),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             AppDimensions.gapS,

//                             // Meta Pills Metric Ribbon
//                             Row(
//                               children: [
//                                 Icon(
//                                   Icons.star_rounded,
//                                   color: Colors.amber,
//                                   size: AppDimensions.iconS,
//                                 ),
//                                 const SizedBox(width: 4),
//                                 Text(
//                                   rating.toString(),
//                                   style: theme.textTheme.bodyMedium?.copyWith(
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                                 const SizedBox(width: 12),
//                                 Icon(
//                                   Icons.access_time_rounded,
//                                   color: theme.colorScheme.outline,
//                                   size: AppDimensions.iconS,
//                                 ),
//                                 const SizedBox(width: 4),
//                                 Text(
//                                   duration,
//                                   style: theme.textTheme.bodyMedium?.copyWith(
//                                     color: theme.colorScheme.onSurfaceVariant,
//                                   ),
//                                 ),
//                               ],
//                             ),

//                             AppDimensions.gapL,
//                             const Divider(),
//                             AppDimensions.gapM,

//                             // Description Block Section Title
//                             Text(
//                               'About Service',
//                               style: theme.textTheme.titleMedium?.copyWith(
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             AppDimensions.gapS,
//                             Text(
//                               'Get premier professional execution delivered right to your doorstep. Our certified service specialists arrive with standardized diagnostics kits, executing tasks with zero disruption to your space. Perfect choice for busy homes and workplaces.',
//                               style: theme.textTheme.bodyMedium?.copyWith(
//                                 color: theme.colorScheme.onSurfaceVariant,
//                                 height: 1.5,
//                               ),
//                             ),

//                             AppDimensions.gapL,

//                             // Structural Scope Inclusions Layout Segment
//                             Text(
//                               "What's Included",
//                               style: theme.textTheme.titleMedium?.copyWith(
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             AppDimensions.gapS,
//                             ...inclusions.map(
//                               (inclusion) => Padding(
//                                 padding: const EdgeInsets.symmetric(
//                                   vertical: 6.0,
//                                 ),
//                                 child: Row(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Icon(
//                                       Icons.check_circle_outline_rounded,
//                                       color: theme.colorScheme.primary,
//                                       size: AppDimensions.iconS,
//                                     ),
//                                     AppDimensions.gapM,
//                                     Expanded(
//                                       child: Text(
//                                         inclusion,
//                                         style: theme.textTheme.bodyMedium
//                                             ?.copyWith(
//                                               color: theme
//                                                   .colorScheme
//                                                   .onSurfaceVariant,
//                                             ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ]),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),

//                 // 2. STICKY BOOKING TRANSACTIONS BAR BOTTOM WRAPPER
//                 Container(
//                   padding: const EdgeInsets.all(AppDimensions.paddingM),
//                   decoration: BoxDecoration(
//                     color: theme.colorScheme.surfaceContainer,
//                     border: Border(
//                       top: BorderSide(
//                         color: theme.colorScheme.outlineVariant,
//                         width: AppDimensions.navBorderThin,
//                       ),
//                     ),
//                   ),
//                   child: Row(
//                     children: [
//                       // Pricing Block Representation
//                       Expanded(
//                         child: Column(
//                           mainAxisSize: MainAxisSize.min,
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               'Total Base Price',
//                               style: theme.textTheme.labelMedium?.copyWith(
//                                 color: theme.colorScheme.onSurfaceVariant,
//                               ),
//                             ),
//                             const SizedBox(height: 2),
//                             Text(
//                               price,
//                               style: theme.textTheme.titleLarge?.copyWith(
//                                 color: theme.colorScheme.primary,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),

//                       // Primary Booking Call to Action Trigger Button
//                       Expanded(
//                         child: FilledButton(
//                           onPressed: () {
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (context) => BookingCheckoutScreen(
//                                   serviceTitle: title,
//                                   basePrice: price,
//                                 ),
//                               ),
//                             );
//                           },
//                           style: FilledButton.styleFrom(
//                             backgroundColor: theme.colorScheme.primary,
//                             foregroundColor: theme.colorScheme.onPrimary,
//                             padding: const EdgeInsets.symmetric(
//                               vertical: AppDimensions.paddingM,
//                             ),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(
//                                 AppDimensions.radiusM,
//                               ),
//                             ),
//                           ),
//                           child: const Text(
//                             'Book Now',
//                             style: TextStyle(fontWeight: FontWeight.bold),
//                           ),
//                         ),
//                       ),
//                     ],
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

// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';

// import '../../../review/presentation/screens/leave_review_screen.dart';
// import 'booking_checkout_screen.dart';

// class ServiceDetailScreen extends StatelessWidget {
//   final String title;
//   final String price;
//   final String duration;
//   final double rating;
//   final String imageUrl;
//   final String providerName;

//   const ServiceDetailScreen({
//     super.key,
//     required this.title,
//     required this.price,
//     required this.duration,
//     required this.rating,
//     required this.imageUrl,
//     this.providerName = 'Professional Specialist',
//   });

//   void _openReviewModal(BuildContext context) async {
//     final Map<String, dynamic>? reviewResult =
//         await Navigator.push<Map<String, dynamic>>(
//           context,
//           MaterialPageRoute(
//             builder: (context) =>
//                 AddReviewScreen(providerName: providerName, serviceTag: title),
//             fullscreenDialog: true,
//           ),
//         );

//     if (reviewResult != null && context.mounted) {
//       final int capturedRating = reviewResult['rating'] as int;
//       final String capturedComment = reviewResult['comment'] as String;

//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(
//             'Review submitted! $capturedRating Stars: "$capturedComment"',
//           ),
//           backgroundColor: Colors.green,
//           behavior: SnackBarBehavior.floating,
//         ),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     final List<String> inclusions = [
//       'Comprehensive inspection of functional nodes',
//       'High-grade eco-friendly cleaning agents included',
//       'Post-service structural testing & safety check',
//       '30-day labor assurance warranty protection',
//     ];

//     return Scaffold(
//       backgroundColor: theme.colorScheme.surface,
//       body: SafeArea(
//         top: false,
//         child: Center(
//           child: ConstrainedBox(
//             constraints: const BoxConstraints(
//               maxWidth: AppDimensions.maxDashboardWidth,
//             ),
//             child: Column(
//               children: [
//                 // 1. MAIN SCROLLABLE SERVICE PROFILES MATRIX
//                 Expanded(
//                   child: CustomScrollView(
//                     slivers: [
//                       SliverAppBar(
//                         expandedHeight: AppDimensions.size260,
//                         pinned: true,
//                         backgroundColor: theme.colorScheme.surface,
//                         elevation: 0,
//                         scrolledUnderElevation: 0,
//                         leading: Padding(
//                           padding: const EdgeInsets.all(
//                             AppDimensions.paddingXS,
//                           ),
//                           child: CircleAvatar(
//                             backgroundColor: theme.colorScheme.surface
//                                 .withValues(alpha: 0.8),
//                             child: IconButton(
//                               icon: Icon(
//                                 Icons.arrow_back_ios_new_rounded,
//                                 size: AppDimensions.iconXS,
//                               ),
//                               onPressed: () => Navigator.pop(context),
//                             ),
//                           ),
//                         ),
//                         flexibleSpace: FlexibleSpaceBar(
//                           background: Stack(
//                             fit: StackFit.expand,
//                             children: [
//                               Image.network(
//                                 imageUrl,
//                                 fit: BoxFit.cover,
//                                 errorBuilder: (context, error, stackTrace) {
//                                   return Container(
//                                     color:
//                                         theme.colorScheme.surfaceContainerHigh,
//                                     child: Icon(
//                                       Icons.image_not_supported_rounded,
//                                       color: theme.colorScheme.outlineVariant,
//                                       size: AppDimensions.iconL,
//                                     ),
//                                   );
//                                 },
//                               ),
//                               Container(
//                                 decoration: BoxDecoration(
//                                   gradient: LinearGradient(
//                                     begin: Alignment.topCenter,
//                                     end: Alignment.bottomCenter,
//                                     colors: [
//                                       Colors.transparent,
//                                       Colors.black.withValues(alpha: 0.4),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),

//                       SliverPadding(
//                         padding: const EdgeInsets.all(AppDimensions.paddingM),
//                         sliver: SliverList(
//                           delegate: SliverChildListDelegate([
//                             Row(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Expanded(
//                                   child: Text(
//                                     title,
//                                     style: theme.textTheme.headlineSmall
//                                         ?.copyWith(fontWeight: FontWeight.bold),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             AppDimensions.gapS,

//                             // UPDATED: RESPONSIVE SPLIT METRIC RIBBON & RIGHT-ALIGNED REVIEW LINK
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 // Left-side tracking metrics
//                                 Row(
//                                   children: [
//                                     Icon(
//                                       Icons.star_rounded,
//                                       color: Colors.amber,
//                                       size: AppDimensions.iconS,
//                                     ),
//                                     AppDimensions.gapXXS,
//                                     Text(
//                                       rating.toString(),
//                                       style: theme.textTheme.bodyMedium
//                                           ?.copyWith(
//                                             fontWeight: FontWeight.bold,
//                                           ),
//                                     ),
//                                     AppDimensions.gapS,
//                                     Icon(
//                                       Icons.access_time_rounded,
//                                       color: theme.colorScheme.outline,
//                                       size: AppDimensions.iconS,
//                                     ),
//                                     AppDimensions.gapXXS,
//                                     Text(
//                                       duration,
//                                       style: theme.textTheme.bodyMedium
//                                           ?.copyWith(
//                                             color: theme
//                                                 .colorScheme
//                                                 .onSurfaceVariant,
//                                           ),
//                                     ),
//                                   ],
//                                 ),

//                                 // Right-aligned actionable review button node
//                                 TextButton.icon(
//                                   onPressed: () => _openReviewModal(context),
//                                   icon: Icon(
//                                     Icons.rate_review_outlined,
//                                     size: AppDimensions.iconXS,
//                                   ),
//                                   label: const Text('Add Review'),
//                                   style: TextButton.styleFrom(
//                                     visualDensity: VisualDensity.compact,
//                                     foregroundColor: theme.colorScheme.primary,
//                                     textStyle: theme.textTheme.labelLarge
//                                         ?.copyWith(fontWeight: FontWeight.bold),
//                                     padding: const EdgeInsets.symmetric(
//                                       horizontal: AppDimensions.paddingS,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),

//                             AppDimensions.gapL,
//                             const Divider(
//                               thickness: AppDimensions.borderThicknessThin,
//                             ),
//                             AppDimensions.gapM,

//                             Text(
//                               'About Service',
//                               style: theme.textTheme.titleMedium?.copyWith(
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             AppDimensions.gapS,
//                             Text(
//                               'Get premier professional execution delivered right to your doorstep. Our certified service specialists arrive with standardized diagnostics kits, executing tasks with zero disruption to your space. Perfect choice for busy homes and workplaces.',
//                               style: theme.textTheme.bodyMedium?.copyWith(
//                                 color: theme.colorScheme.onSurfaceVariant,
//                                 height: AppDimensions.lineHeightTight,
//                               ),
//                             ),

//                             AppDimensions.gapL,

//                             Text(
//                               "What's Included",
//                               style: theme.textTheme.titleMedium?.copyWith(
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             AppDimensions.gapS,
//                             ...inclusions.map(
//                               (inclusion) => Padding(
//                                 padding: const EdgeInsets.symmetric(
//                                   vertical: AppDimensions.paddingXXS,
//                                 ),
//                                 child: Row(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Icon(
//                                       Icons.check_circle_outline_rounded,
//                                       color: theme.colorScheme.primary,
//                                       size: AppDimensions.iconS,
//                                     ),
//                                     AppDimensions.gapM,
//                                     Expanded(
//                                       child: Text(
//                                         inclusion,
//                                         style: theme.textTheme.bodyMedium
//                                             ?.copyWith(
//                                               color: theme
//                                                   .colorScheme
//                                                   .onSurfaceVariant,
//                                             ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ]),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),

//                 // 2. STICKY BOOKING TRANSACTIONS BAR (CLEAN BALANCED SINGLE-ACTION LAYOUT)
//                 Container(
//                   padding: const EdgeInsets.all(AppDimensions.paddingM),
//                   decoration: BoxDecoration(
//                     color: theme.colorScheme.surfaceContainer,
//                     border: Border(
//                       top: BorderSide(
//                         color: theme.colorScheme.outlineVariant,
//                         width: AppDimensions.borderThicknessThin,
//                       ),
//                     ),
//                   ),
//                   child: Row(
//                     children: [
//                       Expanded(
//                         flex: 1,
//                         child: Column(
//                           mainAxisSize: MainAxisSize.min,
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               'Total Base Price',
//                               style: theme.textTheme.labelMedium?.copyWith(
//                                 color: theme.colorScheme.onSurfaceVariant,
//                               ),
//                               maxLines: 1,
//                               overflow: TextOverflow.ellipsis,
//                             ),
//                             AppDimensions.gapXXS,
//                             Text(
//                               price,
//                               style: theme.textTheme.titleLarge?.copyWith(
//                                 color: theme.colorScheme.primary,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                               maxLines: 1,
//                               overflow: TextOverflow.ellipsis,
//                             ),
//                           ],
//                         ),
//                       ),
//                       AppDimensions.gapS,

//                       // Full width primary checkout trigger channel
//                       Expanded(
//                         flex: 1,
//                         child: FilledButton(
//                           onPressed: () {
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (context) => BookingCheckoutScreen(
//                                   serviceTitle: title,
//                                   basePrice: price,
//                                 ),
//                               ),
//                             );
//                           },
//                           style: FilledButton.styleFrom(
//                             backgroundColor: theme.colorScheme.primary,
//                             foregroundColor: theme.colorScheme.onPrimary,
//                             padding: const EdgeInsets.symmetric(
//                               vertical: AppDimensions.paddingM,
//                             ),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(
//                                 AppDimensions.radiusM,
//                               ),
//                             ),
//                           ),
//                           child: const Text(
//                             'Book Now',
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis,
//                             style: TextStyle(fontWeight: FontWeight.bold),
//                           ),
//                         ),
//                       ),
//                     ],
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

// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';
// import '../../../../core/extensions/build_context_extensions.dart';
// import '../../../../core/widgets/app_button.dart';
// import 'booking_checkout_screen.dart';

// class ServiceCatalogDetailScreen extends StatelessWidget {
//   final String title;
//   final String price;
//   final String duration;
//   final double rating;
//   final String imageUrl;

//   const ServiceCatalogDetailScreen({
//     super.key,
//     required this.title,
//     required this.price,
//     required this.duration,
//     required this.rating,
//     required this.imageUrl,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: context.colorScheme.surface,
//       body: CustomScrollView(
//         slivers: [
//           SliverAppBar(
//             expandedHeight: AppDimensions.size260,
//             pinned: true,
//             backgroundColor: context.colorScheme.surface,
//             leading: CircleAvatar(
//               backgroundColor: context.colorScheme.surface.withValues(
//                 alpha: AppDimensions.containerAlphaHigh,
//               ),
//               child: IconButton(
//                 icon: const Icon(Icons.arrow_back_ios_new_rounded),
//                 onPressed: () => Navigator.pop(context),
//               ),
//             ),
//             flexibleSpace: FlexibleSpaceBar(
//               background: Image.network(imageUrl, fit: BoxFit.cover),
//             ),
//           ),
//           SliverPadding(
//             padding: const EdgeInsets.all(AppDimensions.paddingM),
//             sliver: SliverList(
//               delegate: SliverChildListDelegate([
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Expanded(
//                       child: Text(
//                         title,
//                         style: context.textTheme.headlineMedium?.copyWith(
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                     Container(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: AppDimensions.paddingSM,
//                         vertical: AppDimensions.paddingXS,
//                       ),
//                       decoration: BoxDecoration(
//                         color: context.colorScheme.primaryContainer,
//                         borderRadius: BorderRadius.circular(
//                           AppDimensions.radiusS,
//                         ),
//                       ),
//                       child: Row(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Icon(
//                             Icons.star_rounded,
//                             color: Colors.amber.shade700,
//                             size: AppDimensions.iconS,
//                           ),
//                           AppDimensions.gapHXXS,
//                           Text(
//                             rating.toString(),
//                             style: context.textTheme.bodyMedium?.copyWith(
//                               fontWeight: FontWeight.bold,
//                               color: context.colorScheme.onPrimaryContainer,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//                 AppDimensions.gapVM,
//                 Row(
//                   children: [
//                     Icon(
//                       Icons.access_time_rounded,
//                       color: context.colorScheme.primary,
//                       size: AppDimensions.iconM,
//                     ),
//                     AppDimensions.gapHS,
//                     Text(
//                       'Estimated Duration: $duration',
//                       style: context.textTheme.bodyLarge,
//                     ),
//                   ],
//                 ),
//                 AppDimensions.gapVM,
//                 Text(
//                   'About Service',
//                   style: context.textTheme.titleMedium?.copyWith(
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 AppDimensions.gapVS,
//                 Text(
//                   'Experience top-tier craftsmanship tailored precisely to your schedule and specific domestic requirements. All service professionals are completely verified, insured, and background-checked to guarantee safety and premium service delivery across Tanzania.',
//                   style: context.textTheme.bodyMedium?.copyWith(
//                     color: context.colorScheme.onSurfaceVariant,
//                     height: AppDimensions.lineHeightTight15,
//                   ),
//                 ),
//                 const SizedBox(height: AppDimensions.size120),
//               ]),
//             ),
//           ),
//         ],
//       ),
//       bottomNavigationBar: SafeArea(
//         child: Container(
//           padding: const EdgeInsets.all(AppDimensions.paddingM),
//           decoration: BoxDecoration(
//             color: context.colorScheme.surface,
//             border: Border(
//               top: BorderSide(
//                 color: context.colorScheme.outlineVariant,
//                 width: AppDimensions.borderThicknessThick,
//               ),
//             ),
//           ),
//           child: Row(
//             children: [
//               Expanded(
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Total Price',
//                       style: context.textTheme.labelMedium?.copyWith(
//                         color: context.colorScheme.onSurfaceVariant,
//                       ),
//                     ),
//                     Text(
//                       price,
//                       style: context.textTheme.headlineSmall?.copyWith(
//                         fontWeight: FontWeight.w900,
//                         color: context.colorScheme.primary,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               AppDimensions.gapHM,
//               Expanded(
//                 flex: 2,
//                 child: AppButton(
//                   text: 'Book Now',
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => BookingCheckoutScreen(
//                           serviceTitle: title,
//                           basePrice: price,
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/extensions/build_context_extensions.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../review/presentation/screens/leave_review_screen.dart';
import 'booking_checkout_screen.dart';

class ServiceCatalogDetailScreen extends StatefulWidget {
  final String title;
  final String price;
  final String duration;
  final double rating;
  final String imageUrl;
  final String providerName;

  const ServiceCatalogDetailScreen({
    super.key,
    required this.title,
    required this.price,
    required this.duration,
    required this.rating,
    required this.imageUrl,
    this.providerName = 'Professional Specialist',
  });

  @override
  State<ServiceCatalogDetailScreen> createState() =>
      _ServiceCatalogDetailScreenState();
}

class _ServiceCatalogDetailScreenState
    extends State<ServiceCatalogDetailScreen> {
  bool _isBookmarked = false; // Added mutable tracking layer for bookmark state

  void _openReviewModal(BuildContext context) async {
    final Map<String, dynamic>? reviewResult =
        await Navigator.push<Map<String, dynamic>>(
          context,
          MaterialPageRoute(
            builder: (context) => AddReviewScreen(
              providerName: widget.providerName,
              serviceTag: widget.title,
            ),
            fullscreenDialog: true,
          ),
        );

    if (reviewResult != null && context.mounted) {
      final int capturedRating = reviewResult['rating'] as int;
      final String capturedComment = reviewResult['comment'] as String;
      // Using context extension with explicit success type parameterization
      context.showSnackBar(
        'Review submitted! $capturedRating Stars: "$capturedComment"',
      );
    }
  }

  void _toggleBookmark() {
    setState(() {
      _isBookmarked = !_isBookmarked;
    });

    context.showSnackBar(
      _isBookmarked
          ? 'Added service to your bookmarks.'
          : 'Removed service from bookmarks.',
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<String> inclusions = [
      'Comprehensive inspection of functional nodes',
      'High-grade eco-friendly cleaning agents included',
      'Post-service structural testing & safety check',
      '30-day labor assurance warranty protection',
    ];

    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      body: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppDimensions.maxDashboardWidth,
            ),
            child: Column(
              children: [
                // 1. MAIN SCROLLABLE SERVICE PROFILES MATRIX
                Expanded(
                  child: CustomScrollView(
                    slivers: [
                      SliverAppBar(
                        expandedHeight: AppDimensions.size260,
                        pinned: true,
                        backgroundColor: context.colorScheme.surface,
                        elevation: 0,
                        scrolledUnderElevation: 0,
                        // Customizing automatic leading back tracking
                        automaticallyImplyLeading: false,
                        leading: Padding(
                          padding: const EdgeInsets.all(
                            AppDimensions.paddingXS,
                          ),
                          child: CircleAvatar(
                            backgroundColor: context.colorScheme.surface
                                .withValues(alpha: 0.8),
                            child: IconButton(
                              icon: const Icon(
                                Icons.arrow_back_ios_new_rounded,
                                size: AppDimensions.iconXS,
                              ),
                              onPressed: () => Navigator.pop(context),
                            ),
                          ),
                        ),
                        flexibleSpace: FlexibleSpaceBar(
                          background: Stack(
                            fit: StackFit.expand,
                            children: [
                              Image.network(
                                widget.imageUrl,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    color: context
                                        .colorScheme
                                        .surfaceContainerHigh,
                                    child: Icon(
                                      Icons.image_not_supported_rounded,
                                      color: context.colorScheme.outlineVariant,
                                      size: AppDimensions.iconL,
                                    ),
                                  );
                                },
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.transparent,
                                      Colors.black.withValues(alpha: 0.4),
                                    ],
                                  ),
                                ),
                              ),
                              // BOOKMARK FLOATING NODE (Top-Right Alignment Layer)
                              Positioned(
                                top:
                                    context.viewPaddingTop +
                                    AppDimensions.paddingXS,
                                right: AppDimensions.paddingM,
                                child: CircleAvatar(
                                  backgroundColor: context.colorScheme.surface
                                      .withValues(alpha: 0.8),
                                  child: IconButton(
                                    icon: Icon(
                                      _isBookmarked
                                          ? Icons.bookmark_rounded
                                          : Icons.bookmark_border_rounded,
                                      color: _isBookmarked
                                          ? context.colorScheme.primary
                                          : context.colorScheme.onSurface,
                                      size: AppDimensions.iconS,
                                    ),
                                    onPressed: _toggleBookmark,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SliverPadding(
                        padding: const EdgeInsets.all(AppDimensions.paddingM),
                        sliver: SliverList(
                          delegate: SliverChildListDelegate([
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    widget.title,
                                    style: context.textTheme.headlineSmall
                                        ?.copyWith(fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                            ),
                            AppDimensions.gapS,
                            // RESPONSIVE SPLIT METRIC RIBBON & RIGHT-ALIGNED REVIEW LINK
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // Left-side tracking metrics
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.star_rounded,
                                      color: Colors.amber,
                                      size: AppDimensions.iconS,
                                    ),
                                    AppDimensions.gapXXS,
                                    Text(
                                      widget.rating.toString(),
                                      style: context.textTheme.bodyMedium
                                          ?.copyWith(
                                            fontWeight: FontWeight.bold,
                                          ),
                                    ),
                                    AppDimensions.gapS,
                                    Icon(
                                      Icons.access_time_rounded,
                                      color: context.colorScheme.outline,
                                      size: AppDimensions.iconS,
                                    ),
                                    AppDimensions.gapXXS,
                                    Text(
                                      widget.duration,
                                      style: context.textTheme.bodyMedium
                                          ?.copyWith(
                                            color: context
                                                .colorScheme
                                                .onSurfaceVariant,
                                          ),
                                    ),
                                  ],
                                ),
                                // Right-aligned actionable review button node
                                TextButton.icon(
                                  onPressed: () => _openReviewModal(context),
                                  icon: const Icon(
                                    Icons.rate_review_outlined,
                                    size: AppDimensions.iconXS,
                                  ),
                                  label: const Text('Add Review'),
                                  style: TextButton.styleFrom(
                                    visualDensity: VisualDensity.compact,
                                    foregroundColor:
                                        context.colorScheme.primary,
                                    textStyle: context.textTheme.labelLarge
                                        ?.copyWith(fontWeight: FontWeight.bold),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: AppDimensions.paddingS,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            AppDimensions.gapL,
                            const Divider(
                              thickness: AppDimensions.borderThicknessThin,
                            ),
                            AppDimensions.gapM,
                            Text(
                              'About Service',
                              style: context.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            AppDimensions.gapS,
                            Text(
                              'Get premier professional execution delivered right to your doorstep. Our certified service specialists arrive with standardized diagnostics kits, executing tasks with zero disruption to your space. Perfect choice for busy homes and workplaces.',
                              style: context.textTheme.bodyMedium?.copyWith(
                                color: context.colorScheme.onSurfaceVariant,
                                height: AppDimensions.lineHeightTight,
                              ),
                            ),
                            AppDimensions.gapL,
                            Text(
                              "What's Included",
                              style: context.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            AppDimensions.gapS,
                            ...inclusions.map(
                              (inclusion) => Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: AppDimensions.paddingXXS,
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Icon(
                                      Icons.check_circle_outline_rounded,
                                      color: context.colorScheme.primary,
                                      size: AppDimensions.iconS,
                                    ),
                                    AppDimensions.gapM,
                                    Expanded(
                                      child: Text(
                                        inclusion,
                                        style: context.textTheme.bodyMedium
                                            ?.copyWith(
                                              color: context
                                                  .colorScheme
                                                  .onSurfaceVariant,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ]),
                        ),
                      ),
                    ],
                  ),
                ),
                // 2. STICKY BOOKING TRANSACTIONS BAR (ENHANCED WITH APP_BUTTON)
                Container(
                  padding: const EdgeInsets.all(AppDimensions.paddingM),
                  decoration: BoxDecoration(
                    color: context.colorScheme.surfaceContainer,
                    border: Border(
                      top: BorderSide(
                        color: context.colorScheme.outlineVariant,
                        width: AppDimensions.borderThicknessThin,
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Total Base Price',
                              style: context.textTheme.labelMedium?.copyWith(
                                color: context.colorScheme.onSurfaceVariant,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            AppDimensions.gapXXS,
                            Text(
                              widget.price,
                              style: context.textTheme.titleLarge?.copyWith(
                                color: context.colorScheme.primary,
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      AppDimensions.gapS,
                      Expanded(
                        flex: 1,
                        child: AppButton(
                          text: 'Book Now',
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => BookingCheckoutScreen(
                                  serviceTitle: widget.title,
                                  basePrice: widget.price,
                                ),
                              ),
                            );
                          },
                        ),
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
