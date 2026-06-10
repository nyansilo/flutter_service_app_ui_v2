import 'package:equatable/equatable.dart';

class ProfileEntity extends Equatable {
  final String id;
  final String name;
  final String email;
  final String phoneNumber;
  final String avatarUrl;
  final String bio;
  final bool isVerified;
  final DateTime createdAt;

  const ProfileEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.avatarUrl,
    required this.bio,
    required this.isVerified,
    required this.createdAt,
  });

  /// UI Helper: Quickly flags whether to display a remote network image or local asset fallback
  bool get hasAvatar => avatarUrl.isNotEmpty && avatarUrl.startsWith('http');

  /// UI Helper: Extracts initials from full name to display inside a fallback circular avatar
  String get nameInitials {
    if (name.isEmpty) return '??';
    final parts = name.trim().split(' ');
    if (parts.length > 1) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return parts[0][0].toUpperCase();
  }

  @override
  List<Object?> get props => [
    id,
    name,
    email,
    phoneNumber,
    avatarUrl,
    bio,
    isVerified,
    createdAt,
  ];
}
