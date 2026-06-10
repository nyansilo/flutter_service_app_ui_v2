// import 'package:flutter/material.dart';
// import '../../../core/constants/app_dimensions.dart';
// import '../../catalog/service_catalog_dashboard_screen.dart';

// class QuickRequestBottomSheet extends StatelessWidget {
//   const QuickRequestBottomSheet({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Container(
//       decoration: BoxDecoration(
//         color: theme.colorScheme.surface,
//         borderRadius: const BorderRadius.vertical(
//           top: Radius.circular(AppDimensions.radiusXL),
//         ),
//       ),
//       padding: const EdgeInsets.all(AppDimensions.paddingM),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         crossAxisAlignment: CrossAxisAlignment.stretch,
//         children: [
//           // Drag handle indicator bar
//           Center(
//             child: Container(
//               width: 40,
//               height: 4,
//               decoration: BoxDecoration(
//                 color: theme.colorScheme.outlineVariant,
//                 borderRadius: BorderRadius.circular(AppDimensions.radiusXS),
//               ),
//             ),
//           ),
//           AppDimensions.gapM,

//           Text(
//             'What do you need help with?',
//             style: theme.textTheme.titleMedium?.copyWith(
//               fontWeight: FontWeight.bold,
//             ),
//             textAlign: TextAlign.center,
//           ),
//           AppDimensions.gapM,

//           // 1. ROUTE TO STANDARD SERVICE CATALOG
//           _buildHubOption(
//             context: context,
//             icon: Icons.search_rounded,
//             title: 'Browse Service Catalog',
//             subtitle:
//                 'Book verified pros for cleaning, plumbing, repairs, and more.',
//             iconColor: theme.colorScheme.primary,
//             bgColor: theme.colorScheme.primaryContainer.withValues(alpha: 0.2),
//             onTap: () {
//               Navigator.pop(context); // Clear sheet out of stack safely
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => const ServiceCatalogDashboardScreen(
//                     initialCategory: 'All Services',
//                   ),
//                 ),
//               );
//             },
//           ),
//           AppDimensions.gapS,

//           // 2. ROUTE TO EMERGENCY DISPATCH PIPELINE
//           _buildHubOption(
//             context: context,
//             icon: Icons.offline_bolt_rounded,
//             title: 'Emergency Pro Dispatch',
//             subtitle:
//                 'Urgent leak, spark, or AC failure? Match with a pro within 15 mins.',
//             iconColor: theme.colorScheme.error,
//             bgColor: theme.colorScheme.errorContainer.withValues(alpha: 0.2),
//             onTap: () {
//               Navigator.pop(context);
//               // Handle emergency flow routing here
//             },
//           ),
//           AppDimensions.gapS,

//           // 3. ROUTE TO CUSTOM BID REQUEST FORM
//           _buildHubOption(
//             context: context,
//             icon: Icons.assignment_outlined,
//             title: 'Post a Custom Job Request',
//             subtitle:
//                 'Describe your custom project requirements and get custom quotes.',
//             iconColor: theme.colorScheme.secondary,
//             bgColor: theme.colorScheme.secondaryContainer.withValues(
//               alpha: 0.2,
//             ),
//             onTap: () {
//               Navigator.pop(context);
//               // Handle custom task submission workflow form routing here
//             },
//           ),

//           // Safety padding accounting for mobile navigation pill overlays
//           SizedBox(
//             height:
//                 MediaQuery.of(context).padding.bottom + AppDimensions.paddingS,
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildHubOption({
//     required BuildContext context,
//     required IconData icon,
//     required String title,
//     required String subtitle,
//     required Color iconColor,
//     required Color bgColor,
//     required VoidCallback onTap,
//   }) {
//     final theme = Theme.of(context);

//     return InkWell(
//       onTap: onTap,
//       borderRadius: BorderRadius.circular(AppDimensions.radiusL),
//       child: Container(
//         padding: const EdgeInsets.all(AppDimensions.paddingM),
//         decoration: BoxDecoration(
//           border: Border.all(
//             color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
//           ),
//           borderRadius: BorderRadius.circular(AppDimensions.radiusL),
//         ),
//         child: Row(
//           children: [
//             Container(
//               padding: const EdgeInsets.all(AppDimensions.paddingS),
//               decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
//               child: Icon(icon, color: iconColor, size: AppDimensions.iconM),
//             ),
//             AppDimensions.gapM,
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     title,
//                     style: theme.textTheme.bodyLarge?.copyWith(
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   const SizedBox(height: 2),
//                   Text(
//                     subtitle,
//                     style: theme.textTheme.bodySmall?.copyWith(
//                       color: theme.colorScheme.onSurfaceVariant,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Icon(
//               Icons.arrow_forward_ios_rounded,
//               size: 14,
//               color: theme.colorScheme.outline,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';
// import '../../../service_catalog/presentation/screens/service_catalog_screen.dart';
// import 'emergency_dispatch_screen.dart'; // Target 1
// import 'global_custom_job_form_screen.dart'; // Target 2

// class QuickRequestBottomSheet extends StatelessWidget {
//   const QuickRequestBottomSheet({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Container(
//       decoration: BoxDecoration(
//         color: theme.colorScheme.surface,
//         borderRadius: const BorderRadius.vertical(
//           top: Radius.circular(AppDimensions.radiusXL),
//         ),
//       ),
//       padding: const EdgeInsets.all(AppDimensions.paddingM),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         crossAxisAlignment: CrossAxisAlignment.stretch,
//         children: [
//           Center(
//             child: Container(
//               width: 40,
//               height: 4,
//               decoration: BoxDecoration(
//                 color: theme.colorScheme.outlineVariant,
//                 borderRadius: BorderRadius.circular(AppDimensions.radiusXS),
//               ),
//             ),
//           ),
//           AppDimensions.gapM,

//           Text(
//             'What do you need help with?',
//             style: theme.textTheme.titleMedium?.copyWith(
//               fontWeight: FontWeight.bold,
//             ),
//             textAlign: TextAlign.center,
//           ),
//           AppDimensions.gapM,

//           // 1. ROUTE TO STANDARD SERVICE CATALOG (Track A)
//           _buildHubOption(
//             context: context,
//             icon: Icons.search_rounded,
//             title: 'Browse Service Catalog',
//             subtitle:
//                 'Book verified pros for cleaning, barbering, standard repairs, and more.',
//             iconColor: theme.colorScheme.primary,
//             bgColor: theme.colorScheme.primaryContainer.withValues(alpha: 0.2),
//             onTap: () {
//               Navigator.pop(context);
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => const ServiceCatalogDashboardScreen(
//                     initialCategory: 'All Services',
//                   ),
//                 ),
//               );
//             },
//           ),
//           AppDimensions.gapS,

//           // 2. ROUTE TO EMERGENCY DISPATCH PIPELINE (Track Urgent)
//           _buildHubOption(
//             context: context,
//             icon: Icons.offline_bolt_rounded,
//             title: 'Emergency Pro Dispatch',
//             subtitle:
//                 'Urgent leak, electrical spark, or AC failure? Match with a pro within 15 mins.',
//             iconColor: theme.colorScheme.error,
//             bgColor: theme.colorScheme.errorContainer.withValues(alpha: 0.2),
//             onTap: () {
//               Navigator.pop(context); // Close sheet out of stack securely
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => const EmergencyDispatchScreen(),
//                 ),
//               );
//             },
//           ),
//           AppDimensions.gapS,

//           // 3. ROUTE TO GLOBAL CUSTOM BID REQUEST FORM (Track B - General Marketplace)
//           _buildHubOption(
//             context: context,
//             icon: Icons.assignment_outlined,
//             title: 'Post a Custom Job Request',
//             subtitle:
//                 'Describe a custom structural project and collect incoming bidding estimates.',
//             iconColor: theme.colorScheme.secondary,
//             bgColor: theme.colorScheme.secondaryContainer.withValues(
//               alpha: 0.2,
//             ),
//             onTap: () {
//               Navigator.pop(context); // Close sheet out of stack safely
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => const GlobalCustomJobFormScreen(),
//                 ),
//               );
//             },
//           ),

//           SizedBox(
//             height:
//                 MediaQuery.of(context).padding.bottom + AppDimensions.paddingS,
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildHubOption({
//     required BuildContext context,
//     required IconData icon,
//     required String title,
//     required String subtitle,
//     required Color iconColor,
//     required Color bgColor,
//     required VoidCallback onTap,
//   }) {
//     final theme = Theme.of(context);

//     return InkWell(
//       onTap: onTap,
//       borderRadius: BorderRadius.circular(AppDimensions.radiusL),
//       child: Container(
//         padding: const EdgeInsets.all(AppDimensions.paddingM),
//         decoration: BoxDecoration(
//           border: Border.all(
//             color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
//           ),
//           borderRadius: BorderRadius.circular(AppDimensions.radiusL),
//         ),
//         child: Row(
//           children: [
//             Container(
//               padding: const EdgeInsets.all(AppDimensions.paddingS),
//               decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
//               child: Icon(icon, color: iconColor, size: AppDimensions.iconM),
//             ),
//             AppDimensions.gapM,
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     title,
//                     style: theme.textTheme.bodyLarge?.copyWith(
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   const SizedBox(height: 2),
//                   Text(
//                     subtitle,
//                     style: theme.textTheme.bodySmall?.copyWith(
//                       color: theme.colorScheme.onSurfaceVariant,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Icon(
//               Icons.arrow_forward_ios_rounded,
//               size: 14,
//               color: theme.colorScheme.outline,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/extensions/build_context_extensions.dart'; // 💡 Ensure extension import
import '../../../service_catalog/presentation/screens/service_catalog_screen.dart';
import 'emergency_dispatch_screen.dart';
import 'global_custom_job_form_screen.dart';
import 'quick_request_option.dart';

class QuickRequestBottomSheet extends StatelessWidget {
  const QuickRequestBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.colorScheme.surface, // 💡 Refactored to extension
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppDimensions.radiusXL),
        ),
      ),
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: AppDimensions.size40,
              height: AppDimensions.size4,
              decoration: BoxDecoration(
                color: context.colorScheme.outlineVariant, // 💡 Refactored
                borderRadius: BorderRadius.circular(AppDimensions.radiusXS),
              ),
            ),
          ),
          AppDimensions.gapM,

          Text(
            'What do you need help with?',
            style: context.textTheme.titleMedium?.copyWith(
              // 💡 Refactored
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          AppDimensions.gapM,

          QuickRequestOption(
            icon: Icons.search_rounded,
            title: 'Browse Service Catalog',
            subtitle:
                'Book verified pros for cleaning, barbering, standard repairs, and more.',
            iconColor: context.colorScheme.primary, // 💡 Refactored
            bgColor: context.colorScheme.primaryContainer.withValues(
              alpha: 0.2,
            ), // 💡 Refactored
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ServiceCatalogDashboardScreen(
                    initialCategory: 'All Services',
                  ),
                ),
              );
            },
          ),
          AppDimensions.gapS,

          QuickRequestOption(
            icon: Icons.offline_bolt_rounded,
            title: 'Emergency Pro Dispatch',
            subtitle:
                'Urgent leak, electrical spark, or AC failure? Match with a pro within 15 mins.',
            iconColor: context.colorScheme.error, // 💡 Refactored
            bgColor: context.colorScheme.errorContainer.withValues(
              alpha: 0.2,
            ), // 💡 Refactored
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const EmergencyDispatchScreen(),
                ),
              );
            },
          ),
          AppDimensions.gapS,

          QuickRequestOption(
            icon: Icons.assignment_outlined,
            title: 'Post a Custom Job Request',
            subtitle:
                'Describe a custom structural project and collect incoming bidding estimates.',
            iconColor: context.colorScheme.secondary, // 💡 Refactored
            bgColor: context.colorScheme.secondaryContainer.withValues(
              alpha: 0.2,
            ), // 💡 Refactored
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const GlobalCustomJobFormScreen(),
                ),
              );
            },
          ),
          SizedBox(
            height:
                MediaQuery.of(context).padding.bottom + AppDimensions.paddingS,
          ),
        ],
      ),
    );
  }
}
