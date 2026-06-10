import 'package:flutter/material.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart';

class BookingInfoRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color iconColor;

  const BookingInfoRow({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Rounded Icon Canvas Layout
        Container(
          padding: const EdgeInsets.all(AppDimensions.paddingS),
          decoration: BoxDecoration(
            color: iconColor.withValues(alpha: AppDimensions.containerAlphaLow),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: iconColor, size: AppDimensions.iconS),
        ),

        AppDimensions.gapM,

        // Contextual Text Content Columns
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: context.textTheme.labelMedium?.copyWith(
                  color: context.colorScheme.outline,
                  fontWeight: FontWeight.bold,
                ),
              ),
              AppDimensions.gapXXS,
              Text(
                subtitle,
                style: context.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: context.colorScheme.onSurface,
                  fontSize: AppDimensions.fontSizeBodySecondary,
                  height: AppDimensions.lineHeightTight,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
