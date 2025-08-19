abstract class AuthRepository {
  // Future<User> login(String email, String password);
  Future<String> signup({
    required String email,
    required String password,
    required String name,
    required String username,
    required String role,
  });
  Future<String> login({required String username, required String password});
  Future<void> logout();
}
