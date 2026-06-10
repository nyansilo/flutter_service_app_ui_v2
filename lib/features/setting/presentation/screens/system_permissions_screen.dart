import 'package:flutter/material.dart';
import '../../../../core/constants/app_dimensions.dart';

import '../widgets/system_permission/permission_toggle_tile.dart';

class SystemPermissionsScreen extends StatefulWidget {
  const SystemPermissionsScreen({super.key});

  @override
  State<SystemPermissionsScreen> createState() =>
      _SystemPermissionsScreenState();
}

class _SystemPermissionsScreenState extends State<SystemPermissionsScreen> {
  // Application permission state flags
  bool _locationGranted = true;
  bool _notificationsGranted = true;
  bool _cameraGranted = false;
  bool _storageGranted = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: theme.colorScheme.surface,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Data & Permissions',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppDimensions.maxDashboardWidth,
            ),
            child: ListView(
              padding: const EdgeInsets.all(AppDimensions.paddingM),
              children: [
                // Informative Data Security Summary Top Banner
                Container(
                  padding: const EdgeInsets.all(AppDimensions.paddingM),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primaryContainer.withValues(
                      alpha: 0.15,
                    ),
                    borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.shield_outlined,
                        color: theme.colorScheme.primary,
                      ),
                      AppDimensions.gapM,
                      Expanded(
                        child: Text(
                          'Control which device diagnostic channels and hardware tools our system parameters are authorized to interact with.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onPrimaryContainer,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                AppDimensions.gapL,

                // Permission Matrix Modules Checklist Block
                PermissionToggleTile(
                  title: 'Location Services',
                  description:
                      'Allows providers to locate your coordinates precisely for optimized route routing matches during service arrival tracking.',
                  icon: Icons.location_on_outlined,
                  isEnabled: _locationGranted,
                  onChanged: (val) => setState(() => _locationGranted = val),
                ),
                AppDimensions.gapM,

                PermissionToggleTile(
                  title: 'Push Notifications',
                  description:
                      'Receive real-time transactional alert dispatches regarding status updates, confirmations, and technician assignment updates.',
                  icon: Icons.notifications_none_rounded,
                  isEnabled: _notificationsGranted,
                  onChanged: (val) =>
                      setState(() => _notificationsGranted = val),
                ),
                AppDimensions.gapM,

                PermissionToggleTile(
                  title: 'Camera Access',
                  description:
                      'Used to upload on-site context reference captures or scan QR confirmation tickets during service completions.',
                  icon: Icons.camera_alt_outlined,
                  isEnabled: _cameraGranted,
                  onChanged: (val) => setState(() => _cameraGranted = val),
                ),
                AppDimensions.gapM,

                PermissionToggleTile(
                  title: 'Storage & Media',
                  description:
                      'Enables caching configurations, storing PDF invoice printouts locally, and picking existing system image attachments.',
                  icon: Icons.folder_open_rounded,
                  isEnabled: _storageGranted,
                  onChanged: (val) => setState(() => _storageGranted = val),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
