import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileProvider extends ChangeNotifier {
  String name = "Phong Ho";
  String email = "phongho@gmail.com";

  bool darkMode = true;

  Future<void> loadProfile() async {
    final prefs =
        await SharedPreferences.getInstance();

    name =
        prefs.getString("name") ??
            "Phong Ho";

    email =
        prefs.getString("email") ??
            "phongho@gmail.com";

    darkMode =
        prefs.getBool("darkMode") ??
            true;

    notifyListeners();
  }

  Future<void> updateProfile({
    required String newName,
    required String newEmail,
  }) async {
    final prefs =
        await SharedPreferences.getInstance();

    await prefs.setString(
      "name",
      newName,
    );

    await prefs.setString(
      "email",
      newEmail,
    );

    name = newName;
    email = newEmail;

    notifyListeners();
  }

  Future<void> toggleTheme(
    bool value,
  ) async {
    final prefs =
        await SharedPreferences.getInstance();

    darkMode = value;

    await prefs.setBool(
      "darkMode",
      value,
    );

    notifyListeners();
  }
}