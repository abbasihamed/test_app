import 'package:equatable/equatable.dart';

class ApiUserEntity extends Equatable {
  final int id;
  final String name;
  final String username;
  final String email;

  const ApiUserEntity({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
  });

  @override
  List<Object?> get props => [id, name, username, email];
}
