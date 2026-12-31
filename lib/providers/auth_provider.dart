import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';


class AuthProvider extends ChangeNotifier {
  String? userName;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    userName = prefs.getString('session');
    notifyListeners();
  }


  Future<String?> signUp(String name, String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final key = email.trim().toLowerCase();
    if (prefs.containsKey('pass_$key')) return 'This email is already registered';

    await prefs.setString('pass_$key', password);
    await prefs.setString('name_$key', name.trim());
    await _startSession(prefs, name.trim());
    return null;
  }

  Future<String?> login(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final key = email.trim().toLowerCase();
    if (prefs.getString('pass_$key') != password) {
      return 'Wrong email or password';
    }
    await _startSession(prefs, prefs.getString('name_$key') ?? key);
    return null;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('session');
    userName = null;
    notifyListeners();
  }

  Future<void> _startSession(SharedPreferences prefs, String name) async {
    await prefs.setString('session', name);
    userName = name;
    notifyListeners();
  }
}
