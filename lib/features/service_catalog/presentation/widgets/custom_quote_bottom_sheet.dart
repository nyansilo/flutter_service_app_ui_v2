import 'package:flutter/material.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/extensions/build_context_extensions.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';

class CustomQuoteBottomSheet extends StatelessWidget {
  final Map<String, dynamic> item;

  const CustomQuoteBottomSheet({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: context.viewInsetsBottom),
      child: DraggableScrollableSheet(
        initialChildSize: 0.75,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        expand: false,
        builder: (context, scrollController) {
          return Column(
            children: [
              Container(
                margin: const EdgeInsets.symmetric(vertical: 12),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: context.colorScheme.outlineVariant,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  controller: scrollController,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.paddingM,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Project Requirements',
                        style: context.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Provide scope details for: ${item['title']}',
                        style: context.textTheme.bodySmall?.copyWith(
                          color: context.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      AppDimensions.gapL,

                      // FIELD 1: SCOPE SELECTOR
                      Text(
                        'Estimated Project Size',
                        style: context.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      AppDimensions.gapS,
                      SegmentedButton<String>(
                        segments: const [
                          ButtonSegment(
                            value: 'small',
                            label: Text('Small Fix'),
                          ),
                          ButtonSegment(value: 'medium', label: Text('Medium')),
                          ButtonSegment(
                            value: 'large',
                            label: Text('Large Scale'),
                          ),
                        ],
                        selected: const {'medium'},
                        onSelectionChanged: (Set<String> newSelection) {},
                      ),
                      AppDimensions.gapL,

                      // FIELD 2: ENHANCED WITH APP_TEXT_FIELD
                      AppTextField(
                        label: 'Job Requirements',
                        hintText:
                            'Share dimensions, material choices, wall conditions...',
                        maxLines: 4,
                      ),
                      AppDimensions.gapL,

                      // FIELD 3: PHOTO CONTAINER
                      Text(
                        'Upload Site Photos (Recommended)',
                        style: context.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      AppDimensions.gapS,
                      InkWell(
                        onTap: () {},
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusM,
                        ),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(AppDimensions.paddingM),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: context.colorScheme.outlineVariant,
                            ),
                            borderRadius: BorderRadius.circular(
                              AppDimensions.radiusM,
                            ),
                            color: context.colorScheme.surfaceContainerLow,
                          ),
                          child: Column(
                            children: [
                              Icon(
                                Icons.add_a_photo_outlined,
                                color: context.colorScheme.primary,
                                size: 28,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Attach images of the workspace',
                                style: context.textTheme.labelMedium,
                              ),
                              Text(
                                'Supports PNG, JPG up to 10MB',
                                style: context.textTheme.bodySmall?.copyWith(
                                  color: context.colorScheme.outline,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      AppDimensions.gapL,

                      // FIELD 4: COMPLETED LISTTILE FOR INSPECTION DATE
                      Text(
                        'Preferred On-Site Inspection Date',
                        style: context.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      AppDimensions.gapS,
                      ListTile(
                        shape: RoundedRectangleBorder(
                          side: BorderSide(
                            color: context.colorScheme.outlineVariant,
                          ),
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radiusM,
                          ),
                        ),
                        leading: Icon(
                          Icons.calendar_today_rounded,
                          color: context.colorScheme.primary,
                        ),
                        title: const Text('Select a flexible date option'),
                        trailing: const Icon(Icons.arrow_drop_down_rounded),
                        onTap: () {
                          showDatePicker(
                            context: context,
                            initialDate: DateTime.now().add(
                              const Duration(days: 1),
                            ),
                            firstDate: DateTime.now(),
                            lastDate: DateTime.now().add(
                              const Duration(days: 30),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),

              // ENHANCED: STICKY BOTTOM ACTION WITH APP_BUTTON
              Container(
                padding: const EdgeInsets.all(AppDimensions.paddingM),
                decoration: BoxDecoration(
                  color: context.colorScheme.surfaceContainer,
                  border: Border(
                    top: BorderSide(
                      color: context.colorScheme.outlineVariant,
                      width: 0.5,
                    ),
                  ),
                ),
                child: AppButton(
                  text: 'Request Custom Estimates',
                  onPressed: () {
                    Navigator.pop(context);
                    context.showSnackBar(
                      'Project posting initialized. Providers will contact you shortly.',
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
