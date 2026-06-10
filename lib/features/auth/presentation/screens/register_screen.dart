import 'package:flutter/material.dart';

// Core Extensions & Constants
import '../../../../core/extensions/build_context_extensions.dart';
import '../../../../core/constants/app_dimensions.dart';

// Core Atomic UI Components
import '../../../../core/widgets/brand_logo.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/app_button.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  // Independent visibility state variables for both fields
  bool _isPasswordObscured = true;
  bool _isConfirmPasswordObscured = true;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // Automatically collapses the system keyboard when clicking on empty background elements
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
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.paddingL,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 1. BRAND LOGO: Located right here at the top of your form tree
                    const BrandLogo(),
                    AppDimensions.gapXL,

                    // Screen Heading
                    Center(
                      child: Text(
                        'Create Account',
                        style: context.textTheme.headlineLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    AppDimensions.gapS,
                    Center(
                      child: Text(
                        'Join us to book premium home solutions instantly.',
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: context.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                    AppDimensions.gapXL,

                    // Registration Input Form
                    AppTextField(
                      label: 'Full Name',
                      hintText: 'John Doe',
                      prefixIcon: const Icon(Icons.person_outline),
                    ),
                    AppDimensions.gapM,
                    AppTextField(
                      label: 'Email Address',
                      hintText: 'name@example.com',
                      prefixIcon: const Icon(Icons.email_outlined),
                      keyboardType: TextInputType.emailAddress,
                    ),
                    AppDimensions.gapM,

                    // 2. PASSWORD FIELD WITH INDEPENDENT VISIBILITY TOGGLE
                    AppTextField(
                      label: 'Password',
                      hintText: 'Create strong password',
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

                    // 3. CONFIRM PASSWORD FIELD WITH INDEPENDENT VISIBILITY TOGGLE
                    AppTextField(
                      label: 'Confirm Password',
                      hintText: 'Repeat your password',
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

                    // Submission Execution Target Button
                    AppButton(
                      text: 'Register Account',
                      onPressed: () => Navigator.pushNamed(context, '/otp'),
                    ),
                    AppDimensions.gapL,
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
