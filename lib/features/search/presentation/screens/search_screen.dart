// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';
// import '../widgets/filter_bottom_sheet.dart';

// class SearchScreen extends StatefulWidget {
//   const SearchScreen({super.key});

//   @override
//   State<SearchScreen> createState() => _SearchScreenState();
// }

// class _SearchScreenState extends State<SearchScreen> {
//   final TextEditingController _searchController = TextEditingController();
//   String _activeCategoryFilter = 'All';
//   String _activeSortFilter = 'popular';

//   // Sample data pipeline list representing catalog offerings
//   final List<String> _recentSearches = [
//     'AC Deep Cleaning',
//     'House Painting Specialist',
//     'Electrical Wiring Diagnostic',
//   ];
//   @override
//   void dispose() {
//     _searchController.dispose();
//     super.dispose();
//   }

//   void _openFilterOptions() {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       builder: (context) => FilterBottomSheet(
//         initialCategory: _activeCategoryFilter,
//         initialSort: _activeSortFilter,
//         onApply: (category, sortBy) {
//           setState(() {
//             _activeCategoryFilter = category;
//             _activeSortFilter = sortBy;
//           });
//         },
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Scaffold(
//       backgroundColor: theme.colorScheme.surface,
//       body: SafeArea(
//         child: Center(
//           child: ConstrainedBox(
//             constraints: const BoxConstraints(
//               maxWidth: AppDimensions.maxDashboardWidth,
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Top Custom Modern Header Matrix Search Module Bar
//                 Padding(
//                   padding: const EdgeInsets.all(AppDimensions.paddingM),
//                   child: Row(
//                     children: [
//                       IconButton(
//                         icon: const Icon(
//                           Icons.arrow_back_ios_new_rounded,
//                           size: 18,
//                         ),
//                         onPressed: () => Navigator.pop(context),
//                       ),
//                       Expanded(
//                         child: TextField(
//                           controller: _searchController,
//                           autofocus: true,
//                           decoration: InputDecoration(
//                             hintText: 'Search for services...',
//                             prefixIcon: Icon(
//                               Icons.search_rounded,
//                               color: theme.colorScheme.primary,
//                             ),
//                             suffixIcon: IconButton(
//                               icon: Icon(
//                                 Icons.tune_rounded,
//                                 color: theme.colorScheme.primary,
//                               ),
//                               onPressed: _openFilterOptions,
//                             ),
//                             border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(
//                                 AppDimensions.radiusM,
//                               ),
//                             ),
//                             contentPadding: EdgeInsets.zero,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),

//                 // Active Parameters Status Info Label
//                 if (_activeCategoryFilter != 'All' ||
//                     _activeSortFilter != 'popular')
//                   Padding(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: AppDimensions.paddingM,
//                     ),
//                     child: Chip(
//                       label: Text(
//                         'Filter: $_activeCategoryFilter | Sort: $_activeSortFilter',
//                       ),
//                       onDeleted: () {
//                         setState(() {
//                           _activeCategoryFilter = 'All';
//                           _activeSortFilter = 'popular';
//                         });
//                       },
//                     ),
//                   ),

//                 // Core Scrollable Results/History Container Section
//                 Expanded(
//                   child: ListView(
//                     padding: const EdgeInsets.all(AppDimensions.paddingM),
//                     children: [
//                       Text(
//                         'Recent Searches',
//                         style: theme.textTheme.titleMedium?.copyWith(
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       AppDimensions.gapS,
//                       ..._recentSearches.map(
//                         (searchQuery) => ListTile(
//                           leading: Icon(
//                             Icons.history_rounded,
//                             color: theme.colorScheme.outline,
//                           ),
//                           title: Text(
//                             searchQuery,
//                             style: theme.textTheme.bodyMedium,
//                           ),
//                           trailing: const Icon(
//                             Icons.north_west_rounded,
//                             size: 16,
//                           ),
//                           contentPadding: EdgeInsets.zero,
//                           onTap: () {
//                             _searchController.text = searchQuery;
//                           },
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

import 'package:flutter/material.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/extensions/build_context_extensions.dart'; // Imported context layer shortcuts
import '../widgets/filter_bottom_sheet.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _activeCategoryFilter = 'All';
  String _activeSortFilter = 'popular';

  // Sample data pipeline list representing catalog offerings
  final List<String> _recentSearches = [
    'AC Deep Cleaning',
    'House Painting Specialist',
    'Electrical Wiring Diagnostic',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openFilterOptions() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => FilterBottomSheet(
        initialCategory: _activeCategoryFilter,
        initialSort: _activeSortFilter,
        onApply: (category, sortBy) {
          setState(() {
            _activeCategoryFilter = category;
            _activeSortFilter = sortBy;
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppDimensions.maxDashboardWidth,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Custom Modern Header Matrix Search Module Bar
                Padding(
                  padding: const EdgeInsets.all(AppDimensions.paddingM),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                          size: 18,
                        ),
                        onPressed: () => Navigator.pop(context),
                      ),
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          autofocus: true,
                          decoration: InputDecoration(
                            hintText: 'Search for services...',
                            prefixIcon: Icon(
                              Icons.search_rounded,
                              color: context.colorScheme.primary,
                            ),
                            suffixIcon: IconButton(
                              icon: Icon(
                                Icons.tune_rounded,
                                color: context.colorScheme.primary,
                              ),
                              onPressed: _openFilterOptions,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                AppDimensions.radiusM,
                              ),
                            ),
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Active Parameters Status Info Label
                if (_activeCategoryFilter != 'All' ||
                    _activeSortFilter != 'popular')
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppDimensions.paddingM,
                    ),
                    child: Chip(
                      label: Text(
                        'Filter: $_activeCategoryFilter | Sort: $_activeSortFilter',
                      ),
                      onDeleted: () {
                        setState(() {
                          _activeCategoryFilter = 'All';
                          _activeSortFilter = 'popular';
                        });
                      },
                    ),
                  ),

                // Core Scrollable Results/History Container Section
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(AppDimensions.paddingM),
                    children: [
                      Text(
                        'Recent Searches',
                        style: context.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      AppDimensions.gapS,
                      ..._recentSearches.map(
                        (searchQuery) => ListTile(
                          leading: Icon(
                            Icons.history_rounded,
                            color: context.colorScheme.outline,
                          ),
                          title: Text(
                            searchQuery,
                            style: context.textTheme.bodyMedium,
                          ),
                          trailing: const Icon(
                            Icons.north_west_rounded,
                            size: 16,
                          ),
                          contentPadding: EdgeInsets.zero,
                          onTap: () {
                            _searchController.text = searchQuery;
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
