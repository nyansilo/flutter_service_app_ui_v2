// import 'package:flutter/material.dart';
// import '../../../../../core/constants/app_dimensions.dart';

// class HomePopularServices extends StatelessWidget {
//   const HomePopularServices({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     // Grid data setup containing target imagery, service descriptions, and pricing thresholds
//     final List<Map<String, dynamic>> popularServices = [
//       {
//         'category': 'House Painting',
//         'price': '\$35/hr',
//         'imageUrl':
//             'https://images.unsplash.com/photo-1562259949-e8e7689d7828?q=80&w=400',
//       },
//       {
//         'category': 'Plumbing Repair',
//         'price': '\$50/hr',
//         'imageUrl':
//             'https://images.unsplash.com/photo-1504328345606-18bbc8c9d7d1?q=80&w=400',
//       },
//       {
//         'category': 'Lawn Mowing',
//         'price': '\$25/hr',
//         'imageUrl':
//             'https://images.unsplash.com/photo-1533460004989-cef01064af7e?q=80&w=400',
//       },
//       {
//         'category': 'Home Moving',
//         'price': '\$70/hr',
//         'imageUrl':
//             'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?q=80&w=400',
//       },
//     ];

//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingM),
//       child: GridView.builder(
//         shrinkWrap: true,
//         physics: const NeverScrollableScrollPhysics(),
//         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount:
//               2, // Enforces exactly two elements per horizontal row row
//           crossAxisSpacing: AppDimensions.paddingM, // Tokenized design spacing
//           mainAxisSpacing: AppDimensions.paddingM,
//           childAspectRatio:
//               0.82, // Proportional scale layout protecting vertical space from text overflows
//         ),
//         itemCount: popularServices
//             .length, // Set to 4 items total to cleanly fill exactly 2 structural rows
//         itemBuilder: (context, index) {
//           final service = popularServices[index];
//           return Container(
//             decoration: BoxDecoration(
//               color: theme.colorScheme.surfaceContainerHigh,
//               borderRadius: BorderRadius.circular(AppDimensions.radiusL),
//               border: Border.all(
//                 color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
//               ),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // 1. TOP ELEMENT: Proportional Image Frame asset clipped to upper layout bounds
//                 Expanded(
//                   child: ClipRRect(
//                     borderRadius: const BorderRadius.only(
//                       topLeft: Radius.circular(AppDimensions.radiusL),
//                       topRight: Radius.circular(AppDimensions.radiusL),
//                     ),
//                     child: Image.network(
//                       service['imageUrl'] as String,
//                       width: double.infinity,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),

//                 // 2. BOTTOM ELEMENT: Metadata Display & Execution Interactive Panel
//                 Padding(
//                   padding: const EdgeInsets.all(AppDimensions.paddingM),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Category Structural Title Text
//                       Text(
//                         service['category'] as String,
//                         style: theme.textTheme.titleMedium?.copyWith(
//                           fontWeight: FontWeight
//                               .w600, // Matching uniform design profile hierarchy
//                         ),
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                       ),

//                       AppDimensions.gapS,

//                       // Bottom Layout Action Row Block Split
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         crossAxisAlignment: CrossAxisAlignment
//                             .end, // Aligns button cleanly to the price baseline
//                         children: [
//                           // Left side metric combo: "start from" text stacked directly over the price parameter
//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 'start from',
//                                 style: theme.textTheme.bodySmall?.copyWith(
//                                   color: theme.colorScheme.onSurfaceVariant,
//                                 ),
//                               ),
//                               Text(
//                                 service['price'] as String,
//                                 style: theme.textTheme.titleSmall?.copyWith(
//                                   color: theme.colorScheme.primary,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                             ],
//                           ),

//                           // Right side action element: Interactive Plus Button Target Container
//                           InkWell(
//                             onTap: () {
//                               // Context selection logic triggers go here
//                             },
//                             borderRadius: BorderRadius.circular(
//                               AppDimensions.radiusS,
//                             ),
//                             child: Icon(
//                               Icons.add_circle_outline_rounded,
//                               color: theme.colorScheme.primary,
//                               size: AppDimensions
//                                   .iconL, // Direct token mapping to uniform 24.0dp standard scale
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import '../../../../../core/constants/app_dimensions.dart';
// import '../../../../../core/extensions/build_context_extensions.dart';
// import '../../../../service_catalog/presentation/screens/service_catalog_detail_screen.dart';
// import '../../../../service_catalog/presentation/widgets/custom_quote_bottom_sheet.dart';
// import '../../../../service_catalog/presentation/widgets/service_catalog_grid_card.dart';

// class HomePopularServices extends StatefulWidget {
//   const HomePopularServices({super.key});

//   @override
//   State<HomePopularServices> createState() => _HomePopularServicesState();
// }

// class _HomePopularServicesState extends State<HomePopularServices> {
//   // Grid data setup
//   // final List<Map<String, dynamic>> popularServices = [
//   //   {
//   //     'category': 'House Painting',
//   //     'price': '\$35/hr',
//   //     'imageUrl':
//   //         'https://images.unsplash.com/photo-1562259949-e8e7689d7828?q=80&w=400',
//   //   },
//   //   {
//   //     'category': 'Plumbing Repair',
//   //     'price': '\$50/hr',
//   //     'imageUrl':
//   //         'https://images.unsplash.com/photo-1504328345606-18bbc8c9d7d1?q=80&w=400',
//   //   },
//   //   {
//   //     'category': 'Lawn Mowing',
//   //     'price': '\$25/hr',
//   //     'imageUrl':
//   //         'https://images.unsplash.com/photo-1533460004989-cef01064af7e?q=80&w=400',
//   //   },
//   //   {
//   //     'category': 'Home Moving',
//   //     'price': '\$70/hr',
//   //     'imageUrl':
//   //         'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?q=80&w=400',
//   //   },
//   // ];

//   final List<Map<String, dynamic>> _instantBasket = [];

//   final List<Map<String, dynamic>> popularServices = [
//     {
//       'title': 'Premium Car Detailing',
//       'price': 'TSh 45,000',
//       'duration': '2-3 hrs',
//       'rating': 4.9,
//       'isInstant': true,
//       'image':
//           'https://images.unsplash.com/photo-1601584115197-04ecc0da31d7?w=200&auto=format&fit=crop&q=60',
//     },
//     {
//       'title': 'Classic Scissors Haircut',
//       'price': 'TSh 15,000',
//       'duration': '45 mins',
//       'rating': 4.8,
//       'isInstant': true,
//       'image':
//           'https://images.unsplash.com/photo-1503951914875-452162b0f3f1?w=200&auto=format&fit=crop&q=60',
//     },
//     {
//       'title': 'Full House Exterior Painting',
//       'price': 'Custom Quote',
//       'duration': 'Varies by Size',
//       'rating': 4.9,
//       'isInstant': false,
//       'image':
//           'https://images.unsplash.com/photo-1562259949-e8e7689d7828?w=200&auto=format&fit=crop&q=60',
//     },
//     {
//       'title': 'Central AC Inverter Installation',
//       'price': 'Inspection First',
//       'duration': 'Needs Survey',
//       'rating': 4.6,
//       'isInstant': false,
//       'image':
//           'https://images.unsplash.com/photo-1621905251189-08b45d6a269e?w=200&auto=format&fit=crop&q=60',
//     },
//   ];

//   void _handleBookTap(Map<String, dynamic> item) {
//     if (item['isInstant'] as bool) {
//       setState(() {
//         _instantBasket.add(item);
//       });
//     } else {
//       showModalBottomSheet(
//         context: context,
//         isScrollControlled: true,
//         backgroundColor: context.colorScheme.surface,
//         shape: const RoundedRectangleBorder(
//           borderRadius: BorderRadius.vertical(
//             top: Radius.circular(AppDimensions.radiusL),
//           ),
//         ),
//         builder: (context) => CustomQuoteBottomSheet(item: item),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingM),
//       child: GridView.builder(
//         shrinkWrap: true,
//         physics: const NeverScrollableScrollPhysics(),
//         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 2,
//           crossAxisSpacing: AppDimensions.paddingM,
//           mainAxisSpacing: AppDimensions.paddingM,
//           childAspectRatio: 0.82,
//         ),
//         itemCount: popularServices.length,
//         itemBuilder: (context, index) {
//           final item = popularServices[index];

//           return ServiceCatalogGridCard(
//             title: item['title'] as String,
//             basePrice: item['price'] as String,
//             durationEstimation: item['duration'] as String,
//             rating: item['rating'] as double,
//             imageUrl: item['image'] as String,
//             isInstantTrack: item['isInstant'] as bool,

//             onCardTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => ServiceCatalogDetailScreen(
//                     title: item['title'] as String,
//                     price: item['price'] as String,
//                     duration: item['duration'] as String,
//                     rating: item['rating'] as double,
//                     imageUrl: item['image'] as String,
//                   ),
//                 ),
//               );
//             },
//             onBookTap: () => _handleBookTap(item),
//           );
//         },
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../../../../core/constants/app_dimensions.dart';
import '../../../../../service_catalog/presentation/screens/service_catalog_detail_screen.dart';

import '../../../../../service_catalog/presentation/widgets/service_catalog_grid_card.dart';

class HomePopularServices extends StatefulWidget {
  final Function(Map<String, dynamic>) onBookTap;
  const HomePopularServices({super.key, required this.onBookTap});

  @override
  State<HomePopularServices> createState() => _HomePopularServicesState();
}

class _HomePopularServicesState extends State<HomePopularServices> {
  final List<Map<String, dynamic>> popularServices = [
    {
      'title': 'Premium Car Detailing',
      'price': 'TSh 45,000',
      'duration': '2-3 hrs',
      'rating': 4.9,
      'isInstant': true,
      'image':
          'https://images.unsplash.com/photo-1601584115197-04ecc0da31d7?w=200&auto=format&fit=crop&q=60',
    },
    {
      'title': 'Classic Scissors Haircut',
      'price': 'TSh 15,000',
      'duration': '45 mins',
      'rating': 4.8,
      'isInstant': true,
      'image':
          'https://images.unsplash.com/photo-1503951914875-452162b0f3f1?w=200&auto=format&fit=crop&q=60',
    },
    {
      'title': 'Full House Exterior Painting',
      'price': 'Custom Quote',
      'duration': 'Varies by Size',
      'rating': 4.9,
      'isInstant': false,
      'image':
          'https://images.unsplash.com/photo-1562259949-e8e7689d7828?w=200&auto=format&fit=crop&q=60',
    },
    {
      'title': 'Central AC Inverter Installation',
      'price': 'Inspection First',
      'duration': 'Needs Survey',
      'rating': 4.6,
      'isInstant': false,
      'image':
          'https://images.unsplash.com/photo-1621905251189-08b45d6a269e?w=200&auto=format&fit=crop&q=60',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingM),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        // FIX: The childAspectRatio of 0.70 gives the cards more width
        // relative to their height, which prevents vertical overflow.
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: AppDimensions.paddingM,
          mainAxisSpacing: AppDimensions.paddingM,
          childAspectRatio: 0.76,
        ),
        itemCount: popularServices.length,
        itemBuilder: (context, index) {
          final item = popularServices[index];

          return ServiceCatalogGridCard(
            title: item['title'] as String,
            basePrice: item['price'] as String,
            durationEstimation: item['duration'] as String,
            rating: item['rating'] as double,
            imageUrl: item['image'] as String,
            isInstantTrack: item['isInstant'] as bool,
            onCardTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ServiceCatalogDetailScreen(
                    title: item['title'] as String,
                    price: item['price'] as String,
                    duration: item['duration'] as String,
                    //rating: item['rating'] as double,
                    rating: (item['rating'] as num?)?.toDouble() ?? 0.0,
                    imageUrl: item['image'] as String,
                  ),
                ),
              );
            },
            onBookTap: () => widget.onBookTap(item),
          );
        },
      ),
    );
  }
}
