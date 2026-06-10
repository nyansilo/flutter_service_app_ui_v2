import '../../domain/entities/wallet_transaction_entity.dart';
import '../../domain/entities/wallet_transaction_type.dart';

class WalletTransactionModel extends WalletTransactionEntity {
  const WalletTransactionModel({
    required super.id,
    required super.reference,
    required super.amount,
    required super.type,
    required super.description,
    required super.createdAt,
  });

  /// Maps chronological transaction history payloads safely from Laravel database records
  factory WalletTransactionModel.fromJson(Map<String, dynamic> json) {
    return WalletTransactionModel(
      id: json['id']?.toString() ?? '',
      reference: json['reference'] ?? json['txn_id'] ?? '',
      // Type Protection: Guard double parameters safely
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      type: WalletTransactionType.fromString(json['type'] ?? 'payment'),
      description: json['description'] ?? '',
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : DateTime.now(),
    );
  }

  /// Converts transactional instances back to JSON structures
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'reference': reference,
      'amount': amount,
      'type': type.name,
      'description': description,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
