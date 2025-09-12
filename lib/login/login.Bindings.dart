import 'package:checkapp/login/loginview.controller.dart';
import 'package:get/get.dart';

/// Classe responsável por injetar as dependências do módulo de login.
/// 
/// Utiliza o recurso de **Bindings** do GetX para configurar os controladores
/// necessários quando a rota de login for carregada.
class Loginbindings extends Bindings {
  @override
  void dependencies() {
    /// Registra o [Loginviewcontroller] na injeção de dependência do GetX.
    /// 
    /// Usa `lazyPut`, ou seja:
    /// - O controlador só será instanciado quando for usado pela primeira vez.
    /// - Reaproveita a mesma instância enquanto estiver na memória.
    Get.lazyPut<Loginviewcontroller>(() => Loginviewcontroller());
  }
}
