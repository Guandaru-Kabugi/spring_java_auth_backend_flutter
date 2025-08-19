import 'dart:async';

//import 'package:backend_user_signup_login_flutter_bloc_app/domain/repositories/auth_repository.dart';
import 'package:backend_user_signup_login_flutter_bloc_app/domain/usecases/login_user.dart';
import 'package:backend_user_signup_login_flutter_bloc_app/domain/usecases/signup_user.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final SignupUser signupUser;
  final LoginUser loginUser;
  AuthBloc(this.signupUser, this.loginUser) : super(AuthInitial()) {
    on<RegisterUserEvent>(registerUserEvent);
    on<LogInUserEvent>(logInUserEvent);
  }

  FutureOr<void> registerUserEvent(RegisterUserEvent event, Emitter<AuthState> emit) async {
    emit (AuthLoading());

    try {
        final message = await signupUser.signup(
          name: event.name,
          username: event.username,
          email: event.email,
          password: event.password,
          role: event.role,
        );
        emit(AuthRegistered(message: message));
      } catch (e) {
        print(e.toString());
        emit(AuthError(message: e.toString()));
      }


  }

  FutureOr<void> logInUserEvent(LogInUserEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final message = await loginUser.login(username: event.username, password: event.password);
      emit(AuthLoggedInSuccess(message: message));
    } catch (e) {
      print(e.toString());
      emit(AuthError(message: e.toString()));      
    }
  }
}
