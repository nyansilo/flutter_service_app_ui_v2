import 'package:equatable/equatable.dart';
import 'wallet_status.dart';

class WalletEntity extends Equatable {
  final String id;
  final double balance;
  final String currency; // e.g., 'TZS', 'USD'
  final WalletStatus status;

  const WalletEntity({
    required this.id,
    required this.balance,
    required this.currency,
    required this.status,
  });

  /// Business Logic: Asserts whether the wallet is cleared for functional outbound executions
  bool get isUsable => status == WalletStatus.active;

  /// Business Logic: Verifies if wallet accounts hold enough margin to cover an incoming cost asset
  bool hasSufficientFunds(double cost) => balance >= cost;

  @override
  List<Object?> get props => [id, balance, currency, status];
}
