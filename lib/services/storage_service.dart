import 'package:shared_preferences/shared_preferences.dart';

saveData(String key, String value) async {
  final prefs = await SharedPreferences.getInstance();
  prefs.setString(key, value);
}