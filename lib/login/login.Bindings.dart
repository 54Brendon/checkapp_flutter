import 'package:checkapp/login/loginview.controller.dart';
import 'package:get/get.dart';

class Loginbindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<Loginviewcontroller>(() => Loginviewcontroller());
  }
}