import 'package:flutter/material.dart';

import 'screens/splash_screen.dart';

void main() {
  runApp(const CatatanPribadiApp());
}

class CatatanPribadiApp extends StatelessWidget {
  const CatatanPribadiApp({super.key});

  @override
  Widget build(BuildContext context) {
    const pink = Color(0xFFE89AAE);
    const cream = Color(0xFFFFF8F3);
    const dark = Color(0xFF49343D);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Diary',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: cream,
        colorScheme: ColorScheme.fromSeed(
          seedColor: pink,
          primary: pink,
          secondary: const Color(0xFFD9A7B5),
          surface: cream,
        ),
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          backgroundColor: cream,
          foregroundColor: dark,
          elevation: 0,
          centerTitle: false,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          hintStyle: const TextStyle(color: Color(0xFFB7A6AD), fontSize: 14),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 17,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: const BorderSide(color: Color(0xFFF4E5E9)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: const BorderSide(color: pink, width: 1.5),
          ),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
