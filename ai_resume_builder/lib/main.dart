import 'package:ai_resume_builder/Screen/splash_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const AIResumeBuilderApp());
}

class AIResumeBuilderApp extends StatelessWidget {
  const AIResumeBuilderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AI Resume Builder',

      theme: ThemeData(
        useMaterial3: true,

        scaffoldBackgroundColor: const Color(0xFFF5F8FC),

        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1769E0),
        ),

        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF082B5C),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1769E0),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 52),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
      ),

      home: const SplashScreen(),
    );
  }
}