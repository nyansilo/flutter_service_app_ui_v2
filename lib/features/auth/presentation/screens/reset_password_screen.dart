import 'package:flutter/material.dart';

// Core Extensions & Constants
import '../../../../core/extensions/build_context_extensions.dart';
import '../../../../core/constants/app_dimensions.dart';

// Core Atomic UI Components
import '../../../../core/widgets/brand_logo.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/app_button.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  // Independent layout flags for toggling field masking
  bool _isPasswordObscured = true;
  bool _isConfirmPasswordObscured = true;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // Automatically dismisses and collapses the soft keyboard when tapping empty spaces
      onTap: () => context.unfocusKeyboard(),
      child: Scaffold(
        backgroundColor: context.colorScheme.surface,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          iconTheme: IconThemeData(color: context.colorScheme.onSurface),
        ),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppDimensions.maxFormContentWidth,
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppDimensions.paddingL),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const BrandLogo(),
                    AppDimensions.gapXL,

                    // Header Matrix
                    Center(
                      child: Text(
                        'New Password',
                        style: context.textTheme.headlineLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    AppDimensions.gapS,
                    Center(
                      child: Text(
                        'Create a fresh, unique password to secure your account updates.',
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: context.colorScheme.onSurfaceVariant,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    AppDimensions.gapXXL,

                    // New Password Input Form Control
                    AppTextField(
                      label: 'New Password',
                      hintText: 'Min 8 characters',
                      prefixIcon: const Icon(Icons.lock_outline),
                      obscureText: true,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _isPasswordObscured
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                        ),
                        onPressed: () {
                          setState(() {
                            _isPasswordObscured = !_isPasswordObscured;
                          });
                        },
                      ),
                    ),
                    AppDimensions.gapM,

                    // Confirm Password Input Form Control
                    AppTextField(
                      label: 'Confirm New Password',
                      hintText: 'Repeat password securely',
                      prefixIcon: const Icon(Icons.lock_clock_outlined),
                      obscureText: true,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _isConfirmPasswordObscured
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                        ),
                        onPressed: () {
                          setState(() {
                            _isConfirmPasswordObscured =
                                !_isConfirmPasswordObscured;
                          });
                        },
                      ),
                    ),
                    AppDimensions.gapXL,

                    // Atomic Custom Core Submission Action
                    AppButton(
                      text: 'Update & Sign In',
                      onPressed: () {
                        context.unfocusKeyboard();

                        // This clears EVERYTHING on the stack and drops them clean onto a fresh Login screen
                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          '/login',
                          (route) =>
                              false, // passing false kills all previous history safely
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
