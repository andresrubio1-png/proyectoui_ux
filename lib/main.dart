import 'package:flutter/material.dart';
import 'package:proyectoui_ux/screens/homeapp.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // No necesitamos inicializar nada extra para sqflite en Android.
  runApp(const ACSHealthApp());
}

class ACSHealthApp extends StatelessWidget {
  const ACSHealthApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Outfit',
      ),
      home: const HomeApp(),

    );
  }
}