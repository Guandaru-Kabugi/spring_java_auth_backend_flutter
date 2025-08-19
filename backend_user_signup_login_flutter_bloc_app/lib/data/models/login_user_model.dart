class LoginUserModel {
  final String username;
  final String password;

  LoginUserModel({required this.username, required this.password});

  Map<String, dynamic> tojson(){
    return {
      'username': username,
      'password':password,
    };
  }
}
