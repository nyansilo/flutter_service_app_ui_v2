import 'package:flutter/material.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/extensions/build_context_extensions.dart';
import '../../../../core/widgets/app_field_lebel.dart'; // Kept your exact file path/typo mapping
import '../../../../core/widgets/app_text_field.dart';
import '../widgets/address_preset_selector.dart';

class AddressForm extends StatefulWidget {
  final bool isEdit;
  final Map<String, String>? initialAddressData;

  const AddressForm({super.key, required this.isEdit, this.initialAddressData});

  @override
  State<AddressForm> createState() => _AddressFormState();
}

class _AddressFormState extends State<AddressForm> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _labelController;
  late TextEditingController _addressController;
  late TextEditingController _cityController;
  late TextEditingController _notesController;
  String _selectedType = 'Home';
  bool _isDefaultAddress = false;

  @override
  void initState() {
    super.initState();
    _labelController = TextEditingController(
      text: widget.isEdit ? (widget.initialAddressData?['label'] ?? '') : '',
    );
    _addressController = TextEditingController(
      text: widget.isEdit ? (widget.initialAddressData?['address'] ?? '') : '',
    );
    _cityController = TextEditingController(
      text: widget.isEdit
          ? (widget.initialAddressData?['city'] ?? 'Dar es Salaam')
          : 'Dar es Salaam',
    );
    _notesController = TextEditingController(
      text: widget.isEdit ? (widget.initialAddressData?['notes'] ?? '') : '',
    );

    if (widget.isEdit && widget.initialAddressData?['label'] != null) {
      final label = widget.initialAddressData!['label']!;
      if (['Home', 'Work', 'Office'].contains(label)) {
        _selectedType = label;
      } else {
        _selectedType = 'Custom';
      }
    }
    _isDefaultAddress = widget.isEdit
        ? (widget.initialAddressData?['isDefault'] == 'true')
        : false;
  }

  @override
  void dispose() {
    _labelController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: context.colorScheme.surface,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: context.colorScheme.onSurface,
            size: AppDimensions.iconM,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.isEdit ? 'Edit Address' : 'Add New Address',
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
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(AppDimensions.paddingM),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const AppFieldLabel(text: 'Address Label Preset'),
                          AppDimensions.gapXS,

                          AddressPresetSelector(
                            selectedType: _selectedType,
                            onSelected: (type) {
                              setState(() {
                                _selectedType = type;
                                if (type != 'Custom') {
                                  _labelController.text = type;
                                } else if (!widget.isEdit) {
                                  _labelController.clear();
                                }
                              });
                            },
                          ),
                          AppDimensions.gapM,

                          if (_selectedType == 'Custom') ...[
                            const AppFieldLabel(text: 'Custom Label Name'),
                            AppDimensions.gapXS,
                            AppTextField(
                              controller: _labelController,
                              hintText: 'e.g., Studio, Gym, Brother\'s House',
                              prefixIcon: const Icon(
                                Icons.bookmark_border_rounded,
                              ),
                              validator: (val) => val == null || val.isEmpty
                                  ? 'Please specify a label name'
                                  : null,
                            ),
                            AppDimensions.gapM,
                          ],

                          AppDimensions.gapXS,
                          AppTextField(
                            label: 'Street Address / Building / Apartment',
                            controller: _addressController,
                            maxLines: 2,
                            hintText:
                                'e.g., Apartment 3B, Block 4, City Center',
                            prefixIcon: const Icon(Icons.location_on_outlined),
                            validator: (val) => val == null || val.isEmpty
                                ? 'Address detail is required'
                                : null,
                          ),
                          AppDimensions.gapM,

                          const AppFieldLabel(text: 'City / Region'),
                          AppDimensions.gapXS,
                          AppTextField(
                            controller: _cityController,
                            hintText: 'e.g., Dar es Salaam',
                            prefixIcon: const Icon(Icons.map_outlined),
                            validator: (val) => val == null || val.isEmpty
                                ? 'City designation is required'
                                : null,
                          ),
                          AppDimensions.gapM,

                          const AppFieldLabel(
                            text:
                                'Delivery Instructions / Drop-off Notes (Optional)',
                          ),
                          AppDimensions.gapXS,
                          AppTextField(
                            controller: _notesController,
                            maxLines: 3,
                            hintText:
                                'e.g., Ring bell, leave at reception counter, near Total Station...',
                            prefixIcon: const Icon(Icons.description_outlined),
                          ),
                          AppDimensions.gapL,

                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppDimensions.paddingM,
                              vertical: AppDimensions.paddingS,
                            ),
                            decoration: BoxDecoration(
                              color: context.colorScheme.surfaceContainerLow,
                              borderRadius: BorderRadius.circular(
                                AppDimensions.radiusM,
                              ),
                              border: Border.all(
                                color: context.colorScheme.outlineVariant
                                    .withValues(alpha: 0.3),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Set as default address',
                                      style: context.textTheme.bodyMedium
                                          ?.copyWith(
                                            fontWeight: FontWeight.bold,
                                          ),
                                    ),
                                    Text(
                                      'Use as primary checkout location',
                                      style: context.textTheme.bodySmall
                                          ?.copyWith(
                                            color: context
                                                .colorScheme
                                                .onSurfaceVariant,
                                          ),
                                    ),
                                  ],
                                ),
                                Switch.adaptive(
                                  value: _isDefaultAddress,
                                  onChanged: (bool value) {
                                    setState(() {
                                      _isDefaultAddress = value;
                                    });
                                  },
                                  // Fix: Replaced deprecated activeColor with activeThumbColor for the M3 switch element
                                  activeThumbColor: context.colorScheme.primary,
                                ),
                              ],
                            ),
                          ),
                          AppDimensions.gapXL,
                        ],
                      ),
                    ),
                  ),
                ),

                // BOTTOM SUBMIT ACTION CONTAINER
                Container(
                  padding: const EdgeInsets.all(AppDimensions.paddingM),
                  decoration: BoxDecoration(
                    color: context.colorScheme.surface,
                    border: Border(
                      top: BorderSide(
                        color: context.colorScheme.outlineVariant.withValues(
                          alpha: 0.5,
                        ),
                        width: AppDimensions.borderWidthThin,
                      ),
                    ),
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          final addressPayload = {
                            'label': _selectedType == 'Custom'
                                ? _labelController.text
                                : _selectedType,
                            'address': _addressController.text,
                            'city': _cityController.text,
                            'notes': _notesController.text,
                            'isDefault': _isDefaultAddress.toString(),
                          };
                          Navigator.pop(context, addressPayload);

                          context.showSnackBar(
                            widget.isEdit
                                ? 'Address updated successfully'
                                : 'Address saved successfully',
                          );
                        }
                      },
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          vertical: AppDimensions.paddingM,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radiusM,
                          ),
                        ),
                      ),
                      child: Text(
                        widget.isEdit
                            ? 'Save Changes'
                            : 'Save Address Destination',
                        style: context.textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: context.colorScheme.onPrimary,
                        ),
                      ),
                    ),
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
