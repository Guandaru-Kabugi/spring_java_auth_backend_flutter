# backend_user_signup_login_flutter_bloc_app

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

[UI]  User taps button
  ↓
[BLoC] AuthBloc receives event and calls the SignUp
  ↓
[Domain] SignupUser use case is triggered which speaks to auth repository
  ↓
[Data] AuthRepositoryImpl calls remote data source which connects to the network
  ↓
[Remote] HTTP request made to backend in this case, my endpoint
  ↓
[Result] User is created OR error returned
  ↓
[BLoC] emits AuthRegistered or AuthError : now the flow shifts towards UI ↑
  ↓
[UI]  Shows success or error message

