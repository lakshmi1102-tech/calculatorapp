
import 'package:app_4/Logins/Dashboard.dart';
import 'package:app_4/sflwigets_pages.dart';
import 'package:app_4/stlwidget_pages.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home:MyResume(),debugShowCheckedModeBanner: false,);
  }
}

    