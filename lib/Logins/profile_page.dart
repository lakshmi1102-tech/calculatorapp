import 'package:flutter/material.dart';

class ProfilePages extends StatelessWidget {
  const ProfilePages ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("profilepage"),
        centerTitle: true,
      ),
      body: Center(
        child: Text("this is profile page"),
      ),
      
    );
  }
}