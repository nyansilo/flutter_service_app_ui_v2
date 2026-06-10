import 'package:equatable/equatable.dart';
import 'wallet_transaction_type.dart';

class WalletTransactionEntity extends Equatable {
  final String id;
  final String
  reference; // System reference or gateway receipt string (e.g., PP-94830)
  final double amount;
  final WalletTransactionType type;
  final String description;
  final DateTime createdAt;

  const WalletTransactionEntity({
    required this.id,
    required this.reference,
    required this.amount,
    required this.type,
    required this.description,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    reference,
    amount,
    type,
    description,
    createdAt,
  ];
}
