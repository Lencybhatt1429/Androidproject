import 'package:flutter/material.dart';
import 'detail.dart';

class HomeScreen extends StatelessWidget {
  final List items = ["Item 1", "Item 2", "Item 3"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home")),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (_, i) => ListTile(
          title: Text(items[i]),
          onTap: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => DetailScreen(items[i])));
          },
        ),
      ),
    );
  }
}