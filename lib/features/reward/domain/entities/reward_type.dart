enum RewardType {
  cashback,
  voucher,
  pointsMultiplier;

  static RewardType fromString(String value) {
    switch (value.toLowerCase()) {
      case 'cashback':
        return RewardType.cashback;
      case 'voucher':
      case 'discount':
        return RewardType.voucher;
      case 'multiplier':
      case 'points_multiplier':
        return RewardType.pointsMultiplier;
      default:
        return RewardType.voucher;
    }
  }
}
