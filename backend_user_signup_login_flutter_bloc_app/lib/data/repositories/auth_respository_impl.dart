import 'package:backend_user_signup_login_flutter_bloc_app/data/datasources/auth_remote_data_source.dart';
import 'package:backend_user_signup_login_flutter_bloc_app/data/models/login_user_model.dart';
import 'package:backend_user_signup_login_flutter_bloc_app/data/models/user_model.dart';
import 'package:backend_user_signup_login_flutter_bloc_app/domain/repositories/auth_repository.dart';

class AuthRespositoryImpl extends AuthRepository{

  final AuthRemoteDataSource remoteDataSource;

  AuthRespositoryImpl({required this.remoteDataSource});
  @override
  Future<void> logout() {
    // TODO: implement logout
    throw UnimplementedError();
  }

  @override
  Future<String> signup({required String email, required String password, required String name, required String username, required String role}) {

    final userModel = UserModel(name: name, username: username, email: email, password: password, role: role);
    return remoteDataSource.register(userModel);
  }
  
  @override
  Future<String> login({required String username, required String password}) {
    final loginUserModel = LoginUserModel(username: username, password: password);
    return remoteDataSource.login(loginUserModel);
  } 

}