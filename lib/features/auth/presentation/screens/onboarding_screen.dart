// import 'package:flutter/material.dart';

// import '../../core/constants/app_dimensions.dart';

// class OnboardingScreen extends StatefulWidget {
//   const OnboardingScreen({super.key});

//   @override
//   State<OnboardingScreen> createState() => _OnboardingScreenState();
// }

// class _OnboardingScreenState extends State<OnboardingScreen> {
//   final PageController _pageController = PageController();
//   int _currentPage = 0;

//   final List<Map<String, String>> _onboardingData = [
//     {
//       'title': 'Find Trusted Professionals',
//       'subtitle':
//           'Discover top-rated experts for plumbing, cleaning, electrical fixes, and more right in your neighborhood.',
//       'icon': '🧹',
//     },
//     {
//       'title': 'Seamless Scheduling',
//       'subtitle':
//           'Book instantly at an hourly or fixed rate that fits your budget. Choose a time slot convenient for you.',
//       'icon': '📅',
//     },
//     {
//       'title': 'Safe & Insured Work',
//       'subtitle':
//           'Every service profile is fully background-checked and protected by our platform guarantee.',
//       'icon': '🛡️',
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final size = MediaQuery.of(context).size;

//     return Scaffold(
//       backgroundColor: theme.colorScheme.background,
//       body: SafeArea(
//         child: Center(
//           child: ConstrainedBox(
//             constraints: const BoxConstraints(
//               maxWidth: AppDimensions.maxOnboardingWidth,
//             ),
//             child: Column(
//               children: [
//                 Align(
//                   alignment: Alignment.topRight,
//                   child: Padding(
//                     padding: const EdgeInsets.only(
//                       right: AppDimensions.paddingM,
//                       top: AppDimensions.paddingS,
//                     ),
//                     child: TextButton(
//                       onPressed: () =>
//                           Navigator.pushReplacementNamed(context, '/welcome'),
//                       child: const Text('Skip'),
//                     ),
//                   ),
//                 ),
//                 Expanded(
//                   child: PageView.builder(
//                     controller: _pageController,
//                     onPageChanged: (index) =>
//                         setState(() => _currentPage = index),
//                     itemCount: _onboardingData.length,
//                     itemBuilder: (context, index) {
//                       return Padding(
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: AppDimensions.paddingXL,
//                         ),
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Text(
//                               _onboardingData[index]['icon']!,
//                               style: TextStyle(fontSize: size.height * 0.08),
//                             ),
//                             SizedBox(height: size.height * 0.04),
//                             Text(
//                               _onboardingData[index]['title']!,
//                               style: theme.textTheme.headlineMedium?.copyWith(
//                                 fontWeight: FontWeight.bold,
//                               ),
//                               textAlign: TextAlign.center,
//                             ),
//                             AppDimensions.gapM,
//                             Text(
//                               _onboardingData[index]['subtitle']!,
//                               style: theme.textTheme.bodyLarge?.copyWith(
//                                 color: theme.colorScheme.onSurfaceVariant,
//                               ),
//                               textAlign: TextAlign.center,
//                             ),
//                           ],
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.all(AppDimensions.paddingXL),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Row(
//                         children: List.generate(
//                           _onboardingData.length,
//                           (index) => AnimatedContainer(
//                             duration: const Duration(milliseconds: 250),
//                             margin: const EdgeInsets.only(
//                               right: AppDimensions.paddingS,
//                             ),
//                             height: AppDimensions.paddingS,
//                             width: _currentPage == index ? 24.0 : 8.0,
//                             decoration: BoxDecoration(
//                               color: _currentPage == index
//                                   ? theme.colorScheme.primary
//                                   : theme.colorScheme.outlineVariant,
//                               borderRadius: BorderRadius.circular(
//                                 AppDimensions.radiusS,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                       FloatingActionButton.extended(
//                         onPressed: () {
//                           if (_currentPage == _onboardingData.length - 1) {
//                             Navigator.pushReplacementNamed(context, '/welcome');
//                           } else {
//                             _pageController.nextPage(
//                               duration: const Duration(milliseconds: 300),
//                               curve: Curves.easeInOut,
//                             );
//                           }
//                         },
//                         label: Text(
//                           _currentPage == _onboardingData.length - 1
//                               ? 'Get Started'
//                               : 'Next',
//                         ),
//                         icon: const Icon(Icons.arrow_forward),
//                       ),
//                     ],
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

// Core Extensions & Constants
import '../../../../core/extensions/build_context_extensions.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/animation_constants.dart';

// Core Atomic UI Components
import '../../../../core/widgets/app_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> _onboardingData = [
    {
      'title': 'Find Trusted Professionals',
      'subtitle':
          'Discover top-rated experts for plumbing, cleaning, electrical fixes, and more right in your neighborhood.',
      'icon': '🧹',
    },
    {
      'title': 'Seamless Scheduling',
      'subtitle':
          'Book instantly at an hourly or fixed rate that fits your budget. Choose a time slot convenient for you.',
      'icon': '📅',
    },
    {
      'title': 'Safe & Insured Work',
      'subtitle':
          'Every service profile is fully background-checked and protected by our platform guarantee.',
      'icon': '🛡️',
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isLastPage = _currentPage == _onboardingData.length - 1;

    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppDimensions.maxOnboardingWidth,
            ),
            child: Column(
              children: [
                // Top Skip Button Setup
                Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: const EdgeInsets.only(
                      right: AppDimensions.paddingM,
                      top: AppDimensions.paddingS,
                    ),
                    child: TextButton(
                      onPressed: () =>
                          Navigator.pushReplacementNamed(context, '/welcome'),
                      child: Text(
                        'Skip',
                        style: TextStyle(
                          color: context.colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),

                // Onboarding Carousel Viewport
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    onPageChanged: (index) =>
                        setState(() => _currentPage = index),
                    itemCount: _onboardingData.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppDimensions.paddingXL,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              _onboardingData[index]['icon']!,
                              style: TextStyle(
                                fontSize: context.screenHeight * 0.08,
                              ),
                            ),
                            SizedBox(height: context.screenHeight * 0.04),
                            Text(
                              _onboardingData[index]['title']!,
                              style: context.textTheme.headlineMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            AppDimensions.gapM,
                            Text(
                              _onboardingData[index]['subtitle']!,
                              style: context.textTheme.bodyLarge?.copyWith(
                                color: context.colorScheme.onSurfaceVariant,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                // Bottom Navigation Control Row (Maintained Layout)
                Padding(
                  padding: const EdgeInsets.all(AppDimensions.paddingXL),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Active/Inactive Page Indicator Dots
                      Row(
                        children: List.generate(
                          _onboardingData.length,
                          (index) => AnimatedContainer(
                            duration: AnimationConstants.durationFast,
                            curve: AnimationConstants.curveDefaultEntrance,
                            margin: const EdgeInsets.only(
                              right: AppDimensions.paddingS,
                            ),
                            height: AppDimensions.paddingS,
                            width: _currentPage == index
                                ? AppDimensions.size24
                                : AppDimensions.size8,
                            decoration: BoxDecoration(
                              color: _currentPage == index
                                  ? context.colorScheme.primary
                                  : context.colorScheme.outlineVariant,
                              borderRadius: BorderRadius.circular(
                                AppDimensions.radiusS,
                              ),
                            ),
                          ),
                        ),
                      ),

                      // Bounded Action Execution Target Component
                      // Bounded Action Execution Target Component
                      SizedBox(
                        // Clean fix: Using a straight layout double literal instead of the invalid constructor
                        width: isLastPage ? 165.0 : AppDimensions.size110,
                        child: AppButton(
                          text: isLastPage ? 'Get Started' : 'Next',
                          icon: Icons.arrow_forward_rounded,
                          onPressed: () {
                            if (isLastPage) {
                              Navigator.pushReplacementNamed(
                                context,
                                '/welcome',
                              );
                            } else {
                              _pageController.nextPage(
                                duration: AnimationConstants.durationFast,
                                curve: AnimationConstants.curveDefaultEntrance,
                              );
                            }
                          },
                        ),
                      ),
                    ],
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
