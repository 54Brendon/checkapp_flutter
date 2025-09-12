// main.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'login/login.view.dart';
import 'login/login.Bindings.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://epipbtismbprknsfuswp.supabase.co', // substitua pela sua URL
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImVwaXBidGlzbWJwcmtuc2Z1c3dwIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTc2OTI4MzUsImV4cCI6MjA3MzI2ODgzNX0.2nQtTIwnaY4XXPqqHcYjHq20OAAV8SrKnSuBGhX_ks8', // substitua pela sua ANON_KEY
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'CheckApp',
      debugShowCheckedModeBanner: false,
      home: const Loginview(), // abre a tela de login primeiro
      initialBinding: Loginbindings(), // garante que o controller seja carregado
    );
  }
}
