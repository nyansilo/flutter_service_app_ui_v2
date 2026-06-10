import 'package:flutter/material.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/widgets/app_confirmation_dialog.dart';
import 'address_form.dart';

class AddressCard extends StatelessWidget {
  final String label;
  final String fullAddress;
  final IconData icon;
  final bool isDefault;
  final VoidCallback? onSetDefault;
  final VoidCallback? onDeleteSuccess;

  const AddressCard({
    super.key,
    required this.label,
    required this.fullAddress,
    required this.icon,
    required this.isDefault,
    this.onSetDefault,
    this.onDeleteSuccess,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingM),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
        border: Border.all(
          color: isDefault
              ? theme.colorScheme.primary
              : theme.colorScheme.outlineVariant.withValues(alpha: 0.3),
          width: isDefault
              ? AppDimensions.borderWidthMedium
              : AppDimensions.borderWidthThin,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(AppDimensions.paddingSM),
            decoration: BoxDecoration(
              color: isDefault
                  ? theme.colorScheme.primary.withValues(alpha: 0.1)
                  : theme.colorScheme.surfaceContainerHigh,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: AppDimensions.fontSizeHeading,
              color: isDefault
                  ? theme.colorScheme.primary
                  : theme.colorScheme.outline,
            ),
          ),
          AppDimensions.gapM,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      label,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (isDefault) ...[
                      AppDimensions.gapHS,
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppDimensions.paddingXS,
                          vertical: AppDimensions.radiusXXS,
                        ),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary,
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radiusXS,
                          ),
                        ),
                        child: Text(
                          'DEFAULT',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: theme.colorScheme.onPrimary,
                            fontWeight: FontWeight.bold,
                            fontSize: AppDimensions.fontSizeCaption - 1,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  fullAddress,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    height: AppDimensions.lineHeightNormal,
                  ),
                ),
              ],
            ),
          ),
          AppDimensions.gapS,
          PopupMenuButton<String>(
            icon: Icon(
              Icons.more_vert_rounded,
              color: theme.colorScheme.outline,
              size: AppDimensions.iconM,
            ),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            onSelected: (value) => _handleMenuSelection(context, value),
            itemBuilder: (context) => [
              if (!isDefault)
                PopupMenuItem(
                  value: 'set_default',
                  child: Row(
                    children: [
                      Icon(
                        Icons.check_circle_outline_rounded,
                        size: AppDimensions.fontSizeSubheading,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      AppDimensions.gapHS,
                      const Text('Set as Default'),
                    ],
                  ),
                ),
              PopupMenuItem(
                value: 'edit',
                child: Row(
                  children: [
                    Icon(
                      Icons.edit_outlined,
                      size: AppDimensions.fontSizeSubheading,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    AppDimensions.gapHS,
                    const Text('Edit Address'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'delete',
                child: Row(
                  children: [
                    Icon(
                      Icons.delete_outline_rounded,
                      size: AppDimensions.fontSizeSubheading,
                      color: theme.colorScheme.error,
                    ),
                    AppDimensions.gapHS,
                    Text(
                      'Delete Address',
                      style: TextStyle(color: theme.colorScheme.error),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _handleMenuSelection(BuildContext context, String value) {
    switch (value) {
      case 'edit':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => AddressForm(
              isEdit: true,
              initialAddressData: {
                'label': label,
                'address': fullAddress,
                'city': 'Dar es Salaam',
                'isDefault': isDefault.toString(),
              },
            ),
          ),
        );
        break;
      case 'delete':
        showDialog(
          context: context,
          builder: (dialogContext) => AppConfirmationDialog(
            title: 'Delete Address?',
            content:
                'Are you sure you want to remove "$label"? This action cannot be undone.',
            label: 'Delete', // Synchronized parameter name
            onDeleteConfirmed: () {
              // Synchronized callback parameter name
              if (onDeleteSuccess != null) onDeleteSuccess!;
            },
          ),
        );
        break;
      case 'set_default':
        if (onSetDefault != null) onSetDefault!();
        break;
    }
  }
}
