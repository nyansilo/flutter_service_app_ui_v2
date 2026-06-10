// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';
// import '../widgets/address_form.dart';

// class SavedAddressesScreen extends StatelessWidget {
//   const SavedAddressesScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Scaffold(
//       backgroundColor: theme.colorScheme.surface,
//       appBar: AppBar(
//         backgroundColor: theme.colorScheme.surface,
//         elevation: 0,
//         leading: IconButton(
//           icon: Icon(
//             Icons.arrow_back_ios_new_rounded,
//             color: theme.colorScheme.onSurface,
//             size: 20,
//           ),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: Text(
//           'Saved Addresses',
//           style: theme.textTheme.titleMedium?.copyWith(
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         centerTitle: true,
//       ),
//       body: SafeArea(
//         child: Center(
//           child: ConstrainedBox(
//             constraints: const BoxConstraints(
//               maxWidth: AppDimensions.maxDashboardWidth,
//             ),
//             child: Column(
//               children: [
//                 // 1. DYNAMIC SCROLLABLE LIST OF SAVED LOCATIONS
//                 Expanded(
//                   child: ListView(
//                     padding: const EdgeInsets.all(AppDimensions.paddingM),
//                     children: [
//                       _buildAddressCard(
//                         context: context,
//                         theme: theme,
//                         label: 'Home Base',
//                         fullAddress:
//                             'Apartment 3B, Block 4, City Center, Dar es Salaam',
//                         icon: Icons.home_rounded,
//                         isDefault: true,
//                       ),
//                       AppDimensions.gapM,
//                       _buildAddressCard(
//                         context: context,
//                         theme: theme,
//                         label: 'CBE Office',
//                         fullAddress:
//                             'College of Business Education, Bibi Titi Mohamed Road, Dar es Salaam',
//                         icon: Icons.business_rounded,
//                         isDefault: false,
//                       ),
//                       AppDimensions.gapM,
//                       _buildAddressCard(
//                         context: context,
//                         theme: theme,
//                         label: 'Mwanza Outpost',
//                         fullAddress: 'CBE Mwanza Campus, Kirumba, Mwanza',
//                         icon: Icons.location_on_rounded,
//                         isDefault: false,
//                       ),
//                     ],
//                   ),
//                 ),

//                 // 2. PINNED BOTTOM INTERACTION ANCHOR (ADD NEW ADDRESS)
//                 Container(
//                   padding: const EdgeInsets.all(AppDimensions.paddingM),
//                   decoration: BoxDecoration(
//                     color: theme.colorScheme.surface,
//                     border: Border(
//                       top: BorderSide(
//                         color: theme.colorScheme.outlineVariant.withValues(
//                           alpha: 0.5,
//                         ),
//                         width: 0.5,
//                       ),
//                     ),
//                   ),
//                   child: SizedBox(
//                     width: double.infinity,
//                     child: FilledButton.icon(
//                       onPressed: () {
//                         // Launch address location lookup or maps integration layer
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) =>
//                                 const AddressForm(isEdit: false),
//                           ),
//                         );
//                       },
//                       icon: const Icon(
//                         Icons.add_location_alt_rounded,
//                         size: 20,
//                       ),
//                       label: Text(
//                         'Add New Address',
//                         style: theme.textTheme.labelLarge?.copyWith(
//                           fontWeight: FontWeight.bold,
//                           color: theme.colorScheme.onPrimary,
//                         ),
//                       ),
//                       style: FilledButton.styleFrom(
//                         padding: const EdgeInsets.symmetric(
//                           vertical: AppDimensions.paddingM,
//                         ),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(
//                             AppDimensions.radiusM,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildAddressCard({
//     required BuildContext context,
//     required ThemeData theme,
//     required String label,
//     required String fullAddress,
//     required IconData icon,
//     required bool isDefault,
//   }) {
//     return Container(
//       padding: const EdgeInsets.all(AppDimensions.paddingM),
//       decoration: BoxDecoration(
//         color: theme.colorScheme.surfaceContainerLow,
//         borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
//         border: Border.all(
//           color: isDefault
//               ? theme.colorScheme.primary
//               : theme.colorScheme.outlineVariant.withValues(alpha: 0.3),
//           width: isDefault ? 1.5 : 1.0,
//         ),
//       ),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // CATEGORY ICON DESIGN ANCHOR
//           Container(
//             padding: const EdgeInsets.all(10),
//             decoration: BoxDecoration(
//               color: isDefault
//                   ? theme.colorScheme.primary.withValues(alpha: 0.1)
//                   : theme.colorScheme.surfaceContainerHigh,
//               shape: BoxShape.circle,
//             ),
//             child: Icon(
//               icon,
//               size: 22,
//               color: isDefault
//                   ? theme.colorScheme.primary
//                   : theme.colorScheme.outline,
//             ),
//           ),
//           AppDimensions.gapM,

//           // CORE TEXT METADATA BLOCK
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   children: [
//                     Text(
//                       label,
//                       style: theme.textTheme.titleSmall?.copyWith(
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     if (isDefault) ...[
//                       const SizedBox(width: 8),
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 6,
//                           vertical: 2,
//                         ),
//                         decoration: BoxDecoration(
//                           color: theme.colorScheme.primary,
//                           borderRadius: BorderRadius.circular(
//                             AppDimensions.radiusXS,
//                           ),
//                         ),
//                         child: Text(
//                           'DEFAULT',
//                           style: theme.textTheme.labelSmall?.copyWith(
//                             color: theme.colorScheme.onPrimary,
//                             fontWeight: FontWeight.bold,
//                             fontSize: 9,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ],
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   fullAddress,
//                   style: theme.textTheme.bodyMedium?.copyWith(
//                     color: theme.colorScheme.onSurfaceVariant,
//                     height: 1.4,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           AppDimensions.gapS,

//           // MANAGED OPERATIONS POPUP ENGINE
//           PopupMenuButton<String>(
//             icon: Icon(
//               Icons.more_vert_rounded,
//               color: theme.colorScheme.outline,
//               size: 20,
//             ),
//             padding: EdgeInsets.zero,
//             constraints: const BoxConstraints(),
//             onSelected: (value) {
//               switch (value) {
//                 case 'edit':
//                   // Open edit pipeline
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => AddressForm(
//                         isEdit: true,
//                         initialAddressData: {
//                           'label': label,
//                           'address': fullAddress,
//                           'city':
//                               'Dar es Salaam', // Map base logic variations here
//                           'isDefault': isDefault.toString(),
//                         },
//                       ),
//                     ),
//                   );
//                   break;
//                 case 'delete':
//                   // Open deletion warning framework
//                   _showDeleteConfirmationDialog(
//                     context: context,
//                     theme: theme,
//                     label: label,
//                     onDeleteConfirmed: () {
//                       // Execute repository/state engine deletion here
//                       // e.g., context.read<AddressBloc>().add(DeleteAddressEvent(id));

//                       ScaffoldMessenger.of(context).showSnackBar(
//                         SnackBar(
//                           content: Text('"$label" removed permanently'),
//                           behavior: SnackBarBehavior.floating,
//                           backgroundColor: theme.colorScheme.error,
//                         ),
//                       );
//                     },
//                   );
//                   break;
//                 case 'set_default':
//                   // Trigger database repository primary update
//                   break;
//               }
//             },
//             itemBuilder: (context) => [
//               if (!isDefault)
//                 PopupMenuItem(
//                   value: 'set_default',
//                   child: Row(
//                     children: [
//                       Icon(
//                         Icons.check_circle_outline_rounded,
//                         size: 18,
//                         color: theme.colorScheme.onSurfaceVariant,
//                       ),
//                       const SizedBox(width: 8),
//                       const Text('Set as Default'),
//                     ],
//                   ),
//                 ),
//               PopupMenuItem(
//                 value: 'edit',
//                 child: Row(
//                   children: [
//                     Icon(
//                       Icons.edit_outlined,
//                       size: 18,
//                       color: theme.colorScheme.onSurfaceVariant,
//                     ),
//                     const SizedBox(width: 8),
//                     const Text('Edit Address'),
//                   ],
//                 ),
//               ),
//               PopupMenuItem(
//                 value: 'delete',
//                 child: Row(
//                   children: [
//                     Icon(
//                       Icons.delete_outline_rounded,
//                       size: 18,
//                       color: theme.colorScheme.error,
//                     ),
//                     const SizedBox(width: 8),
//                     Text(
//                       'Delete Address',
//                       style: TextStyle(color: theme.colorScheme.error),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   void _showDeleteConfirmationDialog({
//     required BuildContext context,
//     required ThemeData theme,
//     required String label,
//     required VoidCallback onDeleteConfirmed,
//   }) {
//     showDialog(
//       context: context,
//       barrierDismissible: true,
//       builder: (BuildContext dialogContext) {
//         return AlertDialog(
//           backgroundColor: theme.colorScheme.surface,
//           surfaceTintColor: Colors.transparent,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
//           ),
//           icon: CircleAvatar(
//             radius: 28,
//             backgroundColor: theme.colorScheme.errorContainer.withValues(
//               alpha: 0.2,
//             ),
//             child: Icon(
//               Icons.delete_forever_rounded,
//               color: theme.colorScheme.error,
//               size: 28,
//             ),
//           ),
//           title: Text(
//             'Delete Address?',
//             style: theme.textTheme.titleMedium?.copyWith(
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           content: Text(
//             'Are you sure you want to remove "$label"? This action cannot be undone and will clear this destination from checkout shortcuts.',
//             textAlign: TextAlign.center,
//             style: theme.textTheme.bodyMedium?.copyWith(
//               color: theme.colorScheme.onSurfaceVariant,
//               height: 1.4,
//             ),
//           ),
//           actionsPadding: const EdgeInsets.fromLTRB(
//             AppDimensions.paddingM,
//             AppDimensions.paddingXS,
//             AppDimensions.paddingM,
//             AppDimensions.paddingM,
//           ),
//           actions: [
//             Row(
//               children: [
//                 // DISMISSAL / BACK OUT ACTION
//                 Expanded(
//                   child: OutlinedButton(
//                     onPressed: () => Navigator.pop(dialogContext),
//                     style: OutlinedButton.styleFrom(
//                       padding: const EdgeInsets.symmetric(
//                         vertical: AppDimensions.paddingM,
//                       ),
//                       side: BorderSide(
//                         color: theme.colorScheme.outlineVariant.withValues(
//                           alpha: 0.8,
//                         ),
//                       ),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(
//                           AppDimensions.radiusM,
//                         ),
//                       ),
//                     ),
//                     child: Text(
//                       'Cancel',
//                       style: theme.textTheme.labelLarge?.copyWith(
//                         fontWeight: FontWeight.w600,
//                         color: theme.colorScheme.onSurfaceVariant,
//                       ),
//                     ),
//                   ),
//                 ),
//                 AppDimensions.gapM,

//                 // DESTRUCTIVE EXECUTION ACTION
//                 Expanded(
//                   child: FilledButton(
//                     onPressed: () {
//                       Navigator.pop(dialogContext); // Close dialog layer safely
//                       onDeleteConfirmed(); // Fire the database deletion logic
//                     },
//                     style: FilledButton.styleFrom(
//                       backgroundColor: theme.colorScheme.error,
//                       foregroundColor: theme.colorScheme.onError,
//                       padding: const EdgeInsets.symmetric(
//                         vertical: AppDimensions.paddingM,
//                       ),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(
//                           AppDimensions.radiusM,
//                         ),
//                       ),
//                     ),
//                     child: Text(
//                       'Delete',
//                       style: theme.textTheme.labelLarge?.copyWith(
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         );
//       },
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';
// import '../../../../core/extensions/build_context_extensions.dart';
// import '../../../../core/widgets/app_button.dart';
// import '../widgets/address_card.dart';
// import '../widgets/address_form.dart';

// class SavedAddressScreen extends StatelessWidget {
//   const SavedAddressScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: context.colorScheme.surface,
//       appBar: AppBar(
//         backgroundColor: context.colorScheme.surface,
//         elevation: 0,
//         leading: IconButton(
//           icon: Icon(
//             Icons.arrow_back_ios_new_rounded,
//             color: context.colorScheme.onSurface,
//             size: AppDimensions.iconM,
//           ),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: Text(
//           'Saved Addresses',
//           style: context.textTheme.titleMedium?.copyWith(
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         centerTitle: true,
//       ),
//       body: SafeArea(
//         child: Center(
//           child: ConstrainedBox(
//             constraints: const BoxConstraints(
//               maxWidth: AppDimensions.maxDashboardWidth,
//             ),
//             child: Column(
//               children: [
//                 Expanded(
//                   child: ListView(
//                     padding: const EdgeInsets.all(AppDimensions.paddingM),
//                     children: [
//                       AddressCard(
//                         label: 'Home Base',
//                         fullAddress:
//                             'Apartment 3B, Block 4, City Center, Dar es Salaam',
//                         icon: Icons.home_rounded,
//                         isDefault: true,
//                         onDeleteSuccess: () => context.showSnackBar(
//                           '"Home Base" removed permanently',
//                           isError: true,
//                         ),
//                       ),
//                       AppDimensions.gapM,
//                       AddressCard(
//                         label: 'CBE Office',
//                         fullAddress:
//                             'College of Business Education, Bibi Titi Mohamed Road, Dar es Salaam',
//                         icon: Icons.business_rounded,
//                         isDefault: false,
//                         onDeleteSuccess: () => context.showSnackBar(
//                           '"CBE Office" removed permanently',
//                           isError: true,
//                         ),
//                       ),
//                       AppDimensions.gapM,
//                       AddressCard(
//                         label: 'Mwanza Outpost',
//                         fullAddress: 'CBE Mwanza Campus, Kirumba, Mwanza',
//                         icon: Icons.location_on_rounded,
//                         isDefault: false,
//                         onDeleteSuccess: () => context.showSnackBar(
//                           '"Mwanza Outpost" removed permanently',
//                           isError: true,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Container(
//                   padding: const EdgeInsets.all(AppDimensions.paddingM),
//                   decoration: BoxDecoration(
//                     color: context.colorScheme.surface,
//                     border: Border(
//                       top: BorderSide(
//                         color: context.colorScheme.outlineVariant.withValues(
//                           alpha: 0.5,
//                         ),
//                         width: AppDimensions.navBorderThin,
//                       ),
//                     ),
//                   ),
//                   child: AppButton(
//                     text: 'Add New Address',
//                     icon: Icons.add_location_alt_rounded,
//                     onPressed: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (context) =>
//                               const AddressForm(isEdit: false),
//                         ),
//                       );
//                     },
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
import '../../../../core/extensions/build_context_extensions.dart';
import '../../../../core/widgets/app_button.dart';
import '../widgets/address_card.dart';
import '../widgets/address_form.dart';
import '../widgets/shimmers/address_list_skeleton.dart';
// Added path to your skeleton orchestrator

class SavedAddressScreen extends StatefulWidget {
  const SavedAddressScreen({super.key});

  @override
  State<SavedAddressScreen> createState() => _SavedAddressScreenState();
}

class _SavedAddressScreenState extends State<SavedAddressScreen> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _simulateDataFetch();
  }

  // Simulates a backend query timeline before displaying your data components
  Future<void> _simulateDataFetch() async {
    await Future.delayed(const Duration(milliseconds: 2000));
    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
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
          'Saved Addresses',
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
                  // Clean conditional switch handling your list appearance state
                  child: _isLoading
                      ? const AddressListSkeleton(itemCount: 3)
                      : ListView(
                          padding: const EdgeInsets.all(AppDimensions.paddingM),
                          children: [
                            AddressCard(
                              label: 'Home Base',
                              fullAddress:
                                  'Apartment 3B, Block 4, City Center, Dar es Salaam',
                              icon: Icons.home_rounded,
                              isDefault: true,
                              onDeleteSuccess: () => context.showSnackBar(
                                '"Home Base" removed permanently',
                                type: SnackBarType.error,
                              ),
                            ),
                            AppDimensions.gapM,
                            AddressCard(
                              label: 'CBE Office',
                              fullAddress:
                                  'College of Business Education, Bibi Titi Mohamed Road, Dar es Salaam',
                              icon: Icons.business_rounded,
                              isDefault: false,
                              onDeleteSuccess: () => context.showSnackBar(
                                '"CBE Office" removed permanently',
                                type: SnackBarType.error,
                              ),
                            ),
                            AppDimensions.gapM,
                            AddressCard(
                              label: 'Mwanza Outpost',
                              fullAddress: 'CBE Mwanza Campus, Kirumba, Mwanza',
                              icon: Icons.location_on_rounded,
                              isDefault: false,
                              onDeleteSuccess: () => context.showSnackBar(
                                '"Mwanza Outpost" removed permanently',
                                type: SnackBarType.error,
                              ),
                            ),
                          ],
                        ),
                ),

                // PINNED BOTTOM ACTION CONTAINER
                Container(
                  padding: const EdgeInsets.all(AppDimensions.paddingM),
                  decoration: BoxDecoration(
                    color: context.colorScheme.surface,
                    border: Border(
                      top: BorderSide(
                        color: context.colorScheme.outlineVariant.withValues(
                          alpha: 0.5,
                        ),
                        width: AppDimensions.navBorderThin,
                      ),
                    ),
                  ),
                  child: AppButton(
                    text: 'Add New Address',
                    icon: Icons.add_location_alt_rounded,
                    isLoading:
                        _isLoading, // Keeps the design uniform during screen setup cycles
                    onPressed: _isLoading
                        ? null
                        : () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const AddressForm(isEdit: false),
                              ),
                            );
                          },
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
