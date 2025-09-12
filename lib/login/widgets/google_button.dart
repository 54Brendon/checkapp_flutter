import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:checkapp/login/loginview.controller.dart';

class GoogleButton extends GetView<Loginviewcontroller> {
  const GoogleButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      icon: const Icon(Icons.login), // você pode usar um ícone do Google ou imagem
      label: const Text('Entrar com Google'),
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(double.infinity, 50),
      ),
      onPressed: () {
        controller.loginWithGoogle();
      },
    );
  }
}
