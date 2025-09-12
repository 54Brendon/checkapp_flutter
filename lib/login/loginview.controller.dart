// Controlador responsável por gerenciar o fluxo de autenticação (login).
// Ele integra o FirebaseAuth, Google Sign-In e GetX para gerenciar estado e navegação.

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:get_storage/get_storage.dart';
import 'package:checkapp/home/home.view.dart';

class Loginviewcontroller extends GetxController {
  // Estado reativo para exibir indicador de carregamento (ex: CircularProgressIndicator)
  final loading = false.obs;

  // Controladores dos campos de texto (email e senha)
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // Armazenamento local (persistência leve de dados, ex: salvar email do usuário logado)
  final storage = GetStorage();

  /// 🔑 Login com email/senha via FirebaseAuth
  Future<void> login() async {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    // Validação inicial: campos não podem estar vazios
    if (email.isEmpty || password.isEmpty) {
      Get.snackbar(
        'Erro',
        'Por favor, preencha todos os campos',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    try {
      loading.value = true; // inicia carregamento

      // Autenticação com FirebaseAuth (email e senha)
      UserCredential userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);

      User? user = userCredential.user;
      if (user != null) {
        // ✅ Login bem sucedido
        storage.write('userEmail', user.email); // salva email no storage

        // Navega para a tela Home
        Get.to(() => Homeview());
      }
    } on FirebaseAuthException catch (e) {
      // Tratamento de erros específicos do FirebaseAuth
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
      // Tratamento para erros inesperados
      Get.snackbar(
        'Erro',
        'Erro inesperado: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      loading.value = false; // encerra carregamento
    }
  }

  /// 🔑 Login com Google (google_sign_in v7.x)
  Future<void> loginWithGoogle() async {
    try {
      loading.value = true;

      final googleSignIn = GoogleSignIn.instance;

      // Inicializa o Google Sign-In (necessário em algumas versões do plugin)
      await googleSignIn.initialize();

      // Abre popup para autenticação com conta Google
      final googleUser = await googleSignIn.authenticate();
      if (googleUser == null) {
        // usuário cancelou o login com Google
        loading.value = false;
        return;
      }

      // Obtém credenciais de autenticação do Google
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

      // Cria credencial para login no FirebaseAuth usando Google
      final credential = GoogleAuthProvider.credential(
        idToken: idToken,
        // Obs: accessToken pode não estar disponível no v7.x
      );

      // Autentica no FirebaseAuth com credencial do Google
      final userCredential =
        await FirebaseAuth.instance.signInWithCredential(credential);
      final user = userCredential.user;

      if (user != null) {
        storage.write('userEmail', user.email); // salva email no storage
        Get.to(() => Homeview()); // navega para tela inicial
      }
    } on FirebaseAuthException catch (e) {
      // Erros específicos do Firebase durante login com Google
      Get.snackbar(
        'Erro no login com Google',
        e.message ?? 'Erro ao logar com Google',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      // Erros inesperados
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
    // Libera os controladores de texto quando o controlador for destruído
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
