import 'package:firebase_auth/firebase_auth.dart';

import '../l10n/app_localizations.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // L'usuari que té la sessió iniciada ara mateix (o null si no n'hi ha cap)
  User? get usuariActual => _auth.currentUser;

  // Avisa cada vegada que algú entra o surt
  Stream<User?> get canvisSessio => _auth.authStateChanges();

  Future<User?> crearCompte({
    required String correu,
    required String contrasenya,
  }) async {
    final credencial = await _auth.createUserWithEmailAndPassword(
      email: correu,
      password: contrasenya,
    );
    return credencial.user;
  }

  Future<User?> iniciarSessio({
    required String correu,
    required String contrasenya,
  }) async {
    final credencial = await _auth.signInWithEmailAndPassword(
      email: correu,
      password: contrasenya,
    );
    return credencial.user;
  }

  Future<void> tancarSessio() => _auth.signOut();

  Future<void> recuperarContrasenya(String correu) =>
      _auth.sendPasswordResetEmail(email: correu);

  // Tradueix els codis d'error de Firebase a missatges en català
  // Missatge d'error traduït (català o castellà)
  static String missatgeError(AppLocalizations l, FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return l.authCorreuNoValid;
      case 'invalid-credential':
      case 'wrong-password':
      case 'user-not-found':
        return l.authCredencials;
      case 'email-already-in-use':
        return l.authCorreuEnUs;
      case 'weak-password':
        return l.authContrasenyaFeble;
      case 'too-many-requests':
        return l.authMassaIntents;
      case 'network-request-failed':
        return l.authSenseConnexio;
      default:
        return l.authErrorGeneric;
    }
  }
}
