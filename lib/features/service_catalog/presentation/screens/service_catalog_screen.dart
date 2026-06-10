// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';
// import '../../../../core/extensions/build_context_extensions.dart';
// import '../widgets/persistent_category_filter_bar.dart';
// import '../widgets/service_catalog_grid_card.dart';
// import '../widgets/custom_quote_bottom_sheet.dart';
// import '../widgets/instant_basket_overlay.dart';
// import 'service_catalog_detail_screen.dart';

// class ServiceCatalogDashboardScreen extends StatefulWidget {
//   final String initialCategory;

//   const ServiceCatalogDashboardScreen({
//     super.key,
//     this.initialCategory = 'All Services',
//   });

//   @override
//   State<ServiceCatalogDashboardScreen> createState() =>
//       _ServiceCatalogDashboardScreenState();
// }

// class _ServiceCatalogDashboardScreenState
//     extends State<ServiceCatalogDashboardScreen> {
//   late String _activeCategory;
//   final List<Map<String, dynamic>> _instantBasket = [];

//   final List<String> _catalogFilters = [
//     'All Services',
//     'Plumbing',
//     'Electrical',
//     'Painting',
//     'Cleaning',
//     'HVAC',
//     'Handyman',
//   ];

//   final List<Map<String, dynamic>> _catalogItems = [
//     // --- TRACK 1: INSTANT BASKET SERVICES ---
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
//     // --- TRACK 2: CUSTOM PROJECT QUOTE SERVICES ---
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

//   @override
//   void initState() {
//     super.initState();
//     _activeCategory = widget.initialCategory;
//   }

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
//     // REPLACED: Hardcoded 600 width breakpoint with your core extension helper
//     final crossAxisCount = context.isTablet ? 3 : 2;

//     return Scaffold(
//       backgroundColor: context.colorScheme.surface,
//       body: SafeArea(
//         child: Center(
//           child: ConstrainedBox(
//             constraints: const BoxConstraints(
//               maxWidth: AppDimensions.maxDashboardWidth,
//             ),
//             child: Stack(
//               children: [
//                 CustomScrollView(
//                   slivers: [
//                     SliverAppBar(
//                       floating: true,
//                       snap: true,
//                       backgroundColor: context.colorScheme.surface,
//                       elevation: 0,
//                       scrolledUnderElevation: 0,
//                       leading: IconButton(
//                         icon: const Icon(
//                           Icons.arrow_back_ios_new_rounded,
//                           // REPLACED: Hardcoded 20 with AppDimensions token
//                           size: AppDimensions.iconM,
//                         ),
//                         onPressed: () => Navigator.pop(context),
//                       ),
//                       title: Text(
//                         'Explore Services',
//                         style: context.textTheme.titleLarge?.copyWith(
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                     SliverPersistentHeader(
//                       pinned: true,
//                       delegate: PersistentCategoryFilterBar(
//                         categories: _catalogFilters,
//                         selectedCategory: _activeCategory,
//                         onCategorySelected: (category) {
//                           setState(() {
//                             _activeCategory = category;
//                           });
//                         },
//                       ),
//                     ),
//                     SliverPadding(
//                       padding: EdgeInsets.only(
//                         left: AppDimensions.paddingM,
//                         right: AppDimensions.paddingM,
//                         top: AppDimensions.paddingM,
//                         // REPLACED: Hardcoded 110 with AppDimensions token
//                         bottom: _instantBasket.isNotEmpty
//                             ? AppDimensions.size110
//                             : AppDimensions.paddingM,
//                       ),
//                       sliver: SliverGrid(
//                         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                           crossAxisCount: crossAxisCount,
//                           crossAxisSpacing: AppDimensions.paddingM,
//                           mainAxisSpacing: AppDimensions.paddingM,
//                           childAspectRatio: 0.76, // Explicit Layout ratio
//                         ),
//                         delegate: SliverChildBuilderDelegate((context, index) {
//                           final item = _catalogItems[index];
//                           return ServiceCatalogGridCard(
//                             title: item['title'] as String,
//                             basePrice: item['price'] as String,
//                             durationEstimation: item['duration'] as String,
//                             rating: item['rating'] as double,
//                             imageUrl: item['image'] as String,
//                             isInstantTrack: item['isInstant'] as bool,
//                             onCardTap: () {
//                               Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (context) =>
//                                       ServiceCatalogDetailScreen(
//                                         title: item['title'] as String,
//                                         price: item['price'] as String,
//                                         duration: item['duration'] as String,
//                                         rating: item['rating'] as double,
//                                         imageUrl: item['image'] as String,
//                                       ),
//                                 ),
//                               );
//                             },
//                             onBookTap: () => _handleBookTap(item),
//                           );
//                         }, childCount: _catalogItems.length),
//                       ),
//                     ),
//                   ],
//                 ),
//                 InstantBasketOverlay(
//                   basketItems: _instantBasket,
//                   onClearBasket: () {
//                     setState(() => _instantBasket.clear());
//                   },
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
import '../../../../core/extensions/build_context_extensions.dart';
import '../widgets/persistent_category_filter_bar.dart';
import '../widgets/service_catalog_grid_card.dart';
import '../widgets/custom_quote_bottom_sheet.dart';
import '../widgets/instant_basket_overlay.dart';
// Updated import path to match the consistent naming
import 'service_catalog_detail_screen.dart';

class ServiceCatalogDashboardScreen extends StatefulWidget {
  final String initialCategory;

  const ServiceCatalogDashboardScreen({
    super.key,
    this.initialCategory = 'All Services',
  });

  @override
  State<ServiceCatalogDashboardScreen> createState() =>
      _ServiceCatalogDashboardScreenState();
}

class _ServiceCatalogDashboardScreenState
    extends State<ServiceCatalogDashboardScreen> {
  late String _activeCategory;
  final List<Map<String, dynamic>> _instantBasket = [];

  final List<String> _catalogFilters = [
    'All Services',
    'Plumbing',
    'Electrical',
    'Painting',
    'Cleaning',
    'HVAC',
    'Handyman',
  ];

  final List<Map<String, dynamic>> _catalogItems = [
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
  void initState() {
    super.initState();
    _activeCategory = widget.initialCategory;
  }

  void _handleBookTap(Map<String, dynamic> item) {
    if (item['isInstant'] as bool) {
      setState(() {
        _instantBasket.add(item);
      });
    } else {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: context.colorScheme.surface,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppDimensions.radiusL),
          ),
        ),
        builder: (context) => CustomQuoteBottomSheet(item: item),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final crossAxisCount = context.isTablet ? 3 : 2;

    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppDimensions.maxDashboardWidth,
            ),
            child: Stack(
              children: [
                CustomScrollView(
                  slivers: [
                    SliverAppBar(
                      floating: true,
                      snap: true,
                      backgroundColor: context.colorScheme.surface,
                      elevation: 0,
                      scrolledUnderElevation: 0,
                      leading: IconButton(
                        icon: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                          size: AppDimensions.iconM,
                        ),
                        onPressed: () => Navigator.pop(context),
                      ),
                      title: Text(
                        'Explore Services',
                        style: context.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SliverPersistentHeader(
                      pinned: true,
                      delegate: PersistentCategoryFilterBar(
                        categories: _catalogFilters,
                        selectedCategory: _activeCategory,
                        onCategorySelected: (category) {
                          setState(() {
                            _activeCategory = category;
                          });
                        },
                      ),
                    ),
                    SliverPadding(
                      padding: EdgeInsets.only(
                        left: AppDimensions.paddingM,
                        right: AppDimensions.paddingM,
                        top: AppDimensions.paddingM,
                        bottom: _instantBasket.isNotEmpty
                            ? AppDimensions.size110
                            : AppDimensions.paddingM,
                      ),
                      sliver: SliverGrid(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: crossAxisCount,
                          crossAxisSpacing: AppDimensions.paddingM,
                          mainAxisSpacing: AppDimensions.paddingM,
                          childAspectRatio:
                              AppDimensions.catalogCardAspectRatio,
                        ),
                        delegate: SliverChildBuilderDelegate((context, index) {
                          final item = _catalogItems[index];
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
                                  builder: (context) =>
                                      ServiceCatalogDetailScreen(
                                        title: item['title'] as String,
                                        price: item['price'] as String,
                                        duration: item['duration'] as String,
                                        rating: item['rating'] as double,
                                        imageUrl: item['image'] as String,
                                      ),
                                ),
                              );
                            },
                            onBookTap: () => _handleBookTap(item),
                          );
                        }, childCount: _catalogItems.length),
                      ),
                    ),
                  ],
                ),
                InstantBasketOverlay(
                  basketItems: _instantBasket,
                  onClearBasket: () {
                    setState(() => _instantBasket.clear());
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
