// import 'package:flutter/material.dart';

// import '../../../../../../core/constants/app_dimensions.dart';
// import '../../../../../service_catalog/presentation/screens/service_catalog_detail_screen.dart';
// import 'home_recommended_card.dart';

// class HomeRecommendedServices extends StatefulWidget {
//   final Function(Map<String, dynamic>) onBookTap;
//   const HomeRecommendedServices({super.key, required this.onBookTap});

//   @override
//   State<HomeRecommendedServices> createState() =>
//       _HomeRecommendedServicesState();
// }

// class _HomeRecommendedServicesState extends State<HomeRecommendedServices> {
//   // ... your services list remains the same ...

//   // Added 'isInstant' to match the requirements of AppPriceActionButtonRow
//   final List<Map<String, dynamic>> services = [
//     {
//       'title': 'Deep Home Sanitization',
//       'category': 'Cleaning',
//       'price': 'TSh 15,000',
//       'duration': '2 hrs',
//       'rating': 4.9,
//       'isInstant': true, // Added
//       'imageUrl':
//           'https://images.unsplash.com/photo-1581578731548-c64695cc6952?q=80&w=400',
//     },
//     {
//       'title': 'Central AC Inverter Installation',
//       'category': 'Electrical',
//       'price': 'Inspection First',
//       'duration': 'Needs Survey',
//       'rating': 4.9,
//       'isInstant': false, // Added
//       'imageUrl':
//           'https://images.unsplash.com/photo-1621905251189-08b45d6a269e?q=80&w=400',
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingM),
//       child: ListView.builder(
//         shrinkWrap: true,
//         physics: const NeverScrollableScrollPhysics(),
//         itemCount: services.length,
//         itemBuilder: (context, index) {
//           final service = services[index];
//           return HomeRecommendedCard(
//             service: service,
//             onBookTap: () => widget.onBookTap(service),
//             onCardTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => ServiceCatalogDetailScreen(
//                     // Use safe casting fallbacks to guarantee a string type is returned
//                     title: (service['title'] as String?) ?? '',
//                     price: (service['price'] as String?) ?? '',
//                     duration: (service['duration'] as String?) ?? '',
//                     rating: (service['rating'] as num?)?.toDouble() ?? 0.0,
//                     // Pay close attention to this key fallback mismatch check:
//                     imageUrl:
//                         (service['imageUrl'] as String?) ??
//                         (service['image'] as String?) ??
//                         '',
//                   ),
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../../../../core/constants/app_dimensions.dart';
// Ensure this points to your BuildContextX extension file
import '../../../../../service_catalog/presentation/screens/service_catalog_detail_screen.dart';
import 'home_recommended_card.dart';

class HomeRecommendedServices extends StatefulWidget {
  final Function(Map<String, dynamic>) onBookTap;
  const HomeRecommendedServices({super.key, required this.onBookTap});

  @override
  State<HomeRecommendedServices> createState() =>
      _HomeRecommendedServicesState();
}

class _HomeRecommendedServicesState extends State<HomeRecommendedServices> {
  // Centralized local mock data with defensive typing architecture keys
  final List<Map<String, dynamic>> services = [
    {
      'title': 'Deep Home Sanitization',
      'category': 'Cleaning',
      'price': 'TSh 15,000',
      'duration': '2 hrs',
      'rating': 4.9,
      'isInstant': true,
      'imageUrl':
          'https://images.unsplash.com/photo-1581578731548-c64695cc6952?q=80&w=400',
    },
    {
      'title': 'Central AC Inverter Installation',
      'category': 'Electrical',
      'price': 'Inspection First',
      'duration': 'Needs Survey',
      'rating': 4.9,
      'isInstant': false,
      'imageUrl':
          'https://images.unsplash.com/photo-1621905251189-08b45d6a269e?q=80&w=400',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingM),
      child: ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: services.length,
        itemBuilder: (context, index) {
          final service = services[index];
          return HomeRecommendedCard(
            service: service,
            onBookTap: () => widget.onBookTap(service),
            onCardTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ServiceCatalogDetailScreen(
                    // Runtime type-safety casts via safe defaults
                    title: (service['title'] as String?) ?? '',
                    price: (service['price'] as String?) ?? '',
                    duration: (service['duration'] as String?) ?? '',
                    rating: (service['rating'] as num?)?.toDouble() ?? 0.0,
                    imageUrl:
                        (service['imageUrl'] as String?) ??
                        (service['image'] as String?) ??
                        '',
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
