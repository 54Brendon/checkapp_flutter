import 'package:checkapp/login/loginview.controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Campo de texto para entrada da senha do usuário.
/// 
/// Usa [GetView] para acessar diretamente o [Loginviewcontroller],
/// onde está o `passwordController`.
class Passwordfield extends GetView<Loginviewcontroller> {
  const Passwordfield({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      /// Controlador de texto definido no Loginviewcontroller.
      /// Responsável por armazenar e manipular o valor digitado.
      controller: controller.passwordController,

      /// Oculta o texto digitado (mostra bolinhas em vez de caracteres).
      /// Recomendado para campos de senha.
      obscureText: true,

      /// Aparência do campo de senha.
      decoration: InputDecoration(
        border: OutlineInputBorder(), // Borda em volta do campo
        labelText: 'Password',        // Texto exibido dentro do campo
      ),
    );
  }
}
