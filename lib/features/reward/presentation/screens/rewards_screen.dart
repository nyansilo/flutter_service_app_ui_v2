// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';
// import '../widgets/reward_history_tile.dart';

// class RewardsScreen extends StatelessWidget {
//   const RewardsScreen({super.key});

//   // Mock ledger data stream
//   final List<Map<String, dynamic>> _pointsLedger = const [
//     {
//       'title': 'Completed AC Cleaning Booking',
//       'date': '02 Jun 2026',
//       'points': 50,
//     },
//     {'title': 'App Review Star Bonus', 'date': '29 May 2026', 'points': 20},
//     {
//       'title': 'Redeemed TSh 10,000 Service Voucher',
//       'date': '15 May 2026',
//       'points': -200,
//     },
//     {
//       'title': 'First Onboarding Registration Bonus',
//       'date': '01 May 2026',
//       'points': 100,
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
//           'Loyalty Rewards',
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
//                 // SECTION 1: MEMBERSHIP DISPLAY HEADER MATRIX TIER CARD
//                 Padding(
//                   padding: const EdgeInsets.all(AppDimensions.paddingM),
//                   child: Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.all(AppDimensions.paddingL),
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         colors: [Colors.amber[700]!, Colors.orange[800]!],
//                         begin: Alignment.topLeft,
//                         end: Alignment.bottomRight,
//                       ),
//                       borderRadius: BorderRadius.circular(
//                         AppDimensions.radiusXL,
//                       ),
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text(
//                               'GOLD MEMBER STATUS',
//                               style: theme.textTheme.labelMedium?.copyWith(
//                                 color: Colors.white.withValues(alpha: 0.9),
//                                 fontWeight: FontWeight.bold,
//                                 letterSpacing: 1.2,
//                               ),
//                             ),
//                             const Icon(
//                               Icons.stars_rounded,
//                               color: Colors.white,
//                               size: 24,
//                             ),
//                           ],
//                         ),
//                         AppDimensions.gapM,
//                         Text(
//                           '320 pts',
//                           style: theme.textTheme.headlineLarge?.copyWith(
//                             color: Colors.white,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         AppDimensions.gapS,
//                         Text(
//                           'Earn 180 more points to unlock Platinum Tier perks',
//                           style: theme.textTheme.bodySmall?.copyWith(
//                             color: Colors.white.withValues(alpha: 0.85),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),

//                 // SECTION 2: CHRONOLOGICAL ACTIVITY HEADER
//                 Padding(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: AppDimensions.paddingM,
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         'Points History',
//                         style: theme.textTheme.titleMedium?.copyWith(
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       Text(
//                         'Points expire May 2027',
//                         style: theme.textTheme.labelSmall?.copyWith(
//                           color: theme.colorScheme.outline,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 AppDimensions.gapS,

//                 // SECTION 3: CORE DATA LOG LOOP PIPELINE
//                 Expanded(
//                   child: ListView.separated(
//                     padding: const EdgeInsets.all(AppDimensions.paddingM),
//                     itemCount: _pointsLedger.length,
//                     separatorBuilder: (context, index) => AppDimensions.gapM,
//                     itemBuilder: (context, index) {
//                       final log = _pointsLedger[index];
//                       return RewardHistoryTile(
//                         activityTitle: log['title'],
//                         dateString: log['date'],
//                         pointsDelta: log['points'],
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

import 'package:flutter/material.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/extensions/build_context_extensions.dart'; // Imported context layer shortcuts
import '../widgets/reward_history_tile.dart';

class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});

  // Mock ledger data stream
  final List<Map<String, dynamic>> _pointsLedger = const [
    {
      'title': 'Completed AC Cleaning Booking',
      'date': '02 Jun 2026',
      'points': 50,
    },
    {'title': 'App Review Star Bonus', 'date': '29 May 2026', 'points': 20},
    {
      'title': 'Redeemed TSh 10,000 Service Voucher',
      'date': '15 May 2026',
      'points': -200,
    },
    {
      'title': 'First Onboarding Registration Bonus',
      'date': '01 May 2026',
      'points': 100,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: context.colorScheme.surface,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Loyalty Rewards',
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
            child: Column(
              children: [
                // SECTION 1: MEMBERSHIP DISPLAY HEADER MATRIX TIER CARD
                Padding(
                  padding: const EdgeInsets.all(AppDimensions.paddingM),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(AppDimensions.paddingL),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.amber[700]!, Colors.orange[800]!],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusXL,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'GOLD MEMBER STATUS',
                              style: context.textTheme.labelMedium?.copyWith(
                                color: Colors.white.withValues(alpha: 0.9),
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.2,
                              ),
                            ),
                            const Icon(
                              Icons.stars_rounded,
                              color: Colors.white,
                              size: 24,
                            ),
                          ],
                        ),
                        AppDimensions.gapM,
                        Text(
                          '320 pts',
                          style: context.textTheme.headlineLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        AppDimensions.gapS,
                        Text(
                          'Earn 180 more points to unlock Platinum Tier perks',
                          style: context.textTheme.bodySmall?.copyWith(
                            color: Colors.white.withValues(alpha: 0.85),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // SECTION 2: CHRONOLOGICAL ACTIVITY HEADER
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.paddingM,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Points History',
                        style: context.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Points expire May 2027',
                        style: context.textTheme.labelSmall?.copyWith(
                          color: context.colorScheme.outline,
                        ),
                      ),
                    ],
                  ),
                ),
                AppDimensions.gapS,

                // SECTION 3: CORE DATA LOG LOOP PIPELINE
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(AppDimensions.paddingM),
                    itemCount: _pointsLedger.length,
                    separatorBuilder: (_, _) => AppDimensions.gapM,
                    itemBuilder: (context, index) {
                      final log = _pointsLedger[index];
                      return RewardHistoryTile(
                        activityTitle: log['title'],
                        dateString: log['date'],
                        pointsDelta: log['points'],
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
