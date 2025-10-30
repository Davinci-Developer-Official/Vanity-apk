import "package:flutter/material.dart";

void main (){
  runApp( MaterialApp(home:LoginPage()));
}

class LoginPage extends StatefulWidget{
  const LoginPage({super.key});

  @override 
  State<LoginPage> createState()=> _Login();
}

class _Login extends State<LoginPage>{
  // const _Login({super.key});
 final TextEditingController _emailController = TextEditingController();
 final TextEditingController _passwordController = TextEditingController(); 
 @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login Page"),),
      body:Center(
      child:Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _emailController ,
              decoration: const InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
              ) ,
            ),
            const SizedBox(height: 20,),
            TextField(
              controller: _passwordController,
              decoration:const InputDecoration(
                labelText: "password",
                border:OutlineInputBorder(),

              ),
            ),
            const SizedBox(height: 20,),
            ElevatedButton(onPressed: (){
              String Email =_emailController.text;
              String Password = _passwordController.text;
              print("Email is $Email and your password is $Password");
            }, child: const Text("login")),

          ],
        )
      )
    )
    ) ;
  }
}