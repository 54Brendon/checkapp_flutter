import 'package:checkapp/login/loginview.controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Passwordfield extends GetView<Loginviewcontroller> {
  const Passwordfield({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller.passwordController,
      obscureText: true,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Password',
      ),
    );
  }
}