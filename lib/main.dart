import 'package:flutter/material.dart';
import './screens/Dashboard.dart';
import './screens/Login.dart';
// import './screens/HomePage.dart'; // Suppose you have one

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override 
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Vanity Mobile",
      home: Logic(),
      initialRoute: "/",
      routes: {
        '/dashboard':(context)=>const Dashboard(),
        '/login':(context)=> LoginPage()
      },
    ) ;
  }
}

class Logic extends StatelessWidget {
  const Logic({super.key});
  @override 
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Vanity Mobile"),),
        
        body:Center(
          child:  Column(
          children: [
            const Text("Welcome to Vanity mobile your one stop Vehicle support System"),
            const Text("Create new account"),
            ElevatedButton(onPressed: (){
              Navigator.pushNamed(context, '/login');
            }, 
            child: const Text("Register")),
            const Text("Sign in to your account"),
            ElevatedButton(onPressed: (){
              print("Login");
            }, 
            child: const Text("Login"))
          ],
        ),
        )
      ),
    );
  }
}

