import 'package:checkapp/login/loginview.controller.dart';
import 'package:checkapp/login/widgets/emailfield.widget.dart';
import 'package:checkapp/login/widgets/google_button.dart';
import 'package:checkapp/login/widgets/login_button.widget.dart';
import 'package:checkapp/login/widgets/password.widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Loginview extends GetView<Loginviewcontroller> {
  const Loginview({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Emailfield(),
              const SizedBox(height: 16),
              Passwordfield(),
              const SizedBox(height: 16),
              LoginButton(),
              const SizedBox(height: 16),
              const GoogleButton(),
            ],
          ),
        ),
      ),
    );
  }
}
