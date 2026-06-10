enum RewardStatus {
  available,
  claimed,
  expired;

  static RewardStatus fromString(String value) {
    switch (value.toLowerCase()) {
      case 'available':
      case 'active':
        return RewardStatus.available;
      case 'claimed':
      case 'redeemed':
        return RewardStatus.claimed;
      case 'expired':
        return RewardStatus.expired;
      default:
        return RewardStatus.available;
    }
  }
}
