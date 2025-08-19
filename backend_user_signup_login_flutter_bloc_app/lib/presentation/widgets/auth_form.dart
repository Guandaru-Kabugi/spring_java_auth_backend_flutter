import 'package:backend_user_signup_login_flutter_bloc_app/presentation/bloc/auth_bloc.dart';
//import 'package:backend_user_signup_login_flutter_bloc_app/presentation/ui/homepage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthFormWidget extends StatefulWidget {
  const AuthFormWidget({super.key});

  @override
  State<AuthFormWidget> createState() => _AuthFormWidgetState();
}

class _AuthFormWidgetState extends State<AuthFormWidget> {
  final _formKey = GlobalKey<FormState>();
  var _isLogin = false;


  String _enteredName = '';
  String _enteredEmail = '';
  String _enteredUsername = '';
  String _enteredPassword = '';
  String _enteredRole = '';

  void _submitForm(BuildContext context) {
    final isValid = _formKey.currentState!.validate();
    if (!isValid) return;

    _formKey.currentState!.save();


    if (_isLogin) {
      context.read<AuthBloc>().add(
        LogInUserEvent(username: _enteredUsername, password: _enteredPassword),
      );
    } else {
      context.read<AuthBloc>().add(
        RegisterUserEvent(
          name: _enteredName,
          username: _enteredUsername,
          email: _enteredEmail,
          password: _enteredPassword,
          role: _enteredRole,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AuthBloc>().state;
    final isLoading = state is AuthLoading;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _isLogin ? 'Login' : 'Sign Up',
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    if (!_isLogin)
                      TextFormField(
                        maxLength: 100,
                        decoration: const InputDecoration(labelText: 'Name'),
                        validator: (value) {
                          if (value == null || value.trim().length < 5) {
                            return 'Name must be at least 5 characters long';
                          }
                          return null;
                        },
                        onSaved: (val) => _enteredName = val!,
                      ),
                    if (!_isLogin)
                      TextFormField(
                        keyboardType: TextInputType.emailAddress,
                        maxLength: 100,
                        decoration: const InputDecoration(labelText: 'Email'),
                        validator: (value) {
                          if (value == null || !value.contains('@')) {
                            return 'Enter a valid email address';
                          }
                          return null;
                        },
                        onSaved: (val) => _enteredEmail = val!,
                      ),
                    TextFormField(
                      maxLength: 100,
                      decoration: const InputDecoration(labelText: 'Username'),
                      validator: (value) {
                        if (value == null || value.trim().length < 5) {
                          return 'Username must be at least 5 characters';
                        }
                        return null;
                      },
                      onSaved: (val) => _enteredUsername = val!,
                    ),
                    if (!_isLogin)
                      TextFormField(
                        maxLength: 10,
                        decoration: const InputDecoration(labelText: 'Role'),
                        validator: (value) {
                          final r = value?.toUpperCase();
                          if (r != 'USER' && r != 'ADMIN') {
                            return 'Role must be USER or ADMIN';
                          }
                          return null;
                        },
                        onSaved: (val) => _enteredRole = val!,
                      ),
                    TextFormField(
                      obscureText: true,
                      maxLength: 100,
                      decoration: const InputDecoration(labelText: 'Password'),
                      validator: (value) {
                        if (value == null || value.length < 6) {
                          return 'Password must be at least 6 characters';
                        }
                        return null;
                      },
                      onSaved: (val) => _enteredPassword = val!,
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: isLoading
                            ? null
                            : () => _submitForm(context),
                        child: isLoading
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : Text(_isLogin ? 'Login' : 'Register'),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          _isLogin = !_isLogin;
                        });
                      },
                      child: Text(
                        _isLogin
                            ? "Don't have an account? Register"
                            : "Already have an account? Login",
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
