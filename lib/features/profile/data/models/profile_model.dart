import '../../domain/entities/profile_entity.dart';

class ProfileModel extends ProfileEntity {
  const ProfileModel({
    required super.id,
    required super.name,
    required super.email,
    required super.phoneNumber,
    required super.avatarUrl,
    required super.bio,
    required super.isVerified,
    required super.createdAt,
  });

  /// Decodes raw server responses map payloads coming from your Laravel API configurations
  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json['id']?.toString() ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phoneNumber: json['phone_number'] ?? '',
      avatarUrl: json['avatar_url'] ?? '',
      bio: json['bio'] ?? '',
      isVerified: json['is_verified'] == true || json['is_verified'] == 1,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : DateTime.now(),
    );
  }

  /// Encodes data parameter maps back down to JSON strings for local storage caching (Hive/SharedPrefs)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone_number': phoneNumber,
      'avatar_url': avatarUrl,
      'bio': bio,
      'is_verified': isVerified,
      'created_at': createdAt.toIso8601String(),
    };
  }

  /// Facilitates fast entity modifications within local data layer repositories
  ProfileModel copyWith({
    String? name,
    String? phoneNumber,
    String? avatarUrl,
    String? bio,
    bool? isVerified,
  }) {
    return ProfileModel(
      id: id,
      name: name ?? this.name,
      email: email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      bio: bio ?? this.bio,
      isVerified: isVerified ?? this.isVerified,
      createdAt: createdAt,
    );
  }
}
