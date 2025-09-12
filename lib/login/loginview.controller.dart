import 'package:checkapp/home/home.view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class Loginviewcontroller extends GetxController {
  final loading = false.obs;
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final storage = GetStorage();

  String? userName;
  String? userEmail;
  String? imageUrl;

  /// Login simples (sem autenticação)
  void login() {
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

    // Apenas navegação para Homeview
    Get.to(() => Homeview());

    // Você pode armazenar o email localmente se quiser
    // storage.write('email', email);
  }
}
