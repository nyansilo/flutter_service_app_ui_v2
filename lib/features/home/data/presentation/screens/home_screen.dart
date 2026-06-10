import 'package:flutter/material.dart';
import '../../../../../core/constants/app_dimensions.dart';
import '../../../../../core/extensions/build_context_extensions.dart';
import '../../../../notification/presentation/screens/notification_screen.dart';
import '../../../../profile/presentation/screens/profile_dashboard_screen.dart';
import '../../../../search/presentation/screens/search_screen.dart';
import '../../../../service_catalog/presentation/widgets/custom_quote_bottom_sheet.dart';
import '../../../../service_catalog/presentation/widgets/instant_basket_overlay.dart';
import '../shimmers/home_category_discovery_grid_skeleton.dart';
import '../widgets/home_hero_banner.dart';

import '../shimmers/home_hero_slider_skeleton.dart';
import '../shimmers/popular_services_skeleton.dart';
import '../shimmers/recommended_services_skeleton.dart';
import '../widgets/home_category_discovery_grid.dart';
import '../widgets/home_featured_professionals.dart';
import '../widgets/home_header.dart';
import '../widgets/home_popular/home_popular_services.dart';
import '../widgets/home_recommanded/home_recommended_services.dart';
import '../widgets/home_section_header.dart';

class HomeDashboardScreen extends StatefulWidget {
  const HomeDashboardScreen({super.key});

  @override
  State<HomeDashboardScreen> createState() => _HomeDashboardScreenState();
}

class _HomeDashboardScreenState extends State<HomeDashboardScreen> {
  bool _isLoading = true;

  // LIFTED STATE: Basket lives here now
  final List<Map<String, dynamic>> _instantBasket = [];

  @override
  void initState() {
    super.initState();
    _simulateDataLoading();
  }

  /// Simulates an asynchronous network call to demonstrate shimmer layout transition
  void _simulateDataLoading() async {
    await Future.delayed(const Duration(milliseconds: 6000));
    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  // LIFTED LOGIC: Handle booking here
  void _handleBookTap(Map<String, dynamic> item) {
    if (item['isInstant'] as bool) {
      setState(() {
        _instantBasket.add(item);
      });
    } else {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: context.colorScheme.surface,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppDimensions.radiusL),
          ),
        ),
        builder: (context) => CustomQuoteBottomSheet(item: item),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: theme.colorScheme.surface,
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: AppDimensions.maxDashboardWidth,
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    vertical: AppDimensions.paddingM,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // The profile/location header typically renders immediately
                      //const HomeHeader(),
                      HomeHeader(
                        // 1. Pass the required state/data parameters
                        imageUrl:
                            'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100&auto=format&fit=crop&q=80',
                        locationLabel: 'Downtown, NY',
                        notificationCount:
                            4, // Bind to your notifications stream/cubit
                        // 2. Setup your navigation and bottom sheet triggers
                        onProfileTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const ProfileDashboardScreen(),
                            ),
                          );
                        },
                        onLocationTap: () {
                          // Open Location Selector Bottom Sheet
                        },
                        onNotificationTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const NotificationScreen(),
                            ),
                          );
                        },
                        onSearchTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const SearchScreen(),
                            ),
                          );
                        },
                        onFilterTap: () {
                          // Open Filter Bottom Sheet layout directly
                        },
                      ),
                      AppDimensions.gapL,

                      // 1. HERO BANNER SHIMMER CONDITION
                      _isLoading
                          ? const HomeHeroSliderSkeleton()
                          : const HomeHeroSlider(),
                      AppDimensions.gapL,

                      HomeSectionHeader(
                        title: 'Service Categories',
                        onTapAll: () {},
                      ),
                      AppDimensions.gapXS,

                      // 2. CATEGORIES GRID SHIMMER CONDITION
                      _isLoading
                          ? const HomeCategoryDiscoveryGridSkeleton()
                          : const HomeCategoryDiscoveryGrid(),
                      AppDimensions.gapS,

                      HomeSectionHeader(
                        title: 'Featured Professionals',
                        onTapAll: () {},
                      ),
                      AppDimensions.gapM,

                      // 3. FEATURED PROS SHIMMER CONDITION
                      HomeFeaturedProfessionals(),
                      // _isLoading
                      //     ? const HomeFeaturedProfessionalsSkeleton()
                      //     : const HomeFeaturedProfessionals(),
                      AppDimensions.gapXL,

                      HomeSectionHeader(
                        title: 'Recommended for You',
                        onTapAll: () {},
                      ),
                      AppDimensions.gapM,

                      // 4. RECOMMENDED LIST SHIMMER CONDITION
                      _isLoading
                          ? const RecommendedServicesSkeleton()
                          : HomeRecommendedServices(onBookTap: _handleBookTap),
                      AppDimensions.gapS,

                      HomeSectionHeader(
                        title: 'Popular Services',
                        onTapAll: () {},
                      ),
                      AppDimensions.gapM,

                      // 5. POPULAR GRID SHIMMER CONDITION
                      _isLoading
                          ? const PopularServicesSkeleton()
                          : HomePopularServices(onBookTap: _handleBookTap),

                      // Secure structural spacing gap against centered floating bottom navigation structures
                      //AppDimensions.gapXXL,
                      AppDimensions.gapXXXL,
                      //const SizedBox(height: 120),
                    ],
                  ),
                ),
              ),
            ),

            // Layer 2: Fixed Overlay
            if (_instantBasket.isNotEmpty)
              InstantBasketOverlay(
                basketItems: _instantBasket,
                onClearBasket: () => setState(() => _instantBasket.clear()),
              ),
          ],
        ),
      ),
    );
  }
}
