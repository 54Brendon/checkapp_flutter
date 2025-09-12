/*import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class GoogleSignInService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final GoogleSignIn _googleSignIn = GoogleSignIn();

  static bool _isInitialized = false;

  /// Inicializa o Google Sign-In (apenas uma vez)
  static Future<void> initSignIn() async {
    if (!_isInitialized) {
      // Se você estiver usando Web ou serverClientId, configure aqui
      _isInitialized = true;
    }
  }

  /// Login com Google
  static Future<UserCredential?> signInWithGoogle() async {
    try {
      await initSignIn();

      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return null; // usuário cancelou

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await _auth.signInWithCredential(credential);
      final user = userCredential.user;

      if (user != null) {
        // Cria ou atualiza doc do usuário no Firestore
        final userDoc =
            FirebaseFirestore.instance.collection('usuarios').doc(user.uid);

        final docSnapshot = await userDoc.get();
        if (!docSnapshot.exists) {
          await userDoc.set({
            'uid': user.uid,
            'nome': user.displayName ?? '',
            'email': user.email ?? '',
            'photoURL': user.photoURL ?? '',
            'provedor': 'google',
            'createdAt': FieldValue.serverTimestamp(),
          });
        }
      }

      return userCredential;
    } catch (e) {
      print('Erro no login com Google: $e');
      rethrow;
    }
  }

  /// Logout
  static Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
      await _auth.signOut();
    } catch (e) {
      print('Erro ao sair: $e');
      rethrow;
    }
  }

  /// Usuário atual
  static User? getCurrentUser() {
    return _auth.currentUser;
  }
}
*/