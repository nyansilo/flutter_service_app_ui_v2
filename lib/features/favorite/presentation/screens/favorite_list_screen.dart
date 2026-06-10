// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';
// import '../widgets/favorite_provider_card.dart';

// class FavoriteListScreen extends StatefulWidget {
//   const FavoriteListScreen({super.key});

//   @override
//   State<FavoriteListScreen> createState() => _FavoriteListScreenState();
// }

// class _FavoriteListScreenState extends State<FavoriteListScreen> {
//   final List<Map<String, dynamic>> _savedProviders = [
//     {
//       'name': 'Studio A Partner Network',
//       'specialty': 'Audio Engineering & Acoustics',
//       'rating': '4.9',
//       'isAvailable': true,
//       'image':
//           'https://images.unsplash.com/photo-1598488035139-bdbb2231ce04?q=80&w=200',
//     },
//     {
//       'name': 'Alex M. Kazimoto',
//       'specialty': 'Certified HVAC Specialist',
//       'rating': '4.8',
//       'isAvailable': false,
//       'image':
//           'https://images.unsplash.com/photo-1621905251189-08b45d6a269e?q=80&w=200',
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Scaffold(
//       backgroundColor: theme.colorScheme.surface,
//       appBar: AppBar(
//         backgroundColor: theme.colorScheme.surface,
//         elevation: 0,
//         scrolledUnderElevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: Text(
//           'Bookmarked Providers',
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
//             child: _savedProviders.isEmpty
//                 ? Center(
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Icon(
//                           Icons.bookmark_border_rounded,
//                           size: 48,
//                           color: theme.colorScheme.outline,
//                         ),
//                         AppDimensions.gapM,
//                         Text(
//                           'No Bookmarks Yet',
//                           style: theme.textTheme.titleSmall,
//                         ),
//                       ],
//                     ),
//                   )
//                 : ListView.separated(
//                     padding: const EdgeInsets.all(AppDimensions.paddingM),
//                     itemCount: _savedProviders.length,
//                     separatorBuilder: (context, index) => AppDimensions.gapM,
//                     itemBuilder: (context, index) {
//                       final prov = _savedProviders[index];
//                       return FavoriteProviderCard(
//                         providerName: prov['name'],
//                         mainSpecialty: prov['specialty'],
//                         rating: prov['rating'],
//                         imageUrl: prov['image'],
//                         isAvailable: prov['isAvailable'],
//                         onBookNow: () {},
//                         onRemoveBookmark: () {
//                           setState(() {
//                             _savedProviders.removeAt(index);
//                           });
//                         },
//                       );
//                     },
//                   ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'dart:async'; // Required for Timer management
import 'package:flutter/material.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/extensions/build_context_extensions.dart';
import '../widgets/favorite_provider_card.dart';
import '../widgets/shimmers/favorite_list_loading_view.dart';
// Import your newly created layout loading wrapper

class FavoriteListScreen extends StatefulWidget {
  const FavoriteListScreen({super.key});

  @override
  State<FavoriteListScreen> createState() => _FavoriteListScreenState();
}

class _FavoriteListScreenState extends State<FavoriteListScreen> {
  bool _isLoading = true;
  Timer? _fetchSimulationTimer;

  final List<Map<String, dynamic>> _savedProviders = [
    {
      'name': 'Studio A Partner Network',
      'specialty': 'Audio Engineering & Acoustics',
      'rating': '4.9',
      'isAvailable': true,
      'image':
          'https://images.unsplash.com/photo-1598488035139-bdbb2231ce04?q=80&w=200',
    },
    {
      'name': 'Alex M. Kazimoto',
      'specialty': 'Certified HVAC Specialist',
      'rating': '4.8',
      'isAvailable': false,
      'image':
          'https://images.unsplash.com/photo-1621905251189-08b45d6a269e?q=80&w=200',
    },
  ];

  @override
  void initState() {
    super.initState();
    // Simulate a 2.0-second network database runtime fetch
    _fetchSimulationTimer = Timer(const Duration(milliseconds: 3000), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    });
  }

  @override
  void dispose() {
    // Prevent background memory leaks by aggressively tearing down standard async threads
    _fetchSimulationTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: context.colorScheme.surface,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: context.colorScheme.onSurface,
            size: AppDimensions.iconS,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Bookmarked Providers',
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
            child: _isLoading
                ? const FavoriteListLoadingView() // 1. Render the shimmering layout skeleton view
                : _savedProviders.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.bookmark_border_rounded,
                          size: 48,
                          color: context.colorScheme.outline,
                        ),
                        AppDimensions.gapM,
                        Text(
                          'No Bookmarks Yet',
                          style: context.textTheme.titleSmall,
                        ),
                      ],
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(AppDimensions.paddingM),
                    itemCount: _savedProviders.length,
                    separatorBuilder: (context, index) => AppDimensions.gapM,
                    itemBuilder: (context, index) {
                      final prov = _savedProviders[index];
                      return FavoriteProviderCard(
                        providerName: prov['name'],
                        mainSpecialty: prov['specialty'],
                        rating: prov['rating'],
                        imageUrl: prov['image'],
                        isAvailable: prov['isAvailable'],
                        onBookNow: () {},
                        onRemoveBookmark: () {
                          setState(() {
                            _savedProviders.removeAt(index);
                          });
                        },
                      );
                    },
                  ),
          ),
        ),
      ),
    );
  }
}
