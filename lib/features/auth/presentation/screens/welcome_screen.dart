import 'package:flutter/material.dart';

// Core Extensions & Constants
import '../../../../core/extensions/build_context_extensions.dart';
import '../../../../core/constants/app_dimensions.dart';

// Core Atomic UI Components
import '../../../../core/widgets/brand_logo.dart';
import '../../../../core/widgets/app_button.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppDimensions.maxFormContentWidth,
            ),
            child: Padding(
              padding: const EdgeInsets.all(AppDimensions.paddingL),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(),
                  const BrandLogo(),
                  AppDimensions.gapXL,

                  // Decorative Brand Feature Badge
                  Container(
                    padding: const EdgeInsets.all(AppDimensions.paddingL),
                    decoration: BoxDecoration(
                      color: context.colorScheme.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusXXL,
                      ),
                      border: Border.all(
                        color: context.colorScheme.outlineVariant,
                      ),
                    ),
                    child: Icon(
                      Icons.bolt_rounded,
                      size: AppDimensions
                          .size48, // Updated: Replaced hardcoded 48 with your design token
                      color: context.colorScheme.primary,
                    ),
                  ),
                  AppDimensions.gapXL,

                  // Typography Header & Description Block
                  Text(
                    'Welcome to Servico',
                    style: context.textTheme.headlineLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  AppDimensions.gapM,
                  Text(
                    'Your premium on-demand marketplace for trusted local home services.',
                    textAlign: TextAlign.center,
                    style: context.textTheme.bodyLarge?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const Spacer(),

                  // Primary Action Button Target
                  AppButton(
                    text: 'Login to Account',
                    onPressed: () => Navigator.pushNamed(context, '/login'),
                  ),
                  AppDimensions.gapM,

                  // Secondary Action Button Target
                  AppButton(
                    text: 'Create New Account',
                    isSecondary: true,
                    onPressed: () => Navigator.pushNamed(context, '/register'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
