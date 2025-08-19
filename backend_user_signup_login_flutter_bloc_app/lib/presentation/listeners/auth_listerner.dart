import 'package:backend_user_signup_login_flutter_bloc_app/presentation/bloc/auth_bloc.dart';
import 'package:backend_user_signup_login_flutter_bloc_app/presentation/ui/homepage.dart';
import 'package:flutter/material.dart';

void authBlocListener(BuildContext context, AuthState state) {

    



  if (state is AuthError) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Error: ${state.message}')));
    return;
  }

  // else if (state is AuthRegistered || state is AuthLoggedInSuccess) {
  //   ScaffoldMessenger.of(context).showSnackBar(
  //     SnackBar(
  //       content: Text(
  //         state is AuthRegistered
  //             ? state.message
  //             : (state as AuthLoggedInSuccess).message,
  //       ),
  //     ),
  //   );
  //   if (!state.message.contains('Time Out') && 
  //       !state.message.contains('No Internet') && 
  //       !state.message.contains('Unexpected Error')) {
  //     Navigator.pushReplacement(
  //       context,
  //       MaterialPageRoute(builder: (_) => const HomePage()),
  //     );
  //   // Navigator.pushReplacement(
  //   //   context,
  //   //   MaterialPageRoute(builder: (_) => const HomePage()),
  //   // );
  // }
  else if (state is AuthRegistered) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(state.message))
    );
    
    // Only navigate if registration was actually successful
    // You need to determine success based on your message or add a success flag
    if (!state.message.contains('Time Out') && 
        !state.message.contains('No Internet') && 
        !state.message.contains('Unexpected Error')) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomePage()),
      );
    }
  }
  else if (state is AuthLoggedInSuccess) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(state.message))
    );
    if (!state.message.contains('Time Out') && 
        !state.message.contains('No Internet') && 
        !state.message.contains('Unexpected Error')) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomePage()),
      );
    }
  }
}
