import 'package:flutter/material.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/extensions/build_context_extensions.dart';

class ProfileQuickActions extends StatelessWidget {
  final int activeBookingsCount;
  final String walletBalance;
  final int rewardPoints;
  final VoidCallback? onBookingsTap;
  final VoidCallback? onWalletTap;
  final VoidCallback? onRewardsTap;

  const ProfileQuickActions({
    super.key,
    required this.activeBookingsCount,
    required this.walletBalance,
    required this.rewardPoints,
    this.onBookingsTap,
    this.onWalletTap,
    this.onRewardsTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _buildActionItem(
          context: context,
          icon: Icons.assignment_rounded,
          label: 'Bookings',
          value: activeBookingsCount > 0
              ? '$activeBookingsCount Active'
              : 'History',
          onTap: onBookingsTap ?? () {},
        ),
        AppDimensions.gapS,
        _buildActionItem(
          context: context,
          icon: Icons.account_balance_wallet_rounded,
          label: 'Wallet',
          value: walletBalance,
          onTap: onWalletTap ?? () {},
        ),
        AppDimensions.gapS,
        _buildActionItem(
          context: context,
          icon: Icons.card_giftcard_rounded,
          label: 'Rewards',
          value: '$rewardPoints pts',
          onTap: onRewardsTap ?? () {},
        ),
      ],
    );
  }

  Widget _buildActionItem({
    required BuildContext context,
    required IconData icon,
    required String label,
    required String value,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: AppDimensions.paddingM),
          decoration: BoxDecoration(
            color: context.colorScheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppDimensions.radiusL),
            border: Border.all(
              color: context.colorScheme.outlineVariant.withValues(alpha: 0.3),
            ),
          ),
          child: Column(
            children: [
              Icon(
                icon,
                color: context.colorScheme.primary,
                size: AppDimensions.iconM,
              ),
              const SizedBox(height: 6),
              Text(
                label,
                style: context.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: context.textTheme.labelSmall?.copyWith(
                  color: context.colorScheme.outline,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
