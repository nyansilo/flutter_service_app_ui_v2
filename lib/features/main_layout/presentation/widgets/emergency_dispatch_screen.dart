// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';

// class EmergencyDispatchScreen extends StatefulWidget {
//   const EmergencyDispatchScreen({super.key});

//   @override
//   State<EmergencyDispatchScreen> createState() =>
//       _EmergencyDispatchScreenState();
// }

// class _EmergencyDispatchScreenState extends State<EmergencyDispatchScreen> {
//   String _selectedEmergency = 'Plumbing Burst / Leak';

//   final List<Map<String, dynamic>> _criticalCategories = [
//     {'label': 'Plumbing Burst / Leak', 'icon': Icons.water_drop_rounded},
//     {'label': 'Electrical Spark / Blackout', 'icon': Icons.bolt_rounded},
//     {'label': 'AC Complete Failure', 'icon': Icons.ac_unit_rounded},
//     {'label': 'Structural Lockout', 'icon': Icons.vpn_key_rounded},
//   ];

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Scaffold(
//       backgroundColor: theme.colorScheme.surface,
//       appBar: AppBar(
//         title: const Text(
//           'Emergency Broadcast',
//           style: TextStyle(fontWeight: FontWeight.bold),
//         ),
//         backgroundColor: theme.colorScheme.surface,
//       ),
//       body: SafeArea(
//         child: Center(
//           child: ConstrainedBox(
//             constraints: const BoxConstraints(
//               maxWidth: AppDimensions.maxDashboardWidth,
//             ),
//             child: Padding(
//               padding: const EdgeInsets.all(AppDimensions.paddingM),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                 children: [
//                   Text(
//                     'Select Emergency Incident Type',
//                     style: theme.textTheme.titleMedium?.copyWith(
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     'This activates prioritised rapid-response paging protocols.',
//                     style: theme.textTheme.bodySmall?.copyWith(
//                       color: theme.colorScheme.error,
//                     ),
//                   ),
//                   AppDimensions.gapM,

//                   // List targeting rapid options selection
//                   ..._criticalCategories.map((cat) {
//                     final isSelected = _selectedEmergency == cat['label'];
//                     return Padding(
//                       padding: const EdgeInsets.only(bottom: 8.0),
//                       child: ListTile(
//                         shape: RoundedRectangleBorder(
//                           side: BorderSide(
//                             color: isSelected
//                                 ? theme.colorScheme.error
//                                 : theme.colorScheme.outlineVariant,
//                             width: isSelected ? 2 : 1,
//                           ),
//                           borderRadius: BorderRadius.circular(
//                             AppDimensions.radiusM,
//                           ),
//                         ),
//                         tileColor: isSelected
//                             ? theme.colorScheme.errorContainer.withValues(
//                                 alpha: 0.1,
//                               )
//                             : null,
//                         leading: Icon(
//                           cat['icon'] as IconData,
//                           color: isSelected
//                               ? theme.colorScheme.error
//                               : theme.colorScheme.outline,
//                         ),
//                         title: Text(
//                           cat['label'] as String,
//                           style: const TextStyle(fontWeight: FontWeight.bold),
//                         ),
//                         trailing: isSelected
//                             ? Icon(
//                                 Icons.check_circle_rounded,
//                                 color: theme.colorScheme.error,
//                               )
//                             : null,
//                         onTap: () => setState(
//                           () => _selectedEmergency = cat['label'] as String,
//                         ),
//                       ),
//                     );
//                   }),

//                   AppDimensions.gapM,
//                   // Location Status Card Node
//                   // Location Status Card Node
//                   Card(
//                     color: theme.colorScheme.surfaceContainerLow,
//                     elevation:
//                         0, // Fixes the error and gives it that clean, flat M3 design appearance
//                     child: Padding(
//                       padding: const EdgeInsets.all(AppDimensions.paddingM),
//                       child: Row(
//                         children: [
//                           Icon(
//                             Icons.my_location_rounded,
//                             color: theme.colorScheme.primary,
//                           ),
//                           AppDimensions.gapM,
//                           const Expanded(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   'Live Location Verified',
//                                   style: TextStyle(fontWeight: FontWeight.bold),
//                                 ),
//                                 Text(
//                                   'Transmitting active coordinates to active emergency providers nearby',
//                                   style: TextStyle(fontSize: 12),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                   const Spacer(),

//                   FilledButton.icon(
//                     onPressed: () {
//                       Navigator.pop(context);
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         SnackBar(
//                           backgroundColor: theme.colorScheme.error,
//                           content: Text(
//                             'SOS Paging initialized. Nearby verified pros are responding...',
//                           ),
//                         ),
//                       );
//                     },
//                     icon: const Icon(Icons.gpp_bad_rounded),
//                     label: const Text(
//                       'Dispatch Nearest First-Responder Pro',
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 16,
//                       ),
//                     ),
//                     style: FilledButton.styleFrom(
//                       backgroundColor: theme.colorScheme.error,
//                       foregroundColor: theme.colorScheme.onError,
//                       padding: const EdgeInsets.symmetric(
//                         vertical: AppDimensions.paddingM,
//                       ),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(
//                           AppDimensions.radiusM,
//                         ),
//                       ),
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

class EmergencyDispatchScreen extends StatefulWidget {
  const EmergencyDispatchScreen({super.key});

  @override
  State<EmergencyDispatchScreen> createState() =>
      _EmergencyDispatchScreenState();
}

class _EmergencyDispatchScreenState extends State<EmergencyDispatchScreen> {
  String _selectedEmergency = 'Plumbing Burst / Leak';

  final List<Map<String, dynamic>> _criticalCategories = [
    {'label': 'Plumbing Burst / Leak', 'icon': Icons.water_drop_rounded},
    {'label': 'Electrical Spark / Blackout', 'icon': Icons.bolt_rounded},
    {'label': 'AC Complete Failure', 'icon': Icons.ac_unit_rounded},
    {'label': 'Structural Lockout', 'icon': Icons.vpn_key_rounded},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      appBar: AppBar(
        title: const Text(
          'Emergency Broadcast',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: context.colorScheme.surface,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppDimensions.maxDashboardWidth,
            ),
            child: Padding(
              padding: const EdgeInsets.all(AppDimensions.paddingM),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Select Emergency Incident Type',
                    style: context.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'This activates prioritised rapid-response paging protocols.',
                    style: context.textTheme.bodySmall?.copyWith(
                      color: context.colorScheme.error,
                    ),
                  ),
                  AppDimensions.gapM,

                  // List targeting rapid options selection
                  ..._criticalCategories.map((cat) {
                    final isSelected = _selectedEmergency == cat['label'];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: ListTile(
                        shape: RoundedRectangleBorder(
                          side: BorderSide(
                            color: isSelected
                                ? context.colorScheme.error
                                : context.colorScheme.outlineVariant,
                            width: isSelected ? 2 : 1,
                          ),
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radiusM,
                          ),
                        ),
                        tileColor: isSelected
                            ? context.colorScheme.errorContainer.withValues(
                                alpha: 0.1,
                              )
                            : null,
                        leading: Icon(
                          cat['icon'] as IconData,
                          color: isSelected
                              ? context.colorScheme.error
                              : context.colorScheme.outline,
                        ),
                        title: Text(
                          cat['label'] as String,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        trailing: isSelected
                            ? Icon(
                                Icons.check_circle_rounded,
                                color: context.colorScheme.error,
                              )
                            : null,
                        onTap: () => setState(
                          () => _selectedEmergency = cat['label'] as String,
                        ),
                      ),
                    );
                  }),

                  AppDimensions.gapM,
                  // Location Status Card Node
                  Card(
                    color: context.colorScheme.surfaceContainerLow,
                    elevation: 0,
                    child: Padding(
                      padding: const EdgeInsets.all(AppDimensions.paddingM),
                      child: Row(
                        children: [
                          Icon(
                            Icons.my_location_rounded,
                            color: context.colorScheme.primary,
                          ),
                          AppDimensions.gapM,
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Live Location Verified',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  'Transmitting active coordinates to active emergency providers nearby',
                                  style: TextStyle(fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Spacer(),

                  FilledButton.icon(
                    onPressed: () {
                      context.unfocusKeyboard();
                      Navigator.pop(context);

                      // Using the custom warning alert type for an SOS Dispatch process
                      context.showSnackBar(
                        'SOS Paging initialized. Nearby verified pros are responding...',
                        type: SnackBarType.warning,
                      );
                    },
                    icon: const Icon(Icons.gpp_bad_rounded),
                    label: const Text(
                      'Dispatch Nearest First-Responder Pro',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    style: FilledButton.styleFrom(
                      backgroundColor: context.colorScheme.error,
                      foregroundColor: context.colorScheme.onError,
                      padding: const EdgeInsets.symmetric(
                        vertical: AppDimensions.paddingM,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusM,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
