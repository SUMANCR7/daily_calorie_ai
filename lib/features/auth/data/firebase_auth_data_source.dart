

import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthDataSource {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  // Register new user
Future<UserCredential> register({
    required String email,
  required String password,
}) async{
  return await _firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password);
}
// Login existing user
Future<UserCredential> login({
    required String email,
  required String password,
})async{
  return await _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password);
}

// Send password reset email
  Future<void> resetPassword({
    required String email,
  }) async {
    await _firebaseAuth.sendPasswordResetEmail(
      email: email,
    );
  }

// Logout user
Future<void> logout() async{
  await _firebaseAuth.signOut();
}
// Get current logged-in user
User? get currentUser => _firebaseAuth.currentUser;

// Listen to authentication changes
Stream<User?> get authStateChanges =>
    _firebaseAuth.authStateChanges();
}



















