import 'package:flutter/material.dart';

// Core Extensions & Constants
import '../../../../core/extensions/build_context_extensions.dart';
import '../../../../core/constants/app_dimensions.dart';

// Core Atomic Atomic UI Components
import '../../../../core/widgets/brand_logo.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/social_login_buttons.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // Automatically dismisses the system soft keyboard when clicking on empty background layout spaces
      onTap: () => context.unfocusKeyboard(),
      child: Scaffold(
        backgroundColor: context.colorScheme.surface,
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

                    // Header Section
                    Center(
                      child: Text(
                        'Welcome Back!',
                        style: context.textTheme.headlineLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    AppDimensions.gapS,
                    Text(
                      'Sign in to access your dashboard and active bookings.',
                      style: context.textTheme.bodyMedium?.copyWith(
                        color: context.colorScheme.onSurfaceVariant,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    AppDimensions.gapXL,

                    // Input Form Fields
                    AppTextField(
                      label: 'Email Address',
                      hintText: 'name@example.com',
                      prefixIcon: const Icon(Icons.email_outlined),
                      keyboardType: TextInputType.emailAddress,
                    ),
                    AppDimensions.gapM,
                    AppTextField(
                      label: 'Password',
                      hintText: 'Enter your password',
                      prefixIcon: const Icon(Icons.lock_outline),
                      obscureText: true,
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.visibility_off),
                        onPressed: () {},
                      ),
                    ),

                    // Forgot Password Anchor
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () =>
                            Navigator.pushNamed(context, '/forgot-password'),
                        child: const Text('Forgot Password?'),
                      ),
                    ),
                    AppDimensions.gapL,

                    // Primary Core Action Submission Control Button
                    AppButton(
                      text: 'Sign In',
                      onPressed: () {
                        Navigator.pushReplacementNamed(context, '/dashboard');
                      },
                    ),
                    AppDimensions.gapXL,

                    // Divider Segment Layout Matrix
                    Row(
                      children: [
                        Expanded(
                          child: Divider(
                            color: context.colorScheme.outlineVariant,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppDimensions.paddingM,
                          ),
                          child: Text(
                            'Or sign in with',
                            style: context.textTheme.labelMedium?.copyWith(
                              color: context.colorScheme.outline,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Divider(
                            color: context.colorScheme.outlineVariant,
                          ),
                        ),
                      ],
                    ),
                    AppDimensions.gapL,

                    // Alternative Auth Providers Ecosystem Matrix
                    SocialLoginButtons(
                      onGoogleTap: () {},
                      onAppleTap: () {},
                      onFacebookTap: () {},
                    ),
                    AppDimensions.gapXL,

                    // Bottom Sign Up Switch Routing Anchor
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have an account?",
                          style: TextStyle(
                            color: context.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        TextButton(
                          onPressed: () =>
                              Navigator.pushNamed(context, '/register'),
                          child: const Text('Register'),
                        ),
                      ],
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
