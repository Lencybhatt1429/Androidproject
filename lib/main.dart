import 'package:flutter/material.dart';
import 'screens/login.dart';

void main() {
  runApp(lencyimp());
}

class lencyimp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: LoginScreen(),
    );
  }
}