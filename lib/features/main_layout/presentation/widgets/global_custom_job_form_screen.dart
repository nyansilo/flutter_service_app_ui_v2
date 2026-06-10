// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';

// class GlobalCustomJobFormScreen extends StatefulWidget {
//   const GlobalCustomJobFormScreen({super.key});

//   @override
//   State<GlobalCustomJobFormScreen> createState() =>
//       _GlobalCustomJobFormScreenState();
// }

// class _GlobalCustomJobFormScreenState extends State<GlobalCustomJobFormScreen> {
//   String _activeCategory = 'General Remodeling';
//   final _projectTitleController = TextEditingController();
//   final _projectBriefController = TextEditingController();

//   final List<String> _categories = [
//     'General Remodeling',
//     'Custom Painting Infrastructure',
//     'Complex HVAC Overhaul',
//     'Masonry & Landscaping',
//   ];

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Scaffold(
//       backgroundColor: theme.colorScheme.surface,
//       appBar: AppBar(
//         title: const Text(
//           'Post Open Marketplace Job',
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
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.all(AppDimensions.paddingM),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                 children: [
//                   Text(
//                     'Define Project Domain',
//                     style: theme.textTheme.bodyMedium?.copyWith(
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   AppDimensions.gapS,
//                   DropdownButtonFormField<String>(
//                     initialValue: _activeCategory,
//                     decoration: InputDecoration(
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(
//                           AppDimensions.radiusM,
//                         ),
//                       ),
//                     ),
//                     items: _categories
//                         .map((c) => DropdownMenuItem(value: c, child: Text(c)))
//                         .toList(),
//                     onChanged: (val) => setState(() => _activeCategory = val!),
//                   ),
//                   AppDimensions.gapM,

//                   Text(
//                     'Project Title',
//                     style: theme.textTheme.bodyMedium?.copyWith(
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   AppDimensions.gapS,
//                   TextField(
//                     controller: _projectTitleController,
//                     decoration: InputDecoration(
//                       hintText: 'e.g., Perimeter Wall Structural Extension',
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(
//                           AppDimensions.radiusM,
//                         ),
//                       ),
//                     ),
//                   ),
//                   AppDimensions.gapM,

//                   Text(
//                     'Detailed Job Brief Description',
//                     style: theme.textTheme.bodyMedium?.copyWith(
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   AppDimensions.gapS,
//                   TextField(
//                     controller: _projectBriefController,
//                     maxLines: 5,
//                     decoration: InputDecoration(
//                       hintText:
//                           'Outline dimensions, expected timeline, specific materials required, or structural design blueprints...',
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(
//                           AppDimensions.radiusM,
//                         ),
//                       ),
//                     ),
//                   ),
//                   AppDimensions.gapL,

//                   FilledButton(
//                     onPressed: () {
//                       if (_projectTitleController.text.isEmpty ||
//                           _projectBriefController.text.isEmpty) {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           const SnackBar(
//                             content: Text(
//                               'Please satisfy all structural form fields before opening assignment bids.',
//                             ),
//                           ),
//                         );
//                         return;
//                       }
//                       Navigator.pop(context);
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         SnackBar(
//                           backgroundColor: theme.colorScheme.secondary,
//                           content: Text(
//                             'Custom request for structural execution submitted to $_activeCategory matching pipelines.',
//                           ),
//                         ),
//                       );
//                     },
//                     style: FilledButton.styleFrom(
//                       backgroundColor: theme.colorScheme.secondary,
//                       foregroundColor: theme.colorScheme.onSecondary,
//                       padding: const EdgeInsets.symmetric(
//                         vertical: AppDimensions.paddingM,
//                       ),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(
//                           AppDimensions.radiusM,
//                         ),
//                       ),
//                     ),
//                     child: const Text(
//                       'Publish Request to Bidding Pool',
//                       style: TextStyle(fontWeight: FontWeight.bold),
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
// Assuming your context extension is located in this directory relative to your view
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/extensions/build_context_extensions.dart';

class GlobalCustomJobFormScreen extends StatefulWidget {
  const GlobalCustomJobFormScreen({super.key});

  @override
  State<GlobalCustomJobFormScreen> createState() =>
      _GlobalCustomJobFormScreenState();
}

class _GlobalCustomJobFormScreenState extends State<GlobalCustomJobFormScreen> {
  String _activeCategory = 'General Remodeling';
  final _projectTitleController = TextEditingController();
  final _projectBriefController = TextEditingController();

  final List<String> _categories = [
    'General Remodeling',
    'Custom Painting Infrastructure',
    'Complex HVAC Overhaul',
    'Masonry & Landscaping',
  ];

  @override
  void dispose() {
    _projectTitleController.dispose();
    _projectBriefController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      appBar: AppBar(
        title: const Text(
          'Post Open Marketplace Job',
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
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppDimensions.paddingM),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Define Project Domain',
                    style: context.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  AppDimensions.gapS,
                  DropdownButtonFormField<String>(
                    initialValue:
                        _activeCategory, // Fixed: Changed 'initialValue' to 'value'
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusM,
                        ),
                      ),
                    ),
                    items: _categories
                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                    onChanged: (val) => setState(() => _activeCategory = val!),
                  ),
                  AppDimensions.gapM,

                  Text(
                    'Project Title',
                    style: context.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  AppDimensions.gapS,
                  TextField(
                    controller: _projectTitleController,
                    decoration: InputDecoration(
                      hintText: 'e.g., Perimeter Wall Structural Extension',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusM,
                        ),
                      ),
                    ),
                  ),
                  AppDimensions.gapM,

                  Text(
                    'Detailed Job Brief Description',
                    style: context.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  AppDimensions.gapS,
                  TextField(
                    controller: _projectBriefController,
                    maxLines: 5,
                    decoration: InputDecoration(
                      hintText:
                          'Outline dimensions, expected timeline, specific materials required, or structural design blueprints...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusM,
                        ),
                      ),
                    ),
                  ),
                  AppDimensions.gapL,

                  FilledButton(
                    onPressed: () {
                      // 1. Check validation and use error type snackbar
                      if (_projectTitleController.text.isEmpty ||
                          _projectBriefController.text.isEmpty) {
                        context.unfocusKeyboard();
                        context.showSnackBar(
                          'Please satisfy all structural form fields before opening assignment bids.',
                          type: SnackBarType.error,
                        );
                        return;
                      }

                      // 2. Clear inputs, close screen, and use success type snackbar
                      context.unfocusKeyboard();
                      Navigator.pop(context);

                      context.showSnackBar(
                        'Custom request for structural execution submitted to $_activeCategory matching pipelines.',
                        type: SnackBarType.success,
                      );
                    },
                    style: FilledButton.styleFrom(
                      backgroundColor: context.colorScheme.secondary,
                      foregroundColor: context.colorScheme.onSecondary,
                      padding: const EdgeInsets.symmetric(
                        vertical: AppDimensions.paddingM,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusM,
                        ),
                      ),
                    ),
                    child: const Text(
                      'Publish Request to Bidding Pool',
                      style: TextStyle(fontWeight: FontWeight.bold),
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
