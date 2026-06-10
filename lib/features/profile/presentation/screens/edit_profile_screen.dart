import 'package:flutter/material.dart';
import '../../../../core/constants/app_dimensions.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  late TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: 'Daniel George');
    _phoneController = TextEditingController(text: '+255 754 000 000');
    _emailController = TextEditingController(text: 'daniel.george@cbe.ac.tz');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: theme.colorScheme.surface,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: theme.colorScheme.onSurface,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Edit Profile',
          style: theme.textTheme.titleMedium?.copyWith(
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
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          AppDimensions.gapM,

                          // PROFILE PHOTO AVATAR LAYER W/ EDIT AFFORDANCE OVERLAY
                          Stack(
                            alignment: Alignment.bottomRight,
                            children: [
                              CircleAvatar(
                                radius:
                                    AppDimensions.avatarRadiusL +
                                    12, // Scaled slightly higher for profile detail views
                                backgroundImage: const NetworkImage(
                                  'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=200&auto=format&fit=crop&q=80',
                                ),
                              ),
                              CircleAvatar(
                                radius: 18,
                                backgroundColor: theme.colorScheme.primary,
                                child: IconButton(
                                  icon: Icon(
                                    Icons.camera_alt_rounded,
                                    size: 16,
                                    color: theme.colorScheme.onPrimary,
                                  ),
                                  onPressed: () {
                                    // Trigger camera photo picker asset management layer
                                  },
                                ),
                              ),
                            ],
                          ),

                          AppDimensions.gapXL,

                          // FORM ENTRY 1: FULL IDENTITY NAME
                          _buildFieldLabel(theme, 'Full Name'),
                          AppDimensions.gapXS,
                          TextFormField(
                            controller: _nameController,
                            style: theme.textTheme.bodyMedium,
                            decoration: _buildInputDecoration(
                              theme,
                              Icons.person_outline_rounded,
                              'Enter full name',
                            ),
                            validator: (val) => val == null || val.isEmpty
                                ? 'Name cannot be empty'
                                : null,
                          ),
                          AppDimensions.gapM,

                          // FORM ENTRY 2: ACCOUNT COMPLIANCE LOCKED TELEPHONY PHONE NUMBER
                          _buildFieldLabel(theme, 'Phone Number'),
                          AppDimensions.gapXS,
                          TextFormField(
                            controller: _phoneController,
                            enabled: false,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurface.withValues(
                                alpha: 0.6,
                              ),
                            ),
                            decoration:
                                _buildInputDecoration(
                                  theme,
                                  Icons.phone_android_rounded,
                                  '',
                                ).copyWith(
                                  suffixIcon: Icon(
                                    Icons.lock_outline_rounded,
                                    color: theme.colorScheme.outline,
                                    size: 18,
                                  ),
                                  fillColor: theme.colorScheme.surfaceContainer,
                                ),
                          ),
                          AppDimensions.gapM,

                          // FORM ENTRY 3: EMAIL COMMUNICATION ROUTE
                          _buildFieldLabel(theme, 'Email Address'),
                          AppDimensions.gapXS,
                          TextFormField(
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            style: theme.textTheme.bodyMedium,
                            decoration: _buildInputDecoration(
                              theme,
                              Icons.mail_outline_rounded,
                              'yourname@domain.com',
                            ),
                            validator: (val) {
                              if (val == null || val.isEmpty) {
                                return 'Email cannot be empty';
                              }
                              if (!RegExp(
                                r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                              ).hasMatch(val)) {
                                return 'Enter a valid email';
                              }
                              return null;
                            },
                          ),
                          AppDimensions.gapXL,
                        ],
                      ),
                    ),
                  ),
                ),

                // PINNED INTERACTION ACTIONS BAR BOUNDARY
                Container(
                  padding: const EdgeInsets.all(AppDimensions.paddingM),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    border: Border(
                      top: BorderSide(
                        color: theme.colorScheme.outlineVariant.withValues(
                          alpha: 0.5,
                        ),
                        width: 0.5,
                      ),
                    ),
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: const Text(
                                'Profile updated successfully',
                              ),
                              backgroundColor: theme.colorScheme.primary,
                              behavior: SnackBarBehavior.floating,
                            ),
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
                        'Save Profile Changes',
                        style: theme.textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: theme.colorScheme.onPrimary,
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

  Widget _buildFieldLabel(ThemeData theme, String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: theme.textTheme.bodyMedium?.copyWith(
          fontWeight: FontWeight.bold,
          color: theme.colorScheme.onSurface,
        ),
      ),
    );
  }

  InputDecoration _buildInputDecoration(
    ThemeData theme,
    IconData icon,
    String hint,
  ) {
    return InputDecoration(
      hintText: hint,
      hintStyle: theme.textTheme.bodyMedium?.copyWith(
        color: theme.colorScheme.outline,
      ),
      prefixIcon: Icon(
        icon,
        size: 20,
        color: theme.colorScheme.onSurfaceVariant,
      ),
      filled: true,
      fillColor: theme.colorScheme.surfaceContainerLow,
      contentPadding: const EdgeInsets.symmetric(
        vertical: AppDimensions.paddingM,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        borderSide: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        borderSide: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        borderSide: BorderSide(color: theme.colorScheme.primary, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        borderSide: BorderSide(color: theme.colorScheme.error),
      ),
    );
  }
}
