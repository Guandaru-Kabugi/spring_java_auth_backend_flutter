part of 'auth_bloc.dart';

@immutable
abstract class AuthEvent {}

class RegisterUserEvent extends AuthEvent{
  final String name;
  final String username;
  final String email;
  final String password;
  final String role;

  RegisterUserEvent({required this.name, required this.username, required this.email, required this.password, required this.role});
}
class LogInUserEvent extends AuthEvent{
  final String username;
  final String password;

  LogInUserEvent({required this.username, required this.password});
}
