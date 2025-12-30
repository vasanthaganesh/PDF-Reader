// Mocking the Service to bypass build errors
// Mocking the Service to bypass build errors
import 'package:flutter/foundation.dart';

class User {
  final String displayName;
  User({required this.displayName});
}

class AuthService {
  // Mock implementations
  Stream<User?> get user => Stream.value(null);

  Future<User?> signInWithGoogle() async {
    await Future.delayed(const Duration(seconds: 1));
    return User(displayName: "Test User (Mock)");
  }

  Future<void> signOut() async {
     // no-op
  }
}
