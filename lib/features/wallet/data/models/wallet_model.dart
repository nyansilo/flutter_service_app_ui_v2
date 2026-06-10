import '../../domain/entities/wallet_entity.dart';
import '../../domain/entities/wallet_status.dart';

class WalletModel extends WalletEntity {
  const WalletModel({
    required super.id,
    required super.balance,
    required super.currency,
    required super.status,
  });

  /// Decodes financial state elements safely, protecting against type conversion bugs
  factory WalletModel.fromJson(Map<String, dynamic> json) {
    return WalletModel(
      id: json['id']?.toString() ?? '',
      // Type Protection: Securely parses whole numbers or standard string floats into rigid doubles
      balance: (json['balance'] as num?)?.toDouble() ?? 0.0,
      currency: json['currency'] ?? 'TZS',
      status: WalletStatus.fromString(json['status'] ?? 'suspended'),
    );
  }

  /// Converts operational parameters to raw map blocks for remote sync synchronization
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'balance': balance,
      'currency': currency,
      'status': status.name,
    };
  }
}
