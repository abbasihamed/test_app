import 'package:test_app/features/feed/domain/entities/api_user_entity.dart';

class UserModel extends ApiUserEntity {
  const UserModel({
    required super.id,
    required super.name,
    required super.username,
    required super.email,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int,
      name: (json['name'] ?? '').toString(),
      username: (json['username'] ?? '').toString(),
      email: (json['email'] ?? '').toString(),
    );
  }
}
