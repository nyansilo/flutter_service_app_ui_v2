// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';

// class FilterBottomSheet extends StatefulWidget {
//   final String initialCategory;
//   final String initialSort;
//   final Function(String category, String sortBy) onApply;

//   const FilterBottomSheet({
//     super.key,
//     required this.initialCategory,
//     required this.initialSort,
//     required this.onApply,
//   });

//   @override
//   State<FilterBottomSheet> createState() => _FilterBottomSheetState();
// }

// class _FilterBottomSheetState extends State<FilterBottomSheet> {
//   late String _selectedCategory;
//   late String _selectedSort;

//   final List<String> _categories = [
//     'All',
//     'Cleaning',
//     'Repair',
//     'Installation',
//     'Maintenance',
//   ];
//   final List<Map<String, String>> _sortOptions = [
//     {'id': 'popular', 'label': 'Most Popular'},
//     {'id': 'price_low', 'label': 'Price: Low to High'},
//     {'id': 'price_high', 'label': 'Price: High to Low'},
//     {'id': 'rating', 'label': 'Highest Rated'},
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _selectedCategory = widget.initialCategory;
//     _selectedSort = widget.initialSort;
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Container(
//       padding: EdgeInsets.only(
//         top: AppDimensions.paddingM,
//         left: AppDimensions.paddingM,
//         right: AppDimensions.paddingM,
//         bottom:
//             AppDimensions.paddingM + MediaQuery.of(context).viewInsets.bottom,
//       ),
//       decoration: BoxDecoration(
//         color: theme.colorScheme.surface,
//         borderRadius: const BorderRadius.vertical(
//           top: Radius.circular(AppDimensions.radiusL),
//         ),
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Centered dragging handle sheet marker
//           Center(
//             child: Container(
//               width: 40,
//               height: 4,
//               decoration: BoxDecoration(
//                 color: theme.colorScheme.outlineVariant,
//                 borderRadius: BorderRadius.circular(2),
//               ),
//             ),
//           ),
//           AppDimensions.gapM,

//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 'Filter Options',
//                 style: theme.textTheme.titleMedium?.copyWith(
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               TextButton(
//                 onPressed: () {
//                   setState(() {
//                     _selectedCategory = 'All';
//                     _selectedSort = 'popular';
//                   });
//                 },
//                 child: const Text('Reset'),
//               ),
//             ],
//           ),
//           AppDimensions.gapM,

//           // Group Category Filter Stream
//           Text(
//             'Service Category',
//             style: theme.textTheme.bodyMedium?.copyWith(
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           AppDimensions.gapS,
//           Wrap(
//             spacing: 8,
//             runSpacing: 8,
//             children: _categories.map((cat) {
//               final isSelected = _selectedCategory == cat;
//               return ChoiceChip(
//                 label: Text(cat),
//                 selected: isSelected,
//                 onSelected: (selected) {
//                   if (selected) setState(() => _selectedCategory = cat);
//                 },
//                 selectedColor: theme.colorScheme.primaryContainer,
//                 labelStyle: TextStyle(
//                   color: isSelected
//                       ? theme.colorScheme.onPrimaryContainer
//                       : theme.colorScheme.onSurface,
//                 ),
//               );
//             }).toList(),
//           ),
//           AppDimensions.gapL,

//           // Group Sorting Stream Matrix
//           Text(
//             'Sort Results By',
//             style: theme.textTheme.bodyMedium?.copyWith(
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           AppDimensions.gapS,
//           ListView.separated(
//             shrinkWrap: true,
//             physics: const NeverScrollableScrollPhysics(),
//             itemCount: _sortOptions.length,
//             separatorBuilder: (context, index) => const SizedBox(height: 4),
//             itemBuilder: (context, index) {
//               final opt = _sortOptions[index];
//               final isSelected = _selectedSort == opt['id'];

//               return RadioListTile<String>(
//                 value: opt['id']!,
//                 groupValue: _selectedSort,
//                 title: Text(opt['label']!, style: theme.textTheme.bodyMedium),
//                 contentPadding: EdgeInsets.zero,
//                 activeColor: theme.colorScheme.primary,
//                 onChanged: (val) {
//                   if (val != null) setState(() => _selectedSort = val);
//                 },
//               );
//             },
//           ),
//           AppDimensions.gapL,

//           // CTA Submission Layer Button
//           SizedBox(
//             width: double.infinity,
//             child: FilledButton(
//               onPressed: () {
//                 widget.onApply(_selectedCategory, _selectedSort);
//                 Navigator.pop(context);
//               },
//               style: FilledButton.styleFrom(
//                 padding: const EdgeInsets.symmetric(
//                   vertical: AppDimensions.paddingM,
//                 ),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(AppDimensions.radiusM),
//                 ),
//               ),
//               child: const Text(
//                 'Apply Parameters',
//                 style: TextStyle(fontWeight: FontWeight.bold),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/extensions/build_context_extensions.dart'; // Imported context layer shortcuts

class FilterBottomSheet extends StatefulWidget {
  final String initialCategory;
  final String initialSort;
  final Function(String category, String sortBy) onApply;

  const FilterBottomSheet({
    super.key,
    required this.initialCategory,
    required this.initialSort,
    required this.onApply,
  });

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  late String _selectedCategory;
  late String _selectedSort;

  final List<String> _categories = [
    'All',
    'Cleaning',
    'Repair',
    'Installation',
    'Maintenance',
  ];
  final List<Map<String, String>> _sortOptions = [
    {'id': 'popular', 'label': 'Most Popular'},
    {'id': 'price_low', 'label': 'Price: Low to High'},
    {'id': 'price_high', 'label': 'Price: High to Low'},
    {'id': 'rating', 'label': 'Highest Rated'},
  ];

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialCategory;
    _selectedSort = widget.initialSort;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        top: AppDimensions.paddingM,
        left: AppDimensions.paddingM,
        right: AppDimensions.paddingM,
        bottom: AppDimensions.paddingM + context.viewInsetsBottom,
      ),
      decoration: BoxDecoration(
        color: context.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppDimensions.radiusL),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Centered dragging handle sheet marker
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: context.colorScheme.outlineVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          AppDimensions.gapM,

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Filter Options',
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () {
                  setState(() {
                    _selectedCategory = 'All';
                    _selectedSort = 'popular';
                  });
                },
                child: const Text('Reset'),
              ),
            ],
          ),
          AppDimensions.gapM,

          // Group Category Filter Stream
          Text(
            'Service Category',
            style: context.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          AppDimensions.gapS,
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _categories.map((cat) {
              final isSelected = _selectedCategory == cat;
              return ChoiceChip(
                label: Text(cat),
                selected: isSelected,
                onSelected: (selected) {
                  if (selected) setState(() => _selectedCategory = cat);
                },
                selectedColor: context.colorScheme.primaryContainer,
                labelStyle: TextStyle(
                  color: isSelected
                      ? context.colorScheme.onPrimaryContainer
                      : context.colorScheme.onSurface,
                ),
              );
            }).toList(),
          ),
          AppDimensions.gapL,

          // Group Sorting Stream Matrix
          Text(
            'Sort Results By',
            style: context.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          AppDimensions.gapS,

          // Fix: Wrap execution stack in your unified RadioGroup structural decorator
          RadioGroup<String>(
            groupValue: _selectedSort,
            onChanged: (val) {
              if (val != null) setState(() => _selectedSort = val);
            },
            child: ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _sortOptions.length,
              separatorBuilder: (_, _) => const SizedBox(height: 4),
              itemBuilder: (context, index) {
                final opt = _sortOptions[index];
                final isSelected = _selectedSort == opt['id'];

                return RadioListTile<String>(
                  value: opt['id']!,
                  selected: isSelected,
                  title: Text(
                    opt['label']!,
                    style: context.textTheme.bodyMedium,
                  ),
                  contentPadding: EdgeInsets.zero,
                  activeColor: context.colorScheme.primary,
                );
              },
            ),
          ),
          AppDimensions.gapL,

          // CTA Submission Layer Button
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () {
                widget.onApply(_selectedCategory, _selectedSort);
                Navigator.pop(context);
              },
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  vertical: AppDimensions.paddingM,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                ),
              ),
              child: const Text(
                'Apply Parameters',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
