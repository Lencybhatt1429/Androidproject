import 'dart:convert';
import 'package:http/http.dart' as http;

Future<List> fetchData() async {
  final res = await http.get(Uri.parse("https://jsonplaceholder.typicode.com/posts"));
  return jsonDecode(res.body);
}