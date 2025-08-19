import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:backend_user_signup_login_flutter_bloc_app/data/models/login_user_model.dart';
import 'package:backend_user_signup_login_flutter_bloc_app/data/models/user_model.dart';
import 'package:http/http.dart' as http;

class AuthRemoteDataSource {
  final String baseUrl = 'http://10.0.2.2:8000';

  Future<String> register(UserModel userModel) async {
    try {
      final url = Uri.parse('$baseUrl/api/users/register');

      final response = await http
          .post(
            url,
            headers: {'Content-Type': 'application/json'},
            body: json.encode(userModel.toJson()),
          )
          .timeout(Duration(seconds: 10));

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw Exception('Failed to register user: ${response.body}');
      }
      return response.body;
    } on TimeoutException {
      throw Exception('Request Time Out. Try Again Later');
    } on SocketException {
      throw Exception('No Internet. Try Again Later');
    } catch (e) {
      throw Exception('Unexpected Error: $e');
    }
  }

  Future<String> login(LoginUserModel loginUserModel) async {
    try {
      final url = Uri.parse('$baseUrl/api/users/login');
      final response = await http
          .post(
            url,
            headers: {'Content-Type': 'application/json'},
            body: json.encode(loginUserModel.tojson()),
          )
          .timeout(Duration(seconds: 10));
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw Exception('Failed to login user: ${response.body}');
      }
      return response.body;
    } on TimeoutException {
      return 'Request Time Out. Try Again Later';
    } on SocketException {
      return 'No Internet. Try Again Later';
    } catch (e) {
      return 'Unexpected Error: $e';
    }
  }
}
