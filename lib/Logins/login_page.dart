
import 'package:flutter/material.dart';

class LoginPages extends StatelessWidget {
  const LoginPages({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("login page"),
        centerTitle: true,
      ),
      body: Center(
        child: Text("this is login page"),
      ),
      
    );
  }
}