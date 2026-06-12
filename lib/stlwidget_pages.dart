
import 'package:flutter/material.dart';

class MyResume extends StatelessWidget {
  const MyResume ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Resume"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.circular(20)
          ),

          child: Column(
            crossAxisAlignment: .start,
           children: [
            Text("LAKSHMI",style: TextStyle(
              color: Colors.white,
              fontSize: 25,
              fontWeight: .bold
            ),),
            SizedBox(height: 10,),
           
           Text("Email: lakshmi0211@gmail.com",style: TextStyle(color: Colors.white),),
            Text("phone:23456785678",style: TextStyle(color: Colors.white),),
          
          
           SizedBox(height: 20,),
          
                 Text("EducationDetails",
                 style: TextStyle(
                fontSize: 20,
                fontWeight: .bold,
                color: Colors.white
                 ),
                 ),
          
                 SizedBox(height: 10,),
                
                Text("Btech - ECE",style: TextStyle(color:Colors.white ),),
                SizedBox(height: 10,),
                Text("Skills",style: TextStyle(fontSize: 20,fontWeight: .bold,color: Colors.white),
                ),
                 Text("flutter"),
                 Text("Dart"),
                 Text("Html"),
                 Text("Css"),
                 SizedBox(height: 20,),
                 Text("Projects",style: TextStyle(
                  color: Colors.white,
          fontSize: 20,
          fontWeight: .bold,
          
                 ),),
                 Text("Studysphere Project"),
                 SizedBox(height: 20,),
          
                TextButton.icon(onPressed:(){},
                icon: Icon(Icons.favorite), 
                label:Text("Like"))
          
          
          
           ], 
          ),
        ),
      ),
    );
  }
}