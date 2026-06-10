import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../booking/presentation/screens/bookings_dashbord_screen.dart';
import '../../../chat/presentation/screens/chat_room_dashboard_screen.dart';
import '../../../home/data/presentation/screens/home_screen.dart';
import '../../../profile/presentation/screens/profile_dashboard_screen.dart';
import '../widgets/navigation_tab_item.dart';
import '../widgets/quick_request_bottom_sheet.dart';

class MainLayoutScreen extends StatefulWidget {
  const MainLayoutScreen({super.key});

  @override
  State<MainLayoutScreen> createState() => _MainLayoutScreenState();
}

class _MainLayoutScreenState extends State<MainLayoutScreen> {
  int _currentTab = 0;

  final List<Widget> _screens = [
    const HomeDashboardScreen(),
    const BookingDashboardScreen(),
    const ChatRoomDashboardScreen(),
    const ProfileDashboardScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppDimensions.maxDashboardWidth,
          ),
          child: IndexedStack(index: _currentTab, children: _screens),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // 2. Trigger the contextual action hub modal sheet
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (context) => const QuickRequestBottomSheet(),
          );
        },
        elevation: 3,
        shape: const CircleBorder(),
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: theme.colorScheme.onPrimary,
        child: const Icon(Icons.add, size: AppDimensions.fabIconSize),
      ),
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: AppDimensions.fabNotchMargin,
        clipBehavior: Clip.antiAlias,
        padding: EdgeInsets.zero,
        child: Container(
          height: AppDimensions.bottomNavBarHeight,
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainer,
            border: Border(
              top: BorderSide(
                color: theme.colorScheme.outlineVariant,
                width: AppDimensions.navBorderThin,
              ),
            ),
          ),
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                NavigationTabItem(
                  icon: Icons.grid_view_rounded,
                  activeIcon: Icons.grid_view_rounded,
                  label: 'Home',
                  isSelected: _currentTab == 0,
                  onTap: () => setState(() => _currentTab = 0),
                ),
                NavigationTabItem(
                  icon: Icons.calendar_today_outlined,
                  activeIcon: Icons.calendar_today_rounded,
                  label: 'Bookings',
                  isSelected: _currentTab == 1,
                  onTap: () => setState(() => _currentTab = 1),
                ),

                // Fixed geometric structural spacer mapping around the FAB cutout
                const SizedBox(width: AppDimensions.fabClearanceWidth),

                NavigationTabItem(
                  icon: Icons.chat_bubble_outline_rounded,
                  activeIcon: Icons.chat_bubble_rounded,
                  label: 'Messages',
                  isSelected: _currentTab == 2,
                  onTap: () => setState(() => _currentTab = 2),
                ),
                NavigationTabItem(
                  icon: Icons.person_outline_rounded,
                  activeIcon: Icons.person_rounded,
                  label: 'Profile',
                  isSelected: _currentTab == 3,
                  onTap: () => setState(() => _currentTab = 3),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
