import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// 🔐 Login
  Future<User?> signInWithEmailAndPassword(String email, String password) async {
    try {
      final result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result.user;
    } on FirebaseAuthException catch (e) {
      throw e.message ?? 'Error al iniciar sesión.';
    }
  }

  /// 📝 Registro
  Future<User?> registerWithEmailAndPassword(String email, String password) async {
    try {
      final result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result.user;
    } on FirebaseAuthException catch (e) {
      throw e.message ?? 'Error al registrarse.';
    }
  }

  /// 🚪 Cerrar sesión
  Future<void> signOut() async {
    await _auth.signOut();
  }

  /// 🔍 Usuario actual
  User? get currentUser => _auth.currentUser;

  /// 📌 Estado de autenticación
  Stream<User?> get authStateChanges => _auth.authStateChanges();
}
