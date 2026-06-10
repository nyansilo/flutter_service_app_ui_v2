import 'package:flutter/material.dart';
import '../constants/app_dimensions.dart';
import '../extensions/build_context_extensions.dart';

class StatePlaceholder extends StatelessWidget {
  final String title;
  final String message;
  final IconData icon;
  final String? actionButtonText;
  final VoidCallback? onActionPressed;

  const StatePlaceholder({
    super.key,
    required this.title,
    required this.message,
    required this.icon,
    this.actionButtonText,
    this.onActionPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppDimensions.paddingL),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(AppDimensions.size20),
            decoration: BoxDecoration(
              color: context.colorScheme.primaryContainer.withValues(
                alpha: AppDimensions.maxOnboardingWidth / 1250,
              ),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: AppDimensions.iconXXL,
              color: context.colorScheme.primary,
            ),
          ),
          const SizedBox(height: AppDimensions.size20),
          Text(
            title,
            textAlign: TextAlign.center,
            style: context.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: AppDimensions.fontSizeHeading,
            ),
          ),
          AppDimensions.gapVS,
          Text(
            message,
            textAlign: TextAlign.center,
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
              fontSize: AppDimensions.fontSizeBodyPrimary,
            ),
          ),
          if (actionButtonText != null && onActionPressed != null) ...[
            AppDimensions.gapVL,
            SizedBox(
              width: AppDimensions.categoryGridMaxExtent,
              height: AppDimensions.compactButtonHeight,
              child: ElevatedButton(
                onPressed: onActionPressed,
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                  ),
                ),
                child: Text(actionButtonText!),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
