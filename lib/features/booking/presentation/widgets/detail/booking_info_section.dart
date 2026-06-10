// import 'package:flutter/material.dart';
// import '../../../../../core/constants/app_dimensions.dart';

// class BookingInfoSection extends StatelessWidget {
//   final String timeLabel;
//   final String addressLabel;

//   const BookingInfoSection({
//     super.key,
//     required this.timeLabel,
//     required this.addressLabel,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Container(
//       padding: const EdgeInsets.all(AppDimensions.paddingM),
//       decoration: BoxDecoration(
//         color: theme.colorScheme.surfaceContainerLow,
//         borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
//         border: Border.all(
//           color: theme.colorScheme.outlineVariant.withValues(
//             alpha: AppDimensions.borderAlphaMuted,
//           ),
//           width: AppDimensions.borderWidthThin,
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           _buildInfoRow(
//             theme: theme,
//             icon: Icons.calendar_today_rounded,
//             title: 'Schedule Allocation',
//             subtitle: timeLabel,
//             iconColor: theme.colorScheme.primary,
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(
//               vertical: AppDimensions.paddingM,
//             ),
//             child: Divider(
//               height: AppDimensions.borderWidthThin,
//               thickness: AppDimensions.borderWidthThin,
//               color: theme.colorScheme.outlineVariant.withValues(
//                 alpha: AppDimensions.borderAlphaSubtle,
//               ),
//             ),
//           ),
//           _buildInfoRow(
//             theme: theme,
//             icon: Icons.location_on_rounded,
//             title: 'Execution Site Address',
//             subtitle: addressLabel,
//             iconColor: theme.colorScheme.secondary,
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildInfoRow({
//     required ThemeData theme,
//     required IconData icon,
//     required String title,
//     required String subtitle,
//     required Color iconColor,
//   }) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Container(
//           padding: const EdgeInsets.all(AppDimensions.paddingS),
//           decoration: BoxDecoration(
//             color: iconColor.withValues(alpha: AppDimensions.containerAlphaLow),
//             shape: BoxShape.circle,
//           ),
//           child: Icon(icon, color: iconColor, size: AppDimensions.iconS),
//         ),
//         AppDimensions.gapM,
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 title,
//                 style: theme.textTheme.labelMedium?.copyWith(
//                   color: theme.colorScheme.outline,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               AppDimensions.gapXXS,
//               Text(
//                 subtitle,
//                 style: theme.textTheme.bodyMedium?.copyWith(
//                   fontWeight: FontWeight.w500,
//                   color: theme.colorScheme.onSurface,
//                   fontSize: AppDimensions.fontSizeBodySecondary,
//                   height: AppDimensions.lineHeightTight,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import '../../../../../core/constants/app_dimensions.dart';
// import '../../../../../core/extensions/build_context_extensions.dart';

// class BookingInfoSection extends StatelessWidget {
//   final String timeLabel;
//   final String addressLabel;

//   const BookingInfoSection({
//     super.key,
//     required this.timeLabel,
//     required this.addressLabel,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(AppDimensions.paddingM),
//       decoration: BoxDecoration(
//         color: context.colorScheme.surfaceContainerLow,
//         borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
//         border: Border.all(
//           color: context.colorScheme.outlineVariant.withValues(
//             alpha: AppDimensions.borderAlphaMuted,
//           ),
//           width: AppDimensions.borderWidthThin,
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           _buildInfoRow(
//             context: context,
//             icon: Icons.calendar_today_rounded,
//             title: 'Schedule Allocation',
//             subtitle: timeLabel,
//             iconColor: context.colorScheme.primary,
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(
//               vertical: AppDimensions.paddingM,
//             ),
//             child: Divider(
//               height: AppDimensions.borderWidthThin,
//               thickness: AppDimensions.borderWidthThin,
//               color: context.colorScheme.outlineVariant.withValues(
//                 alpha: AppDimensions.borderAlphaSubtle,
//               ),
//             ),
//           ),
//           _buildInfoRow(
//             context: context,
//             icon: Icons.location_on_rounded,
//             title: 'Execution Site Address',
//             subtitle: addressLabel,
//             iconColor: context.colorScheme.secondary,
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildInfoRow({
//     required BuildContext context,
//     required IconData icon,
//     required String title,
//     required String subtitle,
//     required Color iconColor,
//   }) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Container(
//           padding: const EdgeInsets.all(AppDimensions.paddingS),
//           decoration: BoxDecoration(
//             color: iconColor.withValues(alpha: AppDimensions.containerAlphaLow),
//             shape: BoxShape.circle,
//           ),
//           child: Icon(icon, color: iconColor, size: AppDimensions.iconS),
//         ),
//         AppDimensions.gapM,
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 title,
//                 style: context.textTheme.labelMedium?.copyWith(
//                   color: context.colorScheme.outline,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               AppDimensions.gapXXS,
//               Text(
//                 subtitle,
//                 style: context.textTheme.bodyMedium?.copyWith(
//                   fontWeight: FontWeight.w500,
//                   color: context.colorScheme.onSurface,
//                   fontSize: AppDimensions.fontSizeBodySecondary,
//                   height: AppDimensions.lineHeightTight,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart';
import 'booking_info_row.dart'; // Import the newly extracted component

class BookingInfoSection extends StatelessWidget {
  final String timeLabel;
  final String addressLabel;

  const BookingInfoSection({
    super.key,
    required this.timeLabel,
    required this.addressLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
        border: Border.all(
          color: context.colorScheme.outlineVariant.withValues(
            alpha: AppDimensions.borderAlphaMuted,
          ),
          width: AppDimensions.borderWidthThin,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Time Schedule Block Row Layout
          BookingInfoRow(
            icon: Icons.calendar_today_rounded,
            title: 'Schedule Allocation',
            subtitle: timeLabel,
            iconColor: context.colorScheme.primary,
          ),

          // Structural Row Separator Divider Layout
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: AppDimensions.paddingM,
            ),
            child: Divider(
              height: AppDimensions.borderWidthThin,
              thickness: AppDimensions.borderWidthThin,
              color: context.colorScheme.outlineVariant.withValues(
                alpha: AppDimensions.borderAlphaSubtle,
              ),
            ),
          ),

          // 2. Physical Location Address Block Row Layout
          BookingInfoRow(
            icon: Icons.location_on_rounded,
            title: 'Execution Site Address',
            subtitle: addressLabel,
            iconColor: context.colorScheme.secondary,
          ),
        ],
      ),
    );
  }
}
