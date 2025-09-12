import 'package:checkapp/login/loginview.controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Emailfield extends GetView<Loginviewcontroller> {
  const Emailfield({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller.emailController,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Email',
      ),
    );
  }
}