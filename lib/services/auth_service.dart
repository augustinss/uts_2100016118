import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  User? get currentUser => _auth.currentUser;
  Stream<User?> authStateChanges() => _auth.authStateChanges();

  Future<User?> register(String email, String password) async {
    final creds = await _auth.createUserWithEmailAndPassword(email: email, password: password);
    return creds.user;
  }

  Future<User?> login(String email, String password) async {
    final creds = await _auth.signInWithEmailAndPassword(email: email, password: password);
    return creds.user;
  }

  Future<void> logout() async {
    await _auth.signOut();
  }
}
