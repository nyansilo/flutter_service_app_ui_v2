enum WalletTransactionType {
  deposit, // Monies loaded via Mobile Money / Card
  payment, // Outbound money used to pay for items/services
  withdrawal, // Transfers directed out of the platform wallet to banks/mobile networks
  refund; // Reversal transactions credited back due to cancellations

  static WalletTransactionType fromString(String value) {
    switch (value.toLowerCase()) {
      case 'deposit':
      case 'top_up':
      case 'credit':
        return WalletTransactionType.deposit;
      case 'payment':
      case 'debit':
      case 'purchase':
        return WalletTransactionType.payment;
      case 'withdrawal':
      case 'payout':
        return WalletTransactionType.withdrawal;
      case 'refund':
      case 'reversal':
        return WalletTransactionType.refund;
      default:
        return WalletTransactionType.payment;
    }
  }

  /// Determines if the numerical amount increases or decreases the wallet balance visually
  bool get isCredit =>
      this == WalletTransactionType.deposit ||
      this == WalletTransactionType.refund;
}
