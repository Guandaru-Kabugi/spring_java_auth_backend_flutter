import 'package:backend_user_signup_login_flutter_bloc_app/data/datasources/auth_remote_data_source.dart';
import 'package:backend_user_signup_login_flutter_bloc_app/data/repositories/auth_respository_impl.dart';
import 'package:backend_user_signup_login_flutter_bloc_app/domain/usecases/login_user.dart';
//import 'package:backend_user_signup_login_flutter_bloc_app/domain/repositories/auth_repository.dart';
import 'package:backend_user_signup_login_flutter_bloc_app/domain/usecases/signup_user.dart';
import 'package:backend_user_signup_login_flutter_bloc_app/presentation/bloc/auth_bloc.dart';
import 'package:backend_user_signup_login_flutter_bloc_app/presentation/ui/auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {

  final authRepository = AuthRespositoryImpl(remoteDataSource: AuthRemoteDataSource());
  final signupUser = SignupUser(authRepository: authRepository);
  final loginUser = LoginUser(authRepository: authRepository);
  runApp(MyApp(signupUser: signupUser, loginUser: loginUser,));
}

class MyApp extends StatelessWidget {

  final SignupUser signupUser;
  final LoginUser loginUser;
  const MyApp({super.key, required this.signupUser, required this.loginUser});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Register User',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: BlocProvider(
        create: (context) => AuthBloc(signupUser, loginUser),
        child: AuthPage(),
      ),
    );
  }
}
