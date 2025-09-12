import 'package:checkapp/login/loginview.controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Campo de texto para entrada de e-mail.
/// 
/// Extende [GetView] para acessar automaticamente o [Loginviewcontroller]
/// sem precisar instanciar manualmente.
class Emailfield extends GetView<Loginviewcontroller> {
  const Emailfield({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      /// Usa o controlador de texto que está no Loginviewcontroller.
      controller: controller.emailController,

      /// Configuração visual do campo.
      decoration: InputDecoration(
        border: OutlineInputBorder(), // Borda padrão
        labelText: 'Email',           // Rótulo exibido dentro do campo
      ),
    );
  }
}
