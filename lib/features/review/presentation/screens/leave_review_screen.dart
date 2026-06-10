// import 'package:flutter/material.dart';

// import '../../../../core/constants/app_dimensions.dart';
// import '../widgets/leave_review/review_text_field.dart';
// import '../widgets/leave_review/star_rating_bar.dart';

// class AddReviewScreen extends StatefulWidget {
//   final String providerName;
//   final String serviceTag;

//   const AddReviewScreen({
//     super.key,
//     required this.providerName,
//     required this.serviceTag,
//   });

//   @override
//   State<AddReviewScreen> createState() => _AddReviewScreenState();
// }

// class _AddReviewScreenState extends State<AddReviewScreen> {
//   final TextEditingController _reviewController = TextEditingController();
//   int _selectedRating = 0;
//   bool _isValid = false;

//   void _validateForm() {
//     setState(() {
//       _isValid =
//           _selectedRating > 0 && _reviewController.text.trim().isNotEmpty;
//     });
//   }

//   void _handleSubmitReview() {
//     if (!_isValid) return;

//     // Package dataset for repository transmission layer
//     final reviewPayload = {
//       'rating': _selectedRating,
//       'comment': _reviewController.text.trim(),
//     };

//     Navigator.pop(context, reviewPayload);
//   }

//   @override
//   void dispose() {
//     _reviewController.dispose();
//     super.dispose();
//   }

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
//           icon: const Icon(Icons.close_rounded),
//           iconSize: AppDimensions.iconL,
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: Text(
//           'Write a Review',
//           style: theme.textTheme.titleMedium?.copyWith(
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         centerTitle: true,
//       ),
//       body: SafeArea(
//         child: Center(
//           child: ConstrainedBox(
//             // Perfect structural scaling on wide devices
//             constraints: const BoxConstraints(
//               maxWidth: AppDimensions.maxFormContentWidth, // Locked to 450.0
//             ),
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.all(AppDimensions.paddingM),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   AppDimensions.gapM,

//                   // Provider Context Metadata Block
//                   Text(
//                     'How was your experience with',
//                     style: theme.textTheme.bodyLarge?.copyWith(
//                       color: theme.colorScheme.outline,
//                     ),
//                     textAlign: TextAlign.center,
//                   ),
//                   AppDimensions.gapXS,
//                   Text(
//                     widget.providerName,
//                     style: theme.textTheme.headlineSmall?.copyWith(
//                       fontWeight: FontWeight.bold,
//                     ),
//                     textAlign: TextAlign.center,
//                   ),
//                   Text(
//                     widget.serviceTag,
//                     style: theme.textTheme.bodyMedium?.copyWith(
//                       color: theme.colorScheme.primary,
//                     ),
//                     textAlign: TextAlign.center,
//                   ),

//                   AppDimensions.gapXL,

//                   // Star Pipeline Segment Selector
//                   StarRatingBar(
//                     currentRating: _selectedRating,
//                     onRatingChanged: (rating) {
//                       setState(() => _selectedRating = rating);
//                       _validateForm();
//                     },
//                   ),

//                   AppDimensions.gapXL,

//                   // Structured text section header
//                   Align(
//                     alignment: Alignment.centerLeft,
//                     child: Text(
//                       'Your Feedback',
//                       style: theme.textTheme.bodyLarge?.copyWith(
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                   AppDimensions.gapS,

//                   // Extracted Text Field block call
//                   ReviewTextField(
//                     controller: _reviewController,
//                     onChanged: (_) => _validateForm(),
//                   ),

//                   AppDimensions.gapXXL,

//                   // Form Action Submission Button pipeline matching target heights
//                   SizedBox(
//                     width: double.infinity,
//                     height: AppDimensions.targetButtonHeight,
//                     child: FilledButton(
//                       onPressed: _isValid ? _handleSubmitReview : null,
//                       style: FilledButton.styleFrom(
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(
//                             AppDimensions.radiusM,
//                           ),
//                         ),
//                       ),
//                       child: const Text(
//                         'Submit Review',
//                         style: TextStyle(fontWeight: FontWeight.bold),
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
import '../../../../core/extensions/build_context_extensions.dart'; // Imported context layer shortcuts
import '../widgets/leave_review/review_text_field.dart';
import '../widgets/leave_review/star_rating_bar.dart';

class AddReviewScreen extends StatefulWidget {
  final String providerName;
  final String serviceTag;

  const AddReviewScreen({
    super.key,
    required this.providerName,
    required this.serviceTag,
  });

  @override
  State<AddReviewScreen> createState() => _AddReviewScreenState();
}

class _AddReviewScreenState extends State<AddReviewScreen> {
  final TextEditingController _reviewController = TextEditingController();
  int _selectedRating = 0;
  bool _isValid = false;

  void _validateForm() {
    setState(() {
      _isValid =
          _selectedRating > 0 && _reviewController.text.trim().isNotEmpty;
    });
  }

  void _handleSubmitReview() {
    if (!_isValid) return;

    // Package dataset for repository transmission layer
    final reviewPayload = {
      'rating': _selectedRating,
      'comment': _reviewController.text.trim(),
    };

    Navigator.pop(context, reviewPayload);
  }

  @override
  void dispose() {
    _reviewController.dispose();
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
          icon: const Icon(Icons.close_rounded),
          iconSize: AppDimensions.iconL,
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Write a Review',
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            // Perfect structural scaling on wide devices
            constraints: const BoxConstraints(
              maxWidth: AppDimensions.maxFormContentWidth, // Locked to 450.0
            ),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppDimensions.paddingM),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  AppDimensions.gapM,

                  // Provider Context Metadata Block
                  Text(
                    'How was your experience with',
                    style: context.textTheme.bodyLarge?.copyWith(
                      color: context.colorScheme.outline,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  AppDimensions.gapXS,
                  Text(
                    widget.providerName,
                    style: context.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    widget.serviceTag,
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colorScheme.primary,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  AppDimensions.gapXL,

                  // Star Pipeline Segment Selector
                  StarRatingBar(
                    currentRating: _selectedRating,
                    onRatingChanged: (rating) {
                      setState(() => _selectedRating = rating);
                      _validateForm();
                    },
                  ),

                  AppDimensions.gapXL,

                  // Structured text section header
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Your Feedback',
                      style: context.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  AppDimensions.gapS,

                  // Extracted Text Field block call
                  ReviewTextField(
                    controller: _reviewController,
                    onChanged: (_) => _validateForm(),
                  ),

                  AppDimensions.gapXXL,

                  // Form Action Submission Button pipeline matching target heights
                  SizedBox(
                    width: double.infinity,
                    height: AppDimensions.targetButtonHeight,
                    child: FilledButton(
                      onPressed: _isValid ? _handleSubmitReview : null,
                      style: FilledButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radiusM,
                          ),
                        ),
                      ),
                      child: const Text(
                        'Submit Review',
                        style: TextStyle(fontWeight: FontWeight.bold),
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
