import 'package:checkapp/login/loginview.controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Botão de login principal.
/// 
/// Usa [GetView] para ter acesso direto ao [Loginviewcontroller],
/// sem precisar instanciá-lo manualmente.
class LoginButton extends GetView<Loginviewcontroller> {
  const LoginButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      /// Ação executada ao clicar no botão.
      /// Chama o método `login()` definido no controlador.
      onPressed: () {
        controller.login();
      },

      /// Texto exibido dentro do botão.
      child: const Text('ENTRAR'),
    );
  }
}
