import 'package:checkapp/login/loginview.controller.dart';
import 'package:checkapp/login/widgets/emailfield.widget.dart';
import 'package:checkapp/login/widgets/google_button.dart';
import 'package:checkapp/login/widgets/login_button.widget.dart';
import 'package:checkapp/login/widgets/password.widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Tela de Login da aplicação.
///
/// Essa tela utiliza o padrão **GetX** para gerenciar estados e controladores.
/// O `Loginviewcontroller` é injetado automaticamente via `GetView`.
class Loginview extends GetView<Loginviewcontroller> {
  const Loginview({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barra superior da tela com o título "Login"
      appBar: AppBar(title: const Text('Login')),

      // Corpo centralizado
      body: Center(
        // Permite rolagem caso o teclado cubra os campos
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16), // espaçamento interno
          child: Column(
            mainAxisSize: MainAxisSize.min, // ajusta o tamanho ao conteúdo
            children: [
              /// Campo de entrada para o e-mail do usuário
              Emailfield(),
              const SizedBox(height: 16), // espaçamento vertical

              /// Campo de entrada para a senha
              Passwordfield(),
              const SizedBox(height: 16),

              /// Botão de login padrão (usuário e senha)
              LoginButton(),
              const SizedBox(height: 16),

              /// Botão de login com Google
              const GoogleButton(),
            ],
          ),
        ),
      ),
    );
  }
}
