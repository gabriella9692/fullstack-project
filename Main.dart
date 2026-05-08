
import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const CompartilheApp());
}

class CompartilheApp extends StatelessWidget {
  const CompartilheApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Compartilhê',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7AA65A),
          primary: const Color(0xFF7AA65A),
          secondary: const Color(0xFFB8D89A),
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const LoginScreen(),
    );
  }
}