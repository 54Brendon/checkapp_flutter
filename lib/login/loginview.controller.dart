import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:get_storage/get_storage.dart';
import 'package:checkapp/home/home.view.dart';

class Loginviewcontroller extends GetxController {
  final loading = false.obs;
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final storage = GetStorage();

  /// login com email/senha já está...
  Future<void> login() async {
    // seu código de email/senha permanece igual
  }

  /// método corrigido: login com Google usando google_sign_in v7.x
Future<void> loginWithGoogle() async {
  try {
    loading.value = true;

    final googleSignIn = GoogleSignIn.instance;
    await googleSignIn.initialize();

    // autenticar
    final googleUser = await googleSignIn.authenticate();
    if (googleUser == null) {
      loading.value = false;
      return; // usuário cancelou
    }

    // pegar idToken
    final googleAuth = await googleUser.authentication;
    final idToken = googleAuth.idToken;

    if (idToken == null) {
      Get.snackbar('Erro', 'Não foi possível obter idToken do Google');
      loading.value = false;
      return;
    }

    final credential = GoogleAuthProvider.credential(
      idToken: idToken,
      // sem accessToken, porque não existe mais
    );

    final UserCredential userCredential = await FirebaseAuth.instance.signInWithCredential(credential);
    final user = userCredential.user;
    if (user != null) {
      storage.write('userEmail', user.email);
      Get.to(() => Homeview());
    }
  } on FirebaseAuthException catch (e) {
    Get.snackbar('Erro Google Login', e.message ?? 'Erro ao logar com Google',
        snackPosition: SnackPosition.BOTTOM);
  } catch (e) {
    Get.snackbar('Erro', 'Erro desconhecido: $e',
        snackPosition: SnackPosition.BOTTOM);
  } finally {
    loading.value = false;
  }
}
  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
