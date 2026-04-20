import 'package:flutter/material.dart';

class SignupScreen extends StatelessWidget {
  final username = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();

  void signup(BuildContext context) {
    if (username.text.isEmpty || email.text.isEmpty || password.text.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error: Fill all fields")));
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Signup Successful")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Signup")),
      body: Column(
        children: [
          TextField(controller: username, decoration: InputDecoration(labelText: "Username")),
          TextField(controller: email, decoration: InputDecoration(labelText: "Email")),
          TextField(controller: password, decoration: InputDecoration(labelText: "Password")),
          ElevatedButton(onPressed: () => signup(context), child: Text("Sign Up")),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Login"),
          )
        ],
      ),
    );
  }
}