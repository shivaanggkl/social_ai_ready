import 'package:flutter_riverpod/flutter_riverpod.dart';

final firebaseServiceProvider = Provider((ref) => FirebaseService());

/// Mock Firebase service. Replace with real Firebase init & auth later.
class FirebaseService {
  bool _signedIn = false;

  Future<void> init() async {
    print("Firebase initialized (mock)");
    await Future.delayed(const Duration(milliseconds: 300));
  }

  Future<void> signInWithGoogle() async {
    print("Google Sign-In (mock) started");
    await Future.delayed(const Duration(seconds: 1));
    _signedIn = true;
    print("Mock login success → user@gmail.com");
  }

  Future<void> signOut() async {
    _signedIn = false;
    print("User signed out (mock)");
  }

  bool get isSignedIn => _signedIn;
}
