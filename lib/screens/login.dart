import 'package:flutter/material.dart';
import 'signup.dart';
import 'home.dart';

class LoginScreen extends StatelessWidget {
  final email = TextEditingController();
  final password = TextEditingController();

  void login(BuildContext context) {
    if (email.text == "test@test.com" && password.text == "1234") {
      Navigator.push(context, MaterialPageRoute(builder: (_) => HomeScreen()));
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Invalid Login")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Column(
        children: [
          TextField(controller: email, decoration: InputDecoration(labelText: "Email")),
          TextField(controller: password, decoration: InputDecoration(labelText: "Password")),
          ElevatedButton(onPressed: () => login(context), child: Text("Login")),
          TextButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SignupScreen())),
            child: Text("Sign Up"),
          )
        ],
      ),
    );
  }
}