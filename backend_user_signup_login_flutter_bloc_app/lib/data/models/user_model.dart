

import 'package:backend_user_signup_login_flutter_bloc_app/domain/entities/user.dart';

class UserModel extends User{
  final String password;
  UserModel({required this.password,required super.name, required super.username, required super.email, required super.role});

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'username': username,
      'email': email,
      'password': password,
      'role': role,
    };
  }
}
