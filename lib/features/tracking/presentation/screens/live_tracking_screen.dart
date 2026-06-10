// import 'package:flutter/material.dart';
// import '../widgets/provider_status_sheet.dart';
// import '../widgets/tracking_map_view.dart';

// class LiveTrackingScreen extends StatelessWidget {
//   const LiveTrackingScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Scaffold(
//       extendBodyBehindAppBar:
//           true, // Allows the map canvas to breathe fully behind the header
//       appBar: AppBar(
//         title: const Text('Track Provider'),
//         centerTitle: true,
//         backgroundColor: theme.colorScheme.surface.withValues(alpha: 0.85),
//         elevation: 0,
//         scrolledUnderElevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
//           onPressed: () => Navigator.pop(context),
//         ),
//       ),
//       body: const Stack(
//         children: [
//           // Background Layer: High Fidelity Map Viewer Surface
//           Positioned.fill(child: TrackingMapView()),

//           // Foreground Layout: Bottom Sticky Metadata Content Layer
//           Positioned(
//             left: 0,
//             right: 0,
//             bottom: 0,
//             child: ProviderStatusSheet(
//               providerName: 'Alex Magesa',
//               providerRole: 'Premium Cleaning Specialist',
//               providerImageUrl:
//                   'https://images.unsplash.com/photo-1560250097-0b93528c311a?w=150&auto=format&fit=crop&q=80',
//               etaMinutes: '12',
//               distanceKm: '2.4 km',
//               currentStatusLabel: 'En Route',
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/extensions/build_context_extensions.dart';
import '../widgets/provider_status_sheet.dart';
import '../widgets/tracking_map_view.dart';

class LiveTrackingScreen extends StatelessWidget {
  const LiveTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar:
          true, // Allows the map canvas to breathe fully behind the header
      appBar: AppBar(
        title: const Text('Track Provider'),
        centerTitle: true,
        backgroundColor: context.colorScheme.surface.withValues(alpha: 0.85),
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            size: AppDimensions.iconM,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: const Stack(
        children: [
          // Background Layer: High Fidelity Map Viewer Surface
          Positioned.fill(child: TrackingMapView()),

          // Foreground Layout: Bottom Sticky Metadata Content Layer
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: ProviderStatusSheet(
              providerName: 'Alex Magesa',
              providerRole: 'Premium Cleaning Specialist',
              providerImageUrl:
                  'https://images.unsplash.com/photo-1560250097-0b93528c311a?w=150&auto=format&fit=crop&q=80',
              etaMinutes: '12',
              distanceKm: '2.4 km',
              currentStatusLabel: 'En Route',
            ),
          ),
        ],
      ),
    );
  }
}
