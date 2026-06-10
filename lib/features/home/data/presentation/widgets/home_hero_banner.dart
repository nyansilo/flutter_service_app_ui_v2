// import 'package:flutter/material.dart';
// import '../../../../../core/constants/app_dimensions.dart';

// class HomeHeroSlider extends StatefulWidget {
//   const HomeHeroSlider({super.key});

//   @override
//   State<HomeHeroSlider> createState() => _HomeHeroSliderState();
// }

// class _HomeHeroSliderState extends State<HomeHeroSlider> {
//   late final PageController _pageController;
//   int _currentIndex = 0;

//   final List<Map<String, dynamic>> _banners = [
//     {
//       'title': 'Spring Cleaning Sale',
//       'desc': 'Get up to 30% off your home sanitization requests this week.',
//       'tag': 'Special Offer',
//       'imageUrl':
//           'https://images.unsplash.com/photo-1581578731548-c64695cc6952?q=80&w=800',
//     },
//     {
//       'title': 'AC Service Express',
//       'desc':
//           'Stay chill ahead of the summer rush. Certified pros ready in 1 hour.',
//       'tag': 'Seasonal',
//       'imageUrl':
//           'https://images.unsplash.com/photo-1621905251189-08b45d6a269e?q=80&w=800',
//     },
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _pageController = PageController(viewportFraction: 0.9);
//   }

//   @override
//   void dispose() {
//     _pageController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         // 1. Banner Carousel Wrapper
//         SizedBox(
//           height: AppDimensions.heroCarouselHeight,
//           child: PageView.builder(
//             controller: _pageController,
//             itemCount: _banners.length,
//             onPageChanged: (index) {
//               setState(() => _currentIndex = index);
//             },
//             itemBuilder: (context, index) {
//               final item = _banners[index];
//               return Center(
//                 child: ConstrainedBox(
//                   constraints: const BoxConstraints(
//                     maxWidth: AppDimensions.heroBannerWidthMobileMax,
//                   ),
//                   child: Container(
//                     margin: const EdgeInsets.symmetric(
//                       horizontal: AppDimensions.paddingS,
//                     ),
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(
//                         AppDimensions.radiusXL,
//                       ),
//                       image: DecorationImage(
//                         image: NetworkImage(item['imageUrl'] as String),
//                         fit: BoxFit.cover,
//                       ),
//                     ),
//                     child: Container(
//                       padding: const EdgeInsets.all(AppDimensions.paddingL),
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(
//                           AppDimensions.radiusXL,
//                         ),
//                         gradient: LinearGradient(
//                           begin: Alignment.centerLeft,
//                           end: Alignment.centerRight,
//                           colors: [
//                             Colors.black.withValues(alpha: 0.85),
//                             Colors.black.withValues(alpha: 0.25),
//                           ],
//                         ),
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Container(
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: AppDimensions.paddingS,
//                               vertical: AppDimensions.paddingXS,
//                             ),
//                             decoration: BoxDecoration(
//                               color: Colors.white.withValues(alpha: 0.2),
//                               borderRadius: BorderRadius.circular(
//                                 AppDimensions.radiusS,
//                               ),
//                             ),
//                             child: Text(
//                               item['tag'] as String,
//                               style: theme.textTheme.labelSmall?.copyWith(
//                                 fontWeight: FontWeight.bold,
//                                 color: Colors.white,
//                               ),
//                             ),
//                           ),
//                           AppDimensions.gapS,
//                           Text(
//                             item['title'] as String,
//                             style: theme.textTheme.titleLarge?.copyWith(
//                               fontWeight: FontWeight.bold,
//                               color: Colors.white,
//                             ),
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis,
//                           ),
//                           AppDimensions.gapXS,
//                           Text(
//                             item['desc'] as String,
//                             style: theme.textTheme.bodyMedium?.copyWith(
//                               color: Colors.white.withValues(alpha: 0.85),
//                             ),
//                             maxLines: 2,
//                             overflow: TextOverflow.ellipsis,
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               );
//             },
//           ),
//         ),

//         // 2. Tokenized Spatial Clearance Gap
//         AppDimensions.gapM,

//         // 3. Externalized Layout Dot Indicators
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: List.generate(
//             _banners.length,
//             (index) => AnimatedContainer(
//               duration: const Duration(milliseconds: 300),
//               margin: const EdgeInsets.symmetric(
//                 horizontal: AppDimensions.paddingXS,
//               ),
//               height: AppDimensions.paddingS,
//               // Expands the width of the active index dynamically for a modern slider feel
//               width: _currentIndex == index
//                   ? AppDimensions.paddingXL
//                   : AppDimensions.paddingS,
//               decoration: BoxDecoration(
//                 color: _currentIndex == index
//                     ? theme.colorScheme.primary
//                     : theme.colorScheme.primary.withValues(alpha: 0.2),
//                 borderRadius: BorderRadius.circular(AppDimensions.radiusS),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart'; // Import containing your BuildContextX extension

class HomeHeroSlider extends StatefulWidget {
  const HomeHeroSlider({super.key});

  @override
  State<HomeHeroSlider> createState() => _HomeHeroSliderState();
}

class _HomeHeroSliderState extends State<HomeHeroSlider> {
  late final PageController _pageController;
  int _currentIndex = 0;

  final List<Map<String, dynamic>> _banners = [
    {
      'title': 'Spring Cleaning Sale',
      'desc': 'Get up to 30% off your home sanitization requests this week.',
      'tag': 'Special Offer',
      'imageUrl':
          'https://images.unsplash.com/photo-1581578731548-c64695cc6952?q=80&w=800',
    },
    {
      'title': 'AC Service Express',
      'desc':
          'Stay chill ahead of the summer rush. Certified pros ready in 1 hour.',
      'tag': 'Seasonal',
      'imageUrl':
          'https://images.unsplash.com/photo-1621905251189-08b45d6a269e?q=80&w=800',
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.9);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // 1. Banner Carousel Wrapper
        SizedBox(
          height: AppDimensions.heroCarouselHeight,
          child: PageView.builder(
            controller: _pageController,
            itemCount: _banners.length,
            onPageChanged: (index) {
              setState(() => _currentIndex = index);
            },
            itemBuilder: (context, index) {
              final item = _banners[index];
              return Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: AppDimensions.heroBannerWidthMobileMax,
                  ),
                  child: Container(
                    margin: const EdgeInsets.symmetric(
                      horizontal: AppDimensions.paddingS,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusXL,
                      ),
                      image: DecorationImage(
                        image: NetworkImage(item['imageUrl'] as String),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(AppDimensions.paddingL),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusXL,
                        ),
                        gradient: LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          colors: [
                            Colors.black.withValues(alpha: 0.85),
                            Colors.black.withValues(alpha: 0.25),
                          ],
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppDimensions.paddingS,
                              vertical: AppDimensions.paddingXS,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(
                                AppDimensions.radiusS,
                              ),
                            ),
                            child: Text(
                              item['tag'] as String,
                              // Refactored to context.textTheme extension getter
                              style: context.textTheme.labelSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          AppDimensions.gapS,
                          Text(
                            item['title'] as String,
                            // Refactored to context.textTheme extension getter
                            style: context.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          AppDimensions.gapXS,
                          Text(
                            item['desc'] as String,
                            // Refactored to context.textTheme extension getter
                            style: context.textTheme.bodyMedium?.copyWith(
                              color: Colors.white.withValues(alpha: 0.85),
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        // 2. Tokenized Spatial Clearance Gap
        AppDimensions.gapM,

        // 3. Externalized Layout Dot Indicators
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            _banners.length,
            (index) => AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingXS,
              ),
              height: AppDimensions.paddingS,
              width: _currentIndex == index
                  ? AppDimensions.paddingXL
                  : AppDimensions.paddingS,
              decoration: BoxDecoration(
                color: _currentIndex == index
                    // Refactored to context.colorScheme extension getter
                    ? context.colorScheme.primary
                    : context.colorScheme.primary.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(AppDimensions.radiusS),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
