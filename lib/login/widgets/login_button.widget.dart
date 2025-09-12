import 'package:checkapp/login/loginview.controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginButton  extends GetView<Loginviewcontroller> {
  const LoginButton ({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
    onPressed: () {controller.login();},
    child: const Text ('ENTRAR'),
    );
  }
}