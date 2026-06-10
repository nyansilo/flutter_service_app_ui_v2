// import 'package:flutter/material.dart';
// import '../../../../core/constants/app_dimensions.dart';
// import '../widgets/setting/settings_navigation_tile.dart';
// import '../widgets/setting/settings_section_card.dart';
// import '../widgets/setting/settings_toggle_tile.dart';
// import 'app_language_screen.dart';
// import '../../../auth/presentation/screens/change_password_screen.dart';
// import 'system_permissions_screen.dart';

// class SettingScreen extends StatefulWidget {
//   const SettingScreen({super.key});

//   @override
//   State<SettingScreen> createState() => _SettingScreenState();
// }

// class _SettingScreenState extends State<SettingScreen> {
//   // App setting states
//   bool _pushNotifications = true;
//   bool _biometricAuth = false;
//   bool _darkMode = false;

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Scaffold(
//       backgroundColor: theme.colorScheme.surface,
//       appBar: AppBar(
//         title: const Text('Settings'),
//         backgroundColor: theme.colorScheme.surface,
//         elevation: 0,
//         centerTitle: true,
//       ),
//       body: SafeArea(
//         child: Center(
//           child: ConstrainedBox(
//             constraints: const BoxConstraints(
//               maxWidth: AppDimensions.maxDashboardWidth,
//             ),
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.all(AppDimensions.paddingM),
//               child: Column(
//                 children: [
//                   // SECTION 1: PREFERENCES
//                   SettingsSectionCard(
//                     title: 'App Preferences',
//                     children: [
//                       SettingsToggleTile(
//                         icon: Icons.notifications_active_rounded,
//                         title: 'Push Notifications',
//                         subtitle:
//                             'Instant alerts on dispatch, arrivals, and deals',
//                         value: _pushNotifications,
//                         onChanged: (val) =>
//                             setState(() => _pushNotifications = val),
//                       ),
//                       SettingsToggleTile(
//                         icon: Icons.dark_mode_rounded,
//                         title: 'Dark Theme Mode',
//                         subtitle:
//                             'Optimize display interface for night viewing',
//                         value: _darkMode,
//                         onChanged: (val) => setState(() => _darkMode = val),
//                       ),
//                       SettingsNavigationTile(
//                         icon: Icons.translate_rounded,
//                         title: 'App Language',
//                         subtitle: 'English (US)',
//                         onTap: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (context) => const AppLanguageScreen(),
//                             ),
//                           );
//                         },
//                       ),
//                     ],
//                   ),

//                   AppDimensions.gapL,

//                   // SECTION 2: PRIVACY & SYSTEM PROTECTION
//                   SettingsSectionCard(
//                     title: 'Security & Privacy',
//                     children: [
//                       SettingsNavigationTile(
//                         icon: Icons.lock_outline_rounded,
//                         title: 'Change Password',
//                         subtitle:
//                             'Manage access keys update configuration parameters',
//                         onTap: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (context) =>
//                                   const ChangePasswordScreen(),
//                             ),
//                           );
//                         },
//                       ),
//                       SettingsToggleTile(
//                         icon: Icons.fingerprint_rounded,
//                         title: 'Biometric Security lock',
//                         subtitle:
//                             'Unlock with quick biometric fingerprint access authentication',
//                         value: _biometricAuth,
//                         onChanged: (val) =>
//                             setState(() => _biometricAuth = val),
//                       ),
//                       SettingsNavigationTile(
//                         icon: Icons.privacy_tip_outlined,
//                         title: 'System Data Permissions',
//                         subtitle:
//                             'Control background location tracking or camera access properties',
//                         onTap: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (context) =>
//                                   const SystemPermissionsScreen(),
//                             ),
//                           );
//                         },
//                       ),
//                     ],
//                   ),

//                   AppDimensions.gapL,

//                   // SECTION 3: SYSTEM EXIT MANAGEMENT SYSTEM (DANGER ZONE)
//                   SettingsSectionCard(
//                     title: 'Account Actions',
//                     children: [
//                       SettingsNavigationTile(
//                         icon: Icons.logout_rounded,
//                         title: 'Sign Out Account',
//                         subtitle:
//                             'Securely close active customer login context session tokens',
//                         onTap: () {
//                           // Invoke auth session clear logic
//                         },
//                       ),
//                       SettingsNavigationTile(
//                         icon: Icons.delete_forever_rounded,
//                         title: 'Delete Customer Profile permanently',
//                         subtitle:
//                             'Wipe user record tables, active ledger tokens, and data fields',
//                         isDestructiveColor: theme.colorScheme.error,
//                         onTap: () {
//                           // Invoke alert dialog for account deletion validation blocks
//                         },
//                       ),
//                     ],
//                   ),

//                   AppDimensions.gapXXL,
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/extensions/build_context_extensions.dart'; // Imported context layer shortcuts
import '../../../auth/presentation/screens/change_password_screen.dart';
import '../widgets/setting/settings_navigation_tile.dart';
import '../widgets/setting/settings_section_card.dart';
import '../widgets/setting/settings_toggle_tile.dart';
import 'app_language_screen.dart';
import 'system_permissions_screen.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  // App setting states
  bool _pushNotifications = true;
  bool _biometricAuth = false;
  bool _darkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colorScheme.surface,
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: context.colorScheme.surface,
        elevation: 0,
        centerTitle: true,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppDimensions.maxDashboardWidth,
            ),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppDimensions.paddingM),
              child: Column(
                children: [
                  // SECTION 1: PREFERENCES
                  SettingsSectionCard(
                    title: 'App Preferences',
                    children: [
                      SettingsToggleTile(
                        icon: Icons.notifications_active_rounded,
                        title: 'Push Notifications',
                        subtitle:
                            'Instant alerts on dispatch, arrivals, and deals',
                        value: _pushNotifications,
                        onChanged: (val) =>
                            setState(() => _pushNotifications = val),
                      ),
                      SettingsToggleTile(
                        icon: Icons.dark_mode_rounded,
                        title: 'Dark Theme Mode',
                        subtitle:
                            'Optimize display interface for night viewing',
                        value: _darkMode,
                        onChanged: (val) => setState(() => _darkMode = val),
                      ),
                      SettingsNavigationTile(
                        icon: Icons.translate_rounded,
                        title: 'App Language',
                        subtitle: 'English (US)',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const AppLanguageScreen(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),

                  AppDimensions.gapL,

                  // SECTION 2: PRIVACY & SYSTEM PROTECTION
                  SettingsSectionCard(
                    title: 'Security & Privacy',
                    children: [
                      SettingsNavigationTile(
                        icon: Icons.lock_outline_rounded,
                        title: 'Change Password',
                        subtitle:
                            'Manage access keys update configuration parameters',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const ChangePasswordScreen(),
                            ),
                          );
                        },
                      ),
                      SettingsToggleTile(
                        icon: Icons.fingerprint_rounded,
                        title: 'Biometric Security lock',
                        subtitle:
                            'Unlock with quick biometric fingerprint access authentication',
                        value: _biometricAuth,
                        onChanged: (val) =>
                            setState(() => _biometricAuth = val),
                      ),
                      SettingsNavigationTile(
                        icon: Icons.privacy_tip_outlined,
                        title: 'System Data Permissions',
                        subtitle:
                            'Control background location tracking or camera access properties',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const SystemPermissionsScreen(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),

                  AppDimensions.gapL,

                  // SECTION 3: SYSTEM EXIT MANAGEMENT SYSTEM (DANGER ZONE)
                  SettingsSectionCard(
                    title: 'Account Actions',
                    children: [
                      SettingsNavigationTile(
                        icon: Icons.logout_rounded,
                        title: 'Sign Out Account',
                        subtitle:
                            'Securely close active customer login context session tokens',
                        onTap: () {
                          // Invoke auth session clear logic
                        },
                      ),
                      SettingsNavigationTile(
                        icon: Icons.delete_forever_rounded,
                        title: 'Delete Customer Profile permanently',
                        subtitle:
                            'Wipe user record tables, active ledger tokens, and data fields',
                        isDestructiveColor: context.colorScheme.error,
                        onTap: () {
                          // Invoke alert dialog for account deletion validation blocks
                        },
                      ),
                    ],
                  ),

                  AppDimensions.gapXXL,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
