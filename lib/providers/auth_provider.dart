import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import '../models/user_model.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';

class AuthProvider extends ChangeNotifier {
  final _auth = AuthService();
  final _firestore = FirestoreService();

  bool isLoading = false;
  String? error;

  Future<bool> login(String email, String password) =>
      _run(() => _auth.login(email, password));

  Future<bool> register(UserModel user, String password) => _run(() async {
    final result = await _auth.signUp(user.email, password);
    try {
      await _firestore.saveUser(result.user!.uid, user);
    } catch (_) {
      await result.user!.delete();
      rethrow;
    }
  });

  Future<bool> _run(Future<void> Function() action) async {
    isLoading = true;
    error = null;
    notifyListeners();
    try {
      await action();
      return true;
    } on FirebaseAuthException catch (e) {
      error = _message(e.code);
      return false;
    } catch (_) {
      error = 'Something went wrong. Please try again.';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  String _message(String code) => switch (code) {
    'email-already-in-use' => 'This email is already registered.',
    'invalid-email' => 'The email address is not valid.',
    'weak-password' => 'The password is too weak.',
    'invalid-credential' ||
    'user-not-found' ||
    'wrong-password' =>
    'Wrong email or password.',
    'network-request-failed' => 'Check your internet connection.',
    'too-many-requests' => 'Too many attempts. Try again later.',
    _ => 'Authentication failed. Please try again.',
  };
}