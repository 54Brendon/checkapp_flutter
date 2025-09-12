import 'package:checkapp/login/loginview.controller.dart';
import 'package:checkapp/login/widgets/emailfield.widget.dart';
//import 'package:checkapp/login/widgets/google_button.dart';
import 'package:checkapp/login/widgets/login_button.widget.dart';
import 'package:checkapp/login/widgets/password.widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class Loginview extends GetView<Loginviewcontroller> {
  const Loginview({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('login'),),
      body: _body(),
    );
  }
   ListView _body() {
    return ListView(
      shrinkWrap: true,
      padding: const EdgeInsets.all(12),
      children: [
        SizedBox(height: Get.height/3,),
        Emailfield(),
        SizedBox(height: 12),
        Passwordfield(),
        SizedBox(height: 12),
        LoginButton(),
        SizedBox(height: 12),
        //GoogleButton()
        ],
      );
    }
}