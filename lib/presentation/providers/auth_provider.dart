import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  final FirebaseAuth auth =
      FirebaseAuth.instance;

  User? get user => auth.currentUser;

  bool loading = false;

  Future<String?> login({
    required String email,
    required String password,
  }) async {
    try {
      loading = true;
      notifyListeners();

      await auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<String?> register({
    required String email,
    required String password,
  }) async {
    try {
      loading = true;
      notifyListeners();

      await auth
          .createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await auth.signOut();
  }
}