import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'login/login.view.dart';
import 'login/login.Bindings.dart';

/// Função principal do aplicativo.
///
/// Aqui inicializamos os serviços externos:
/// - **Supabase** (banco de dados e autenticação).
/// - **Firebase** (autenticação, push notifications, etc).
Future<void> main() async {
  // Garante que o Flutter esteja completamente inicializado
  WidgetsFlutterBinding.ensureInitialized();

  // Inicialização do Supabase
  await Supabase.initialize(
    url: 'https://epipbtismbprknsfuswp.supabase.co', // URL do projeto Supabase
    anonKey: 
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImVwaXBidGlzbWJwcmtuc2Z1c3dwIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTc2OTI4MzUsImV4cCI6MjA3MzI2ODgzNX0.2nQtTIwnaY4XXPqqHcYjHq20OAAV8SrKnSuBGhX_ks8',
    // ⚠️ A chave anon deve ser usada apenas no cliente.
    // Nunca expor a service_role.
  );

  // Inicialização do Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform, // configurações automáticas do Firebase
  );

  // Inicia o app
  runApp(const MyApp());
}

/// Widget raiz do aplicativo.
///
/// Usa [GetMaterialApp] para habilitar:
/// - Rotas do GetX
/// - Injeção de dependências
/// - Gerenciamento de estado simplificado
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'CheckApp',
      debugShowCheckedModeBanner: false, // remove o selo de debug no canto
      home: const Loginview(), // tela inicial → login
      initialBinding: Loginbindings(), // injeta o controlador de login
    );
  }
}
