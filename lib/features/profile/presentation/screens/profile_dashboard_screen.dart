import 'package:flutter/material.dart';
import 'package:service_customer_ui_v2/features/favorite/presentation/screens/favorite_list_screen.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/extensions/build_context_extensions.dart';

// Real UI Components
import '../widgets/profile_header.dart';
import '../widgets/profile_menu_item.dart';
import '../widgets/profile_promo_card.dart';
import '../widgets/profile_quick_actions.dart';
import '../widgets/profile_section_wrapper.dart';

// Skeleton Placeholder Components
import '../widgets/shimmers/profile_header_skeleton.dart';
import '../widgets/shimmers/profile_promo_card_skeleton.dart';
import '../widgets/shimmers/profile_quick_actions_skeleton.dart';
import '../widgets/shimmers/profile_section_skeleton.dart';

// Other Screen Targets
import '../../../address/presentation/screens/saved_address_screen.dart';
import '../../../booking/presentation/screens/booking_history_screen.dart';
import '../../../payment/presentation/screens/saved_payment_methods_screen.dart';
import '../../../review/presentation/screens/all_reviews_screen.dart';
import '../../../reward/presentation/screens/rewards_screen.dart';
import '../../../setting/presentation/screens/setting_screen.dart';
import '../../../support/presentation/screens/help_center_screen.dart';
import '../../../support/presentation/screens/legal_terms_screen.dart';
import '../../../support/presentation/screens/safety_insurance_screen.dart';
import '../../../wallet/presentation/screens/wallet_dashboard_screen.dart';

import 'edit_profile_screen.dart';

class ProfileDashboardScreen extends StatefulWidget {
  const ProfileDashboardScreen({super.key});

  @override
  State<ProfileDashboardScreen> createState() => _ProfileDashboardScreenState();
}

class _ProfileDashboardScreenState extends State<ProfileDashboardScreen> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _simulateDataLoading();
  }

  /// Simulates an asynchronous network call to demonstrate shimmer layout transition
  void _simulateDataLoading() async {
    await Future.delayed(const Duration(milliseconds: 3000));
    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: context.colorScheme.surface,
      appBar: AppBar(
        title: const Text('Account'),
        backgroundColor: context.colorScheme.surface,
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              Icons.settings_outlined,
              color: context.colorScheme.onSurface,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingScreen()),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppDimensions.maxDashboardWidth,
            ),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppDimensions.paddingM),
              // Disable scrolling while loading to keep the animation clean
              physics: _isLoading
                  ? const NeverScrollableScrollPhysics()
                  : const BouncingScrollPhysics(),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 350),
                switchInCurve: Curves.easeInOut,
                switchOutCurve: Curves.easeInOut,
                child: _isLoading
                    ? _buildSkeletonLayout()
                    : _buildContentLayout(context),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Houses the full structural shimmer matching layout blueprints
  Widget _buildSkeletonLayout() {
    return const Column(
      key: ValueKey('skeleton_layout_view'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ProfileHeaderSkeleton(),
        AppDimensions.gapM,
        ProfileQuickActionsSkeleton(),
        AppDimensions.gapL,
        ProfileSectionSkeleton(titleWidth: AppDimensions.size80, itemCount: 3),
        AppDimensions.gapL,
        ProfileSectionSkeleton(titleWidth: AppDimensions.size110, itemCount: 2),
        AppDimensions.gapL,
        ProfilePromoCardSkeleton(),
        AppDimensions.gapL,
        ProfileSectionSkeleton(titleWidth: AppDimensions.size56, itemCount: 3),
        AppDimensions.gapXXL,
      ],
    );
  }

  /// Houses the concrete loaded user data interactive state elements
  Widget _buildContentLayout(BuildContext context) {
    return Column(
      key: const ValueKey('content_layout_view'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. DYNAMIC IDENTITY SUMMARY MODULE
        ProfileHeader(
          name: 'Daniel George',
          phone: '+255 754 000 000',
          imageUrl:
              'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150&auto=format&fit=crop&q=80',
          loyaltyTier: 'Gold Member',
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const EditProfileScreen(),
              ),
            );
          },
        ),
        AppDimensions.gapM,

        // 2. TRANSACTIONAL HUB METRIC SHORTCUTS
        ProfileQuickActions(
          activeBookingsCount: 1,
          walletBalance: 'TSh 45,000',
          rewardPoints: 320,
          onBookingsTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const BookingHistoryScreen(),
              ),
            );
          },
          onWalletTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const WalletDashboardScreen(),
              ),
            );
          },
          onRewardsTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const RewardsScreen()),
            );
          },
        ),
        AppDimensions.gapL,

        // 3. CORE CONSUMER TRANSACTIONAL OPTIONS GROUP
        ProfileSectionWrapper(
          title: 'My Activity',
          children: [
            ProfileMenuItem(
              icon: Icons.history_toggle_off_rounded,
              title: 'All Booking History',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const BookingHistoryScreen(),
                  ),
                );
              },
            ),
            ProfileMenuItem(
              icon: Icons.favorite_border_rounded,
              title: 'Favorites Providers',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const FavoriteListScreen(),
                  ),
                );
              },
            ),
            ProfileMenuItem(
              icon: Icons.rate_review_rounded,
              title: 'My Reviews & Ratings',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AllReviewsScreen(),
                  ),
                );
              },
            ),
          ],
        ),
        AppDimensions.gapL,

        // 4. DISPATCH MANAGEMENT INFRASTRUCTURE
        ProfileSectionWrapper(
          title: 'Logistics Details',
          children: [
            ProfileMenuItem(
              icon: Icons.map_rounded,
              title: 'Manage Saved Addresses',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SavedAddressScreen(),
                  ),
                );
              },
            ),
            ProfileMenuItem(
              icon: Icons.payment_rounded,
              title: 'Saved Cards & Payment Methods',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SavedPaymentMethodsScreen(),
                  ),
                );
              },
            ),
          ],
        ),
        AppDimensions.gapL,

        // 5. ECOSYSTEM EXPANSION CALL-TO-ACTION
        const ProfilePromoCard(),
        AppDimensions.gapL,

        // 6. CRISIS SUPPORT MANAGEMENT CHANNEL
        ProfileSectionWrapper(
          title: 'Support',
          children: [
            ProfileMenuItem(
              icon: Icons.help_outline_rounded,
              title: 'Help Center & Chat Support',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const HelpCenterScreen(),
                  ),
                );
              },
            ),
            ProfileMenuItem(
              icon: Icons.shield_rounded,
              title: 'Ecosystem Safety & Insurance Assurance',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SafetyInsuranceScreen(),
                  ),
                );
              },
            ),
            ProfileMenuItem(
              icon: Icons.info_outline_rounded,
              title: 'Legal & Terms of Service',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const LegalTermsScreen(),
                  ),
                );
              },
            ),
          ],
        ),
        AppDimensions.gapXXL,
      ],
    );
  }
}

/// Fallback preview wrapper used for unlinked navigation screens
class SampleScreenPlaceholder extends StatelessWidget {
  final String title;
  const SampleScreenPlaceholder({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: const Center(child: Text('Screen Content Placeholder')),
    );
  }
}
