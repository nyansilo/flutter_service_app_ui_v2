enum WalletStatus {
  active,
  frozen,
  suspended;

  static WalletStatus fromString(String value) {
    switch (value.toLowerCase()) {
      case 'active':
      case 'verified':
        return WalletStatus.active;
      case 'frozen':
      case 'locked':
        return WalletStatus.frozen;
      case 'suspended':
      default:
        return WalletStatus.suspended;
    }
  }
}
