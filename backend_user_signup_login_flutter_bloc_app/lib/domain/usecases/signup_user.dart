
import 'package:backend_user_signup_login_flutter_bloc_app/domain/repositories/auth_repository.dart';

class SignupUser {
  final AuthRepository authRepository;

  SignupUser({required this.authRepository});

  Future<String> signup({
    required String name,
    required String username,
    required String email,
    required String password,
    required String role,
  }){
    return authRepository.signup(email: email, password: password, name: name, username: username, role: role);
  }


}