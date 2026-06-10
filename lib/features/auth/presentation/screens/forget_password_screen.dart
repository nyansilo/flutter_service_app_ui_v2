import 'package:flutter/material.dart';

// Core Extensions & Constants
import '../../../../core/extensions/build_context_extensions.dart';
import '../../../../core/constants/app_dimensions.dart';

// Core Atomic UI Components
import '../../../../core/widgets/brand_logo.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/app_button.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // Drops focus and automatically collapses the soft keyboard when tapping empty background fields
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

                    // Central Heading Segment
                    Center(
                      child: Text(
                        'Reset Password',
                        style: context.textTheme.headlineLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    AppDimensions.gapS,
                    Text(
                      'Enter your registered email address below to receive password recovery verification details.',
                      style: context.textTheme.bodyMedium?.copyWith(
                        color: context.colorScheme.onSurfaceVariant,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    AppDimensions.gapXXL,

                    // Unified Atomic Email Input Field
                    AppTextField(
                      label: 'Email Address',
                      hintText: 'name@example.com',
                      prefixIcon: const Icon(Icons.email_outlined),
                      keyboardType: TextInputType.emailAddress,
                    ),
                    AppDimensions.gapXL,

                    // Unified Atomic Core Verification Submission Button
                    AppButton(
                      text: 'Send Verification Link',
                      onPressed: () => Navigator.pushNamed(context, '/otp'),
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
