import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'login/login.view.dart';
import 'login/login.Bindings.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://epipbtismbprknsfuswp.supabase.co', 
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImVwaXBidGlzbWJwcmtuc2Z1c3dwIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTc2OTI4MzUsImV4cCI6MjA3MzI2ODgzNX0.2nQtTIwnaY4XXPqqHcYjHq20OAAV8SrKnSuBGhX_ks8',
  );

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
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
      home: const Loginview(), 
      initialBinding: Loginbindings(), 
    );
  }
}
