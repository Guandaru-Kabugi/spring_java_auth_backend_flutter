import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Center(
          child: Text('Home Page', style: TextStyle(color: Colors.white),),
        ),
      ),
      body: Center(
        child: Container(
          margin: EdgeInsets.all(20),
          child: Text('Welcome to Homepage'),
        ),
      ),
    );
  }
}