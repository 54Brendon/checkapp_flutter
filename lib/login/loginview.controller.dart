// loginview.controller.dart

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

  /// Login com email/senha via Firebase
  Future<void> login() async {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      Get.snackbar(
        'Erro',
        'Por favor, preencha todos os campos',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    try {
      loading.value = true;

      UserCredential userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);

      User? user = userCredential.user;
      if (user != null) {
        // Login bem sucedido
        storage.write('userEmail', user.email);

        // Navegar para tela Home
        Get.to(() => Homeview());
      }
    } on FirebaseAuthException catch (e) {
      String message;
      switch (e.code) {
        case 'user-not-found':
          message = 'Usuário não encontrado';
          break;
        case 'wrong-password':
          message = 'Senha incorreta';
          break;
        case 'invalid-email':
          message = 'Email inválido';
          break;
        case 'user-disabled':
          message = 'Usuário desativado';
          break;
        default:
          message = 'Erro: ${e.message}';
          break;
      }
      Get.snackbar(
        'Falha no login',
        message,
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar(
        'Erro',
        'Erro inesperado: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      loading.value = false;
    }
  }

  /// Login com Google (google_sign_in v7.x)
  Future<void> loginWithGoogle() async {
    try {
      loading.value = true;

      final googleSignIn = GoogleSignIn.instance;
      // Se tiver webClientId ou serverClientId ou scopes você pode passar aqui
      await googleSignIn.initialize();

      final googleUser = await googleSignIn.authenticate();
      if (googleUser == null) {
        // usuário cancelou login com Google
        loading.value = false;
        return;
      }

      final googleAuth = googleUser.authentication;
      final idToken = googleAuth.idToken;

      if (idToken == null) {
        Get.snackbar(
          'Erro',
          'Não foi possível obter idToken do Google',
          snackPosition: SnackPosition.BOTTOM,
        );
        loading.value = false;
        return;
      }

      final credential = GoogleAuthProvider.credential(
        idToken: idToken,
        // sem accessToken porque v7 não garante accessToken nesse fluxo ou pode não ser necessário
      );

      final userCredential =
        await FirebaseAuth.instance.signInWithCredential(credential);
      final user = userCredential.user;

      if (user != null) {
        storage.write('userEmail', user.email);
        Get.to(() => Homeview());
      }
    } on FirebaseAuthException catch (e) {
      Get.snackbar(
        'Erro no login com Google',
        e.message ?? 'Erro ao logar com Google',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar(
        'Erro',
        'Erro desconhecido: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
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
