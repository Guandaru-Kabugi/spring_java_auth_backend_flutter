

import 'package:backend_user_signup_login_flutter_bloc_app/presentation/bloc/auth_bloc.dart';
import 'package:backend_user_signup_login_flutter_bloc_app/presentation/listeners/auth_listerner.dart';
import 'package:backend_user_signup_login_flutter_bloc_app/presentation/widgets/auth_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<AuthBloc, AuthState>(
        builder:(context, state) => AuthFormWidget(), 
        listener: authBlocListener),
    );
  }
}