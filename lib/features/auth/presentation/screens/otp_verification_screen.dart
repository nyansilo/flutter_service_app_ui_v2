import 'package:flutter/material.dart';

// Core Extensions & Constants
import '../../../../core/extensions/build_context_extensions.dart';
import '../../../../core/constants/app_dimensions.dart';

// Core Atomic UI Components
import '../../../../core/widgets/brand_logo.dart';
import '../../../../core/widgets/app_button.dart';

class OtpVerificationScreen extends StatelessWidget {
  const OtpVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // Cleanly dismisses focus and collapses the keyboard when tapping empty layout space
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

                    // Header Segment
                    Center(
                      child: Text(
                        'Verify OTP',
                        style: context.textTheme.headlineLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    AppDimensions.gapS,
                    Center(
                      child: Text(
                        'We sent a 4-digit code to your system terminal. Enter it below.',
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: context.colorScheme.onSurfaceVariant,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    AppDimensions.gapXXL,

                    // Symmetrical 4-Digit Inline Code Input Grid
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: List.generate(
                        4,
                        (index) => SizedBox(
                          width: AppDimensions
                              .size64, // Updated: Exchanged hardcoded 64 for design token
                          child: TextField(
                            textAlign: TextAlign.center,
                            keyboardType: TextInputType.number,
                            maxLength: 1,
                            style: context.textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                            decoration: InputDecoration(
                              counterText: "",
                              filled: true,
                              fillColor:
                                  context.colorScheme.surfaceContainerLow,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  AppDimensions.radiusL,
                                ),
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  AppDimensions.radiusL,
                                ),
                                borderSide: BorderSide(
                                  color: context.colorScheme.primary,
                                  width: AppDimensions
                                      .borderWidthThick, // Tokenized border layout thickness
                                ),
                              ),
                            ),
                            onChanged: (value) {
                              // Auto-advance behavior steps through fields fluidly
                              if (value.length == 1 && index < 3) {
                                FocusScope.of(context).nextFocus();
                              } else if (value.isEmpty && index > 0) {
                                FocusScope.of(context).previousFocus();
                              }
                            },
                          ),
                        ),
                      ),
                    ),
                    AppDimensions.gapXXL,

                    // Atomic Custom Submission Execution Button
                    AppButton(
                      text: 'Verify Code',
                      onPressed: () {
                        Navigator.pushNamed(context, '/reset-password');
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
