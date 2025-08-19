import 'package:backend_user_signup_login_flutter_bloc_app/domain/repositories/auth_repository.dart';

class LoginUser {
  final AuthRepository authRepository;

  LoginUser({required this.authRepository});

  Future<String> login({required String username, required String password}){
    return authRepository.login(username: username, password: password);
  }

}