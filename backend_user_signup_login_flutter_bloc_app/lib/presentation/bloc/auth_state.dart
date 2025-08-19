part of 'auth_bloc.dart';

@immutable
abstract class AuthState {}

final class AuthInitial extends AuthState {}

class AuthLoading extends AuthState{}

class AuthRegistered extends AuthState{
  final String message;

  AuthRegistered({required this.message});

}
class AuthError extends AuthState{
  final String message;

  AuthError({required this.message});

}
class AuthLoggedInSuccess extends AuthState{
  final String message;

  AuthLoggedInSuccess({required this.message});

}