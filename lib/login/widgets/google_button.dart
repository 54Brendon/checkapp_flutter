import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:checkapp/login/loginview.controller.dart';

/// Botão estilizado para login com Google.
/// 
/// Usa [GetView] para acessar o [Loginviewcontroller] automaticamente.
class GoogleButton extends GetView<Loginviewcontroller> {
  const GoogleButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      /// Ícone exibido à esquerda do texto.
      /// Aqui foi usado [Icons.login], mas pode ser substituído por um
      /// ícone/imagem oficial do Google para dar mais identidade visual.
      icon: const Icon(Icons.login),

      /// Texto que aparece dentro do botão.
      label: const Text('Entrar com Google'),

      /// Estilização do botão.
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(double.infinity, 50), // ocupa toda a largura disponível
      ),

      /// Ação disparada ao clicar no botão.
      /// Chama o método `loginWithGoogle()` do controlador.
      onPressed: () {
        controller.loginWithGoogle();
      },
    );
  }
}
