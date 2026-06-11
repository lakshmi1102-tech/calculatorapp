import 'package:app_4/Logins/home_page.dart';
import 'package:app_4/Logins/login_page.dart';
import 'package:app_4/Logins/profile_page.dart';
import 'package:app_4/sflwigets_pages.dart';
import 'package:flutter/material.dart';

class Dashboardpage  extends StatelessWidget {
  const Dashboardpage ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
           ElevatedButton(onPressed:(){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginPages()));
        }, child: Text("login")
        ),

        ElevatedButton(onPressed:(){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>HomePage()));
        }, child: Text("Homepage")
        ),

        ElevatedButton(onPressed:(){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>ProfilePages()));
        }, child: Text("Profilepage")
        ),
         ElevatedButton(onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>CounterPage()));
         }, child:Text("counterpage"))

          ],
        ),
      ),
    );
  }
}